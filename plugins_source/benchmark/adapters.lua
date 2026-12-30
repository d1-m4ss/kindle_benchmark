-- adapters.lua — backend-specific navigation with deferred semantic verification.
local UIManager = require("ui/uimanager")
local Dispatcher = require("dispatcher")
local ffiUtil = require("ffi/util")

local Adapters = {}

local function strict_paging_profile()
    local profile = os.getenv("BENCHMARK_PROFILE")
    return profile == "paging" or profile == "smoke_validation" or profile == "real"
end

local function top_widget()
    local stack = UIManager._window_stack
    if not stack or #stack == 0 then return nil end
    return stack[#stack].widget or stack[#stack]
end

local function is_shown(widget)
    return widget ~= nil and UIManager:isWidgetShown(widget)
end

local function widget_label(w)
    if type(w) ~= "table" then return tostring(w) end
    return tostring(w.name or w.id or (w.modal and "modal") or "unnamed")
end

-- A page turn under a full-screen overlay changes the widget's page and fires a
-- refresh while the screen shows something else entirely: a fresh ZenOS profile
-- opened its quickstart wizard over the library and every semantic guard still
-- passed.
--
-- Window-stack topology cannot decide this on its own. SimpleUI renders its
-- library through a full-screen container that sits ABOVE the FileManager, so
-- "a full-screen window above the measured widget" describes a healthy stack
-- just as well as an occluding wizard. Verified from probe screenshots: the
-- SimpleUI library is fully visible in exactly that arrangement.
--
-- So this reports, and never judges. Every measured transition carries the
-- window stack above the measured widget into the raw output, and the visual
-- proof comes from the mandatory probe screenshots instead.
local FULLSCREEN_AREA_RATIO = 0.9

local function occlusion_report(widget)
    local report = { top_widget = nil, windows_above = 0, windows_above_names = {},
                     measured_widget_on_stack = nil,
                     fullscreen_above = nil, fullscreen_coverage_pct = nil }
    local stack = UIManager._window_stack
    if not stack or #stack == 0 then return report end
    report.top_widget = widget_label(stack[#stack].widget or stack[#stack])
    if widget == nil then return report end

    local index
    for i = 1, #stack do
        local w = stack[i].widget or stack[i]
        if w == widget then index = i break end
    end
    if not index then
        report.measured_widget_on_stack = false
        return report
    end
    report.measured_widget_on_stack = true
    report.windows_above = #stack - index

    local Screen = require("device").screen
    local screen_area = Screen:getWidth() * Screen:getHeight()
    if screen_area <= 0 then return report end

    for i = index + 1, #stack do
        local w = stack[i].widget or stack[i]
        local dimen = type(w) == "table" and w.dimen or nil
        local painted = type(dimen) == "table" and dimen.w and dimen.h
        local pct = painted and (dimen.w * dimen.h) / screen_area * 100 or nil
        report.windows_above_names[#report.windows_above_names + 1] = string.format(
            "%s@%s", widget_label(w), pct and string.format("%.0f%%", pct) or "unpainted")
        if painted and (dimen.w * dimen.h) >= screen_area * FULLSCREEN_AREA_RATIO then
            report.fullscreen_above = widget_label(w)
            report.fullscreen_coverage_pct = pct
        end
    end
    return report
end

local function realpath(path)
    return path and ffiUtil.realpath(path) or path
end

local function get_menu_page_items(menu)
    if not menu or type(menu.item_table) ~= "table" then return {}, "" end
    local page = tonumber(menu.page) or 1
    local perpage = tonumber(menu.perpage) or #menu.item_table
    if perpage < 1 then perpage = #menu.item_table end
    local first = (page - 1) * perpage + 1
    local last = math.min(#menu.item_table, first + perpage - 1)
    local items = {}
    local parts = {}
    if first <= #menu.item_table then
        for i = first, last do
            local item = menu.item_table[i]
            local val = type(item) == "table" and (item.file or item.path or item.text or item.name or tostring(i)) or tostring(item)
            items[#items + 1] = val
            parts[#parts + 1] = val
        end
    end
    return items, table.concat(parts, "\31")
end

local function visible_signature(menu)
    local _, sig = get_menu_page_items(menu)
    return sig ~= "" and sig or nil
end

local BaseAdapter = {}
BaseAdapter.__index = BaseAdapter

function BaseAdapter:new(library_dir, sample_book, sample_folder)
    return setmetatable({
        library_dir = realpath(library_dir),
        sample_book = realpath(sample_book),
        sample_folder = realpath(sample_folder),
    }, self)
end

function BaseAdapter:set_sample_book(path)
    self.sample_book = realpath(path)
end

function BaseAdapter:set_sample_folder(path)
    self.sample_folder = realpath(path)
end

-- Effective library root for the paging harness. Hierarchical datasets keep
-- zero books at self.library_dir (only category subfolders live there), so
-- paging/smoke_validation profiles redirect FileManager and Bookshelf into a
-- deterministic leaf folder instead of paginating an empty root listing.
function BaseAdapter:set_paging_root(path)
    self.paging_root = realpath(path)
end

function BaseAdapter:unsupported(reason)
    return { success = false, unsupported = true, reason = reason or "Unsupported by this UI backend" }
end

function BaseAdapter:ok(details)
    local out = { success = true }
    for k, v in pairs(details or {}) do out[k] = v end
    return out
end

function BaseAdapter:fail(reason)
    return { success = false, unsupported = false, reason = reason or "Semantic postcondition failed" }
end

function BaseAdapter:deferred(verify, settle_ticks)
    return { pending = true, verify = verify, settle_ticks = settle_ticks }
end

function BaseAdapter:filemanager()
    local FM = require("apps/filemanager/filemanager")
    return FM, FM.instance, FM.instance and FM.instance.file_chooser
end

function BaseAdapter:startup_ready()
    local _, instance, chooser = self:filemanager()
    if instance and chooser and is_shown(instance)
            and type(chooser.item_table) == "table" and #chooser.item_table > 0 then
        return self:ok({ startup_widget = "filemanager", visible_signature = visible_signature(chooser) })
    end
    if instance and chooser and is_shown(instance) then
        return self:ok({ startup_widget = "filemanager_off_top", visible_signature = visible_signature(chooser) })
    end
    local top = top_widget()
    if top and is_shown(top) then
        return self:ok({ startup_widget = "fallback_top", visible_signature = visible_signature(chooser) })
    end
    return self:fail(string.format("Startup FileManager is not visible with usable items: fm=%s fm_shown=%s top=%s stack=%d",
        tostring(instance ~= nil), tostring(is_shown(instance)),
        tostring(top and (top.name or top._zen_navbar_tab_id or top)),
        #(UIManager._window_stack or {})))
end

function BaseAdapter:ensure_filemanager()
    local UIManager = require("ui/uimanager")
    for i = #(UIManager._window_stack or {}), 1, -1 do
        local entry = UIManager._window_stack[i]
        local w = entry and (entry.widget or entry)
        if w and (w.name == "infomessage" or w.is_infomessage or w.timeout) then
            pcall(function() UIManager:close(w) end)
        end
    end
    local root = self.paging_root or self.library_dir
    local settings = rawget(_G, "G_reader_settings")
    if settings and root then
        local hd = settings:readSetting("home_dir")
        if hd ~= root then
            settings:saveSetting("home_dir", root)
            settings:saveSetting("lastdir", root)
            settings:flush()
        end
    end
    local FM = require("apps/filemanager/filemanager")
    if not FM.instance then
        FM:showFiles(root)
    elseif FM.instance.file_chooser and realpath(FM.instance.file_chooser.path) ~= root then
        FM.instance:reinit(root)
    end
    return FM
end

function BaseAdapter:get_page_info()
    return self:unsupported("get_page_info not implemented for base adapter")
end

function BaseAdapter:goto_page(target_page)
    return false
end

function BaseAdapter:library_next_page_transition(from_page, to_page)
    return self:unsupported("library_next_page_transition not implemented for base adapter")
end

function BaseAdapter:library_prev_page_transition(from_page, to_page)
    return self:unsupported("library_prev_page_transition not implemented for base adapter")
end

local StockAdapter = setmetatable({}, { __index = BaseAdapter })
StockAdapter.__index = StockAdapter

function StockAdapter:start_to_home()
    return self:unsupported("Stock KOReader has no standalone Home Screen")
end

function StockAdapter:home_to_library()
    local FM = self:ensure_filemanager()
    if FM.instance then FM.instance:reinit(self.library_dir) end
    return self:deferred(function()
        local _, instance, chooser = self:filemanager()
        if instance and chooser and is_shown(instance) and realpath(chooser.path) == self.library_dir
                and type(chooser.item_table) == "table" and #chooser.item_table > 0 then
            return self:ok({ active_widget = "filemanager", visible_signature = visible_signature(chooser), expected_refresh = true })
        end
        return self:fail("FileManager is not visible at the target library with loaded items")
    end)
end

function StockAdapter:library_first_render()
    local FM = self:ensure_filemanager()
    if FM.instance then FM.instance:reinit(self.library_dir) end
    return self:deferred(function()
        local _, instance, chooser = self:filemanager()
        local sig = visible_signature(chooser)
        local cp = chooser and chooser.path
        local rcp = chooser and realpath(chooser.path)
        if instance and chooser and is_shown(instance) and rcp == self.library_dir
                and sig and sig ~= "" then
            return self:ok({ items_loaded = #chooser.item_table, visible_signature = sig, expected_refresh = true })
        end
        return self:fail(string.format("library_first_render fail: instance=%s chooser=%s shown=%s cp=%s rcp=%s target=%s sig=%s",
            tostring(instance ~= nil), tostring(chooser ~= nil), tostring(is_shown(instance)),
            tostring(cp), tostring(rcp), tostring(self.library_dir), tostring(sig)))
    end)
end

function StockAdapter:get_page_info()
    local _, instance, chooser = self:filemanager()
    if not chooser or type(chooser.item_table) ~= "table" then
        self:ensure_filemanager()
        _, instance, chooser = self:filemanager()
    end
    if not chooser or type(chooser.item_table) ~= "table" then return nil end
    local page = tonumber(chooser.page) or 1
    local total_pages = tonumber(chooser.page_num) or 1
    local items, sig = get_menu_page_items(chooser)
    local perpage = tonumber(chooser.perpage) or #chooser.item_table
    return {
        current_page = page,
        total_pages = total_pages,
        visible_count = #items,
        visible_signature = sig,
        visible_items = items,
        per_page_capacity = perpage,
    }
end

function StockAdapter:goto_page(target_page)
    local _, instance, chooser = self:filemanager()
    if not chooser then
        self:ensure_filemanager()
        _, instance, chooser = self:filemanager()
    end
    if not chooser then return false end
    if chooser.onGotoPage then
        chooser:onGotoPage(target_page)
    elseif chooser.changeToPage then
        chooser:changeToPage(target_page)
    else
        chooser.page = target_page
        if chooser.updateItems then chooser:updateItems(1, true) end
    end
    return true
end

function StockAdapter:library_next_page_transition(from_page, to_page)
    local _, _, chooser = self:filemanager()
    if not chooser then
        self:ensure_filemanager()
        _, _, chooser = self:filemanager()
    end
    if not chooser then return self:fail("FileChooser is unavailable") end
    local info_before = self:get_page_info()
    if not info_before then return self:fail("Failed to get page info before transition") end
    if info_before.current_page ~= from_page then
        return self:fail(string.format("Precondition failed: current page %s != expected %s", tostring(info_before.current_page), tostring(from_page)))
    end
    if to_page ~= from_page + 1 then
        return self:fail(string.format("Invalid sequential transition: to_page %s != from_page + 1", tostring(to_page)))
    end
    if from_page >= info_before.total_pages then
        return self:unsupported("Already at the last page; cannot navigate forward without wrapping")
    end
    if info_before.visible_count == 0 or info_before.visible_signature == "" then
        return self:fail("Precondition failed: empty visible signature or zero items before transition")
    end

    chooser:onNextPage()

    return self:deferred(function()
        local _, instance_after, chooser_after = self:filemanager()
        local info_after = self:get_page_info()
        if not info_after or not instance_after or not is_shown(instance_after) then
            return self:fail("FileManager is not visible after page transition")
        end
        if info_after.current_page ~= to_page then
            return self:fail(string.format("Page number mismatch: got %s, expected %s", tostring(info_after.current_page), tostring(to_page)))
        end
        if info_after.visible_count == 0 or info_after.visible_signature == "" then
            return self:fail("Postcondition failed: page has zero items or empty signature after transition")
        end
        if info_after.visible_signature == info_before.visible_signature then
            return self:fail("Postcondition failed: visible signature did not change across page turn")
        end
        local occlusion = occlusion_report(instance_after)
        return self:ok({
            page_before = info_before.current_page,
            page_after = info_after.current_page,
            visible_count_before = info_before.visible_count,
            visible_count_after = info_after.visible_count,
            visible_signature_before = info_before.visible_signature,
            visible_signature_after = info_after.visible_signature,
            visible_items_before = info_before.visible_items,
            visible_items_after = info_after.visible_items,
            total_pages = info_after.total_pages,
            top_widget = occlusion.top_widget,
            windows_above_measured = occlusion.windows_above,
            windows_above_names = occlusion.windows_above_names,
            measured_widget_on_stack = occlusion.measured_widget_on_stack,
            fullscreen_above = occlusion.fullscreen_above,
            expected_refresh = true,
        })
    end)
end

function StockAdapter:library_prev_page_transition(from_page, to_page)
    local _, _, chooser = self:filemanager()
    if not chooser then
        self:ensure_filemanager()
        _, _, chooser = self:filemanager()
    end
    if not chooser then return self:fail("FileChooser is unavailable") end
    local info_before = self:get_page_info()
    if not info_before then return self:fail("Failed to get page info before transition") end
    if info_before.current_page ~= from_page then
        return self:fail(string.format("Precondition failed: current page %s != expected %s", tostring(info_before.current_page), tostring(from_page)))
    end
    if to_page ~= from_page - 1 then
        return self:fail(string.format("Invalid backward transition: to_page %s != from_page - 1", tostring(to_page)))
    end
    if from_page <= 1 then
        return self:unsupported("Already at page 1; cannot navigate backward without wrapping")
    end
    if info_before.visible_count == 0 or info_before.visible_signature == "" then
        return self:fail("Precondition failed: empty visible signature or zero items before transition")
    end

    chooser:onPrevPage()

    return self:deferred(function()
        local _, instance_after, chooser_after = self:filemanager()
        local info_after = self:get_page_info()
        if not info_after or not instance_after or not is_shown(instance_after) then
            return self:fail("FileManager is not visible after page transition")
        end
        if info_after.current_page ~= to_page then
            return self:fail(string.format("Page number mismatch: got %s, expected %s", tostring(info_after.current_page), tostring(to_page)))
        end
        if info_after.visible_count == 0 or info_after.visible_signature == "" then
            return self:fail("Postcondition failed: page has zero items or empty signature after transition")
        end
        if info_after.visible_signature == info_before.visible_signature then
            return self:fail("Postcondition failed: visible signature did not change across page turn")
        end
        local occlusion = occlusion_report(instance_after)
        return self:ok({
            page_before = info_before.current_page,
            page_after = info_after.current_page,
            visible_count_before = info_before.visible_count,
            visible_count_after = info_after.visible_count,
            visible_signature_before = info_before.visible_signature,
            visible_signature_after = info_after.visible_signature,
            visible_items_before = info_before.visible_items,
            visible_items_after = info_after.visible_items,
            total_pages = info_after.total_pages,
            top_widget = occlusion.top_widget,
            windows_above_measured = occlusion.windows_above,
            windows_above_names = occlusion.windows_above_names,
            measured_widget_on_stack = occlusion.measured_widget_on_stack,
            fullscreen_above = occlusion.fullscreen_above,
            expected_refresh = true,
        })
    end)
end

function StockAdapter:library_folder_enter()
    if not self.sample_folder then return self:unsupported("No deterministic subfolder exists") end
    self:ensure_filemanager()
    local _, _, chooser = self:filemanager()
    if not chooser then return self:fail("FileChooser is unavailable") end
    chooser:changeToPath(self.sample_folder)
    return self:deferred(function()
        local _, instance_after, chooser_after = self:filemanager()
        if instance_after and is_shown(instance_after) and chooser_after
                and realpath(chooser_after.path) == self.sample_folder
                and type(chooser_after.item_table) == "table" then
            return self:ok({ path = self.sample_folder, visible_signature = visible_signature(chooser_after), expected_refresh = true })
        end
        return self:fail(string.format("Folder-enter path/items postcondition failed: want=%s got=%s",
            tostring(self.sample_folder), tostring(chooser_after and chooser_after.path)))
    end)
end

function StockAdapter:library_folder_back()
    -- Going back is a tap on the file browser that is already open in the
    -- folder; ensure_filemanager would rebuild it at the root first (a reinit
    -- measured as part of the action).
    local _, instance, chooser = self:filemanager()
    if not (instance and chooser) then
        self:ensure_filemanager()
        _, _, chooser = self:filemanager()
    end
    if not chooser then return self:fail("FileChooser is unavailable") end
    chooser:changeToPath(self.library_dir)
    return self:deferred(function()
        local _, instance_after, chooser_after = self:filemanager()
        if instance_after and is_shown(instance_after) and chooser_after
                and realpath(chooser_after.path) == self.library_dir then
            return self:ok({ path = self.library_dir, visible_signature = visible_signature(chooser_after), expected_refresh = true })
        end
        return self:fail("Folder-back did not restore the root library")
    end)
end

function StockAdapter:change_sort_mode()
    self:ensure_filemanager()
    local _, instance, chooser = self:filemanager()
    local settings = rawget(_G, "G_reader_settings")
    if not chooser or not settings or not instance then return self:unsupported("Sort settings are unavailable") end
    local before_mode = settings:readSetting("collate", "strcoll")
    local before_rev = settings:isTrue("reverse_sorting")
    local before_sig = visible_signature(chooser)
    local after_mode = before_mode == "size" and "strcoll" or "size"
    local after_rev = not before_rev
    instance:onSetSortBy(after_mode)
    instance:onSetReverseSorting(after_rev)
    return self:deferred(function()
        local _, instance_after, chooser_after = self:filemanager()
        local saved_mode = settings:readSetting("collate", "strcoll")
        local after_sig = visible_signature(chooser_after)
        local has_files = before_sig and string.find(before_sig, "%.epub")
        if instance_after and is_shown(instance_after) and saved_mode == after_mode
                and (before_sig ~= after_sig or not has_files or #((chooser_after and chooser_after.item_table) or {}) <= 1) then
            return self:ok({ sort_before = before_mode, sort_after = after_mode, expected_refresh = true })
        end
        return self:fail(string.format("change_sort_mode fail: saved=%s expected=%s before_sig=%s after_sig=%s",
            tostring(saved_mode), tostring(after_mode), tostring(before_sig), tostring(after_sig)))
    end)
end

-- A reader can only tap a book that is on the page in front of them: show the
-- page of the sample book (and let it paint) before it is opened.
function StockAdapter:show_book_page()
    local _, _, chooser = self:filemanager()
    if not (chooser and self.sample_book and type(chooser.item_table) == "table" and chooser.perpage) then return end
    for i, item in ipairs(chooser.item_table) do
        if item.path and realpath(item.path) == self.sample_book then
            local page = math.ceil(i / chooser.perpage)
            if chooser.page ~= page then chooser:onGotoPage(page) end
            break
        end
    end
    require("ui/uimanager"):forceRePaint()
end

function StockAdapter:open_book()
    if not self.sample_book then return self:unsupported("Deterministic target book is missing") end
    local ReaderUI = require("apps/reader/readerui")
    ReaderUI:showReader(self.sample_book)
    return self:deferred(function()
        local reader = ReaderUI.instance
        if reader and is_shown(reader) and reader.document
                and realpath(reader.document.file) == self.sample_book
                and reader.view then
            return self:ok({ book = self.sample_book, expected_refresh = true })
        end
        return self:fail("Target ReaderUI/document/rendered view is not active on the window stack")
    end)
end

function StockAdapter:close_book()
    local ReaderUI = require("apps/reader/readerui")
    if not ReaderUI.instance or not is_shown(ReaderUI.instance) then
        return self:fail("No active ReaderUI for close_book")
    end
    ReaderUI.instance:onHome()
    return self:deferred(function()
        local FM = require("apps/filemanager/filemanager")
        local is_closed = ReaderUI.instance == nil
        local has_fm = FM.instance ~= nil
        local fm_shown = is_shown(FM.instance)
        local top = top_widget()
        if is_closed and (fm_shown or (top and is_shown(top))) then
            return self:ok({ restored_widget = (top and top.name) or "filemanager", expected_refresh = true })
        end
        return self:fail(string.format("close_book fail: is_closed=%s has_fm=%s fm_shown=%s stack_len=%d",
            tostring(is_closed), tostring(has_fm), tostring(fm_shown), #(UIManager._window_stack or {})))
    end)
end

function StockAdapter:reader_page_turn()
    local ReaderUI = require("apps/reader/readerui")
    local reader = ReaderUI.instance
    if not reader or not reader.document then return self:fail("ReaderUI is not active") end
    local before = reader.view and reader.view.state and reader.view.state.page
    local navigator = reader.paging or reader.rolling
    if navigator and navigator.onGotoViewRel then
        navigator:onGotoViewRel(1)
    else
        return self:unsupported("Relative reader page turn is unavailable")
    end
    return self:deferred(function()
        local active = ReaderUI.instance
        local after = active and active.view and active.view.state and active.view.state.page
        if active == reader and is_shown(active) and before ~= nil and after ~= nil and after ~= before then
            return self:ok({ page_before = before, page_after = after, expected_refresh = true })
        end
        return self:fail("Reader page number did not change after page turn")
    end)
end

function StockAdapter:open_quick_settings()
    self:ensure_filemanager()
    local FM = require("apps/filemanager/filemanager")
    if not FM.instance or not FM.instance.menu then return self:unsupported("FileManager menu is unavailable") end
    FM.instance.menu:onShowMenu()
    return self:deferred(function()
        local container = FM.instance and FM.instance.menu and FM.instance.menu.menu_container
        if container and is_shown(container) and top_widget() == container then
            return self:ok({ expected_refresh = true })
        end
        return self:fail("Quick-settings menu is not the top visible widget: top=" .. widget_label(top_widget()))
    end)
end

function StockAdapter:close_quick_settings()
    local FM = require("apps/filemanager/filemanager")
    local container = FM.instance and FM.instance.menu and FM.instance.menu.menu_container
    if not container then return self:fail("No quick-settings menu to close") end
    FM.instance.menu:onCloseFileManagerMenu()
    return self:deferred(function()
        if not is_shown(container) and FM.instance and is_shown(FM.instance) then
            return self:ok({ expected_refresh = true })
        end
        return self:fail("Quick-settings menu did not close back to FileManager")
    end)
end

local function get_live_bookshelf()
    local top = top_widget()
    if top and (top.name == "bookshelf" or (top._widget and top._widget.name == "bookshelf")) then
        return top.name == "bookshelf" and top or top._widget
    end
    local stack = UIManager._window_stack or {}
    for i = #stack, 1, -1 do
        local w = stack[i] and (stack[i].widget or stack[i])
        if w and w.name == "bookshelf" and is_shown(w) then
            return w
        end
    end
    return nil
end

function BaseAdapter:get_bookshelf_page_info()
    local widget = get_live_bookshelf()
    if not widget or not is_shown(widget) then return nil end
    local page = tonumber(widget.page) or 1
    local total_pages = tonumber(widget._total_pages) or 1
    local items = {}
    local parts = {}
    if type(widget._page_items) == "table" then
        for _, item in ipairs(widget._page_items) do
            if item then
                local val = type(item) == "table" and (item.filepath or item.file or item.title or item.text or item.name) or tostring(item)
                items[#items + 1] = val
                parts[#parts + 1] = val
            end
        end
    end
    local sig = #parts > 0 and table.concat(parts, "\31") or ""
    return {
        current_page = page,
        total_pages = total_pages,
        visible_count = #items,
        visible_signature = sig,
        visible_items = items,
        per_page_capacity = widget._viewSize and widget:_viewSize() or #items,
    }
end

function BaseAdapter:goto_bookshelf_page(target_page)
    local widget = get_live_bookshelf()
    if not widget or not is_shown(widget) then return false end
    if target_page == 1 then
        widget._cursor = 1
        if widget._syncPageFromCursor then widget:_syncPageFromCursor() end
        if widget._swapShelvesInPlace then widget:_swapShelvesInPlace() end
        return true
    end
    local view_sz = (widget._viewSize and widget:_viewSize()) or 8
    widget._cursor = (target_page - 1) * view_sz + 1
    if widget._syncPageFromCursor then widget:_syncPageFromCursor() end
    if widget._swapShelvesInPlace then widget:_swapShelvesInPlace() end
    return true
end

local function bookshelf_defaults() return os.getenv("BENCHMARK_BOOKSHELF_DEFAULTS") == "1" end

function BaseAdapter:set_bookshelf_animation(mode)
    -- At the plugin's defaults, "on" is the plugin's own default animation, not a value the harness picks.
    if bookshelf_defaults() and (mode == nil or mode == "medium") then mode = "fast" end
    local ok, BookshelfSettings = pcall(require, "lib/bookshelf_settings_store")
    if ok and BookshelfSettings and BookshelfSettings.save then
        BookshelfSettings.save("shelf_page_animation", mode or "medium")
        if BookshelfSettings.flush then BookshelfSettings.flush() end
        local readback = BookshelfSettings.read and BookshelfSettings.read("shelf_page_animation")
        return readback == (mode or "medium")
    end
    return false
end

-- What the shelf actually runs with, read back from the plugin.
function BaseAdapter:bookshelf_effective()
    local out = { defaults = bookshelf_defaults() }
    local ok_s, Store = pcall(require, "lib/bookshelf_settings_store")
    if ok_s and Store and Store.read then
        out.shelf_page_animation = Store.read("shelf_page_animation")
    end
    local ok_t, TabModel = pcall(require, "lib/bookshelf_tab_model")
    if ok_t and TabModel.load then
        for _, tab in ipairs(TabModel.load()) do
            if tab.id == "all" then out.all_tab_view_mode = tab.view_mode break end
        end
    end
    return out
end

function BaseAdapter:open_bookshelf()
    local root = self.paging_root or self.library_dir
    local settings = rawget(_G, "G_reader_settings")
    if settings and root then
        local hd = settings:readSetting("home_dir")
        if not hd or hd == "" or hd == "/" then
            settings:saveSetting("home_dir", root)
            settings:saveSetting("lastdir", root)
            settings:flush()
        end
    end
    local existing = get_live_bookshelf()
    if existing and is_shown(existing) and top_widget() == existing then
        return self:fail("Bookshelf was already open on top before open_bookshelf")
    end
    local pl = package.loaded["pluginloader"]
    local bs_plugin = pl and pl.loaded_plugins and pl.loaded_plugins["bookshelf"]
    if bs_plugin then
        -- Paging comparisons use a paginated Home shelf. Newer Bookshelf
        -- releases default Home to variable-capacity spines, which can fit
        -- the 50-book validation corpus on one page and make paging
        -- unsupported. Pin only this benchmark profile to covers, preserving
        -- every other user/default tab setting.
        local ok_tabs, TabModel = pcall(require, "lib/bookshelf_tab_model")
        if ok_tabs and TabModel.load and TabModel.save and not bookshelf_defaults() then
            local tabs, changed = TabModel.load(), false
            for _, tab in ipairs(tabs) do
                if tab.id == "all" and tab.view_mode ~= "covers" then
                    tab.view_mode = "covers"
                    changed = true
                    break
                end
            end
            if changed then TabModel.save(tabs) end
        end
        if bs_plugin._widget and not UIManager:isWidgetShown(bs_plugin._widget) then
            bs_plugin._widget = nil
        end
        if bs_plugin.show then
            bs_plugin:show()
        else
            Dispatcher:execute({ toggle_bookshelf = true })
        end
    else
        Dispatcher:execute({ toggle_bookshelf = true })
    end
    return self:deferred(function()
        local widget = get_live_bookshelf()
        if not widget or not is_shown(widget) then
            return self:fail("Bookshelf widget is not visible after open_bookshelf")
        end
        -- Ensure Bookshelf displays the populated corpus on chip "all" (Home tab)
        if widget.chip ~= "all" and widget._selectChip then
            widget:_selectChip("all")
        end
        local info = self:get_bookshelf_page_info()
        if not info or info.visible_count == 0 or info.visible_signature == "" then
            return self:fail(string.format("Bookshelf opened to an empty shelf or missing visible items: chip=%s items=%s total_pages=%s",
                tostring(widget.chip), tostring(info and info.visible_count), tostring(info and info.total_pages)))
        end
        if strict_paging_profile() and info.total_pages < 2 then
            return self:fail(string.format("Bookshelf shelf has only %d page(s), expected >= 2 for paging benchmark", info.total_pages))
        end
        return self:ok({
            screen = "bookshelf",
            chip = widget.chip,
            visible_count = info.visible_count,
            total_pages = info.total_pages,
            visible_signature = info.visible_signature,
            expected_refresh = true,
        })
    end)
end

function BaseAdapter:bookshelf_first_render()
    local widget = get_live_bookshelf()
    if not widget or not is_shown(widget) then
        return self:fail("Bookshelf widget is not open for bookshelf_first_render")
    end
    if widget._rebuild then
        widget:_rebuild()
    end
    UIManager:setDirty(widget, "ui")
    return self:deferred(function()
        local after = get_live_bookshelf()
        local info = self:get_bookshelf_page_info()
        if after and is_shown(after) and info and info.visible_count > 0 then
            return self:ok({
                screen = "bookshelf_render",
                visible_count = info.visible_count,
                total_pages = info.total_pages,
                visible_signature = info.visible_signature,
                expected_refresh = true,
            })
        end
        return self:fail("Bookshelf widget failed to render or has zero items")
    end)
end

function BaseAdapter:bookshelf_next_page_transition(from_page, to_page)
    local widget = get_live_bookshelf()
    if not widget or not is_shown(widget) then return self:fail("Bookshelf widget is not open") end
    local info_before = self:get_bookshelf_page_info()
    if not info_before then return self:fail("Failed to get Bookshelf page info before transition") end
    if info_before.current_page ~= from_page then
        return self:fail(string.format("Precondition failed: current Bookshelf page %s != expected %s", tostring(info_before.current_page), tostring(from_page)))
    end
    if to_page ~= from_page + 1 then
        return self:fail(string.format("Invalid sequential transition: to_page %s != from_page + 1", tostring(to_page)))
    end
    if from_page >= info_before.total_pages then
        return self:unsupported("Already at the last Bookshelf page; cannot navigate forward without wrapping")
    end
    if info_before.visible_count == 0 or info_before.visible_signature == "" then
        return self:fail("Precondition failed: empty visible signature or zero items before Bookshelf transition")
    end

    if widget.onNextPage then
        widget:onNextPage()
    elseif widget._paginateNext then
        widget:_paginateNext()
    else
        return self:fail("Bookshelf pagination method missing")
    end

    return self:deferred(function()
        local after = get_live_bookshelf()
        local info_after = self:get_bookshelf_page_info()
        if not after or not is_shown(after) or not info_after then
            return self:fail("Bookshelf widget is not visible after page transition")
        end
        if info_after.current_page ~= to_page then
            return self:fail(string.format("Bookshelf page mismatch: got %s, expected %s", tostring(info_after.current_page), tostring(to_page)))
        end
        if info_after.visible_count == 0 or info_after.visible_signature == "" then
            return self:fail("Postcondition failed: Bookshelf has zero items or empty signature after transition")
        end
        if info_after.visible_signature == info_before.visible_signature then
            return self:fail("Postcondition failed: Bookshelf visible signature did not change across page turn")
        end
        local occlusion = occlusion_report(after)
        return self:ok({
            page_before = info_before.current_page,
            page_after = info_after.current_page,
            visible_count_before = info_before.visible_count,
            visible_count_after = info_after.visible_count,
            visible_signature_before = info_before.visible_signature,
            visible_signature_after = info_after.visible_signature,
            visible_items_before = info_before.visible_items,
            visible_items_after = info_after.visible_items,
            total_pages = info_after.total_pages,
            top_widget = occlusion.top_widget,
            windows_above_measured = occlusion.windows_above,
            windows_above_names = occlusion.windows_above_names,
            measured_widget_on_stack = occlusion.measured_widget_on_stack,
            fullscreen_above = occlusion.fullscreen_above,
            expected_refresh = true,
        })
    end)
end

function BaseAdapter:bookshelf_prev_page_transition(from_page, to_page)
    local widget = get_live_bookshelf()
    if not widget or not is_shown(widget) then return self:fail("Bookshelf widget is not open") end
    local info_before = self:get_bookshelf_page_info()
    if not info_before then return self:fail("Failed to get Bookshelf page info before transition") end
    if info_before.current_page ~= from_page then
        return self:fail(string.format("Precondition failed: current Bookshelf page %s != expected %s", tostring(info_before.current_page), tostring(from_page)))
    end
    if to_page ~= from_page - 1 then
        return self:fail(string.format("Invalid backward transition: to_page %s != from_page - 1", tostring(to_page)))
    end
    if from_page <= 1 then
        return self:unsupported("Already at page 1; cannot navigate backward without wrapping")
    end
    if info_before.visible_count == 0 or info_before.visible_signature == "" then
        return self:fail("Precondition failed: empty visible signature or zero items before Bookshelf transition")
    end

    if widget.onPrevPage then
        widget:onPrevPage()
    elseif widget._paginatePrev then
        widget:_paginatePrev()
    else
        return self:fail("Bookshelf pagination method missing")
    end

    return self:deferred(function()
        local after = get_live_bookshelf()
        local info_after = self:get_bookshelf_page_info()
        if not after or not is_shown(after) or not info_after then
            return self:fail("Bookshelf widget is not visible after page transition")
        end
        if info_after.current_page ~= to_page then
            return self:fail(string.format("Bookshelf page mismatch: got %s, expected %s", tostring(info_after.current_page), tostring(to_page)))
        end
        if info_after.visible_count == 0 or info_after.visible_signature == "" then
            return self:fail("Postcondition failed: Bookshelf has zero items or empty signature after transition")
        end
        if info_after.visible_signature == info_before.visible_signature then
            return self:fail("Postcondition failed: Bookshelf visible signature did not change across page turn")
        end
        local occlusion = occlusion_report(after)
        return self:ok({
            page_before = info_before.current_page,
            page_after = info_after.current_page,
            visible_count_before = info_before.visible_count,
            visible_count_after = info_after.visible_count,
            visible_signature_before = info_before.visible_signature,
            visible_signature_after = info_after.visible_signature,
            visible_items_before = info_before.visible_items,
            visible_items_after = info_after.visible_items,
            total_pages = info_after.total_pages,
            top_widget = occlusion.top_widget,
            windows_above_measured = occlusion.windows_above,
            windows_above_names = occlusion.windows_above_names,
            measured_widget_on_stack = occlusion.measured_widget_on_stack,
            fullscreen_above = occlusion.fullscreen_above,
            expected_refresh = true,
        })
    end)
end

function BaseAdapter:close_bookshelf()
    local widget = get_live_bookshelf()
    if not widget or not is_shown(widget) then
        return self:ok({ screen = "already_closed" })
    end
    local pl = package.loaded["pluginloader"]
    local bs_plugin = pl and pl.loaded_plugins and pl.loaded_plugins["bookshelf"]
    if bs_plugin then
        bs_plugin._widget = nil
    end
    if widget.onClose then
        widget:onClose()
    elseif widget.onCloseWidget then
        widget:onCloseWidget()
        UIManager:close(widget)
    else
        Dispatcher:execute({ toggle_bookshelf = true })
    end
    return self:deferred(function()
        local after = get_live_bookshelf()
        local top = top_widget()
        if (not after or not is_shown(after)) and top ~= widget then
            return self:ok({ screen = "shell" })
        end
        return self:fail("Bookshelf widget was not dismissed on close_bookshelf")
    end)
end

local SimpleUIAdapter = setmetatable({}, { __index = StockAdapter })
SimpleUIAdapter.__index = SimpleUIAdapter

local function get_sui_home()
    local ok, engine = pcall(require, "engines/sui_screen_engine")
    if not (ok and engine) then return nil end
    -- SimpleUI 3.2 replaced getInstance with visible (open and not parked).
    local get = engine.visible or engine.getInstance
    return get and get("hs") or nil
end

-- SimpleUI 3.2 parks its Home under the library on a tab change and raises it
-- again; closing Home first, as older versions need, would switch that off.
local function sui_parks_home()
    local ok, engine = pcall(require, "engines/sui_screen_engine")
    return ok and engine and type(engine.park) == "function"
end

function SimpleUIAdapter:startup_ready()
    local home = get_sui_home()
    if home and is_shown(home) then
        return self:ok({ startup_widget = "simpleui_homescreen" })
    end
    local _, instance, chooser = self:filemanager()
    if instance and is_shown(instance) and top_widget() == instance
            and chooser and type(chooser.item_table) == "table" and #chooser.item_table > 0 then
        return self:ok({ startup_widget = "simpleui_filemanager", visible_signature = visible_signature(chooser) })
    end
    local top = top_widget()
    if top and is_shown(top) then
        return self:ok({ startup_widget = "fallback_top", visible_signature = visible_signature(chooser) })
    end
    return self:fail(string.format("SimpleUI startup UI is not usable on top: home=%s shown_home=%s fm=%s fm_shown=%s top=%s stack=%d",
        tostring(home ~= nil), tostring(is_shown(home)),
        tostring(instance ~= nil), tostring(is_shown(instance)),
        tostring(top and (top.name or top._zen_navbar_tab_id or top)),
        #(UIManager._window_stack or {})))
end

function SimpleUIAdapter:start_to_home()
    local home = get_sui_home()
    local top = top_widget()
    if home and is_shown(home) and top == home then
        return self:fail("Already at SimpleUI homescreen before start_to_home")
    end
    Dispatcher:execute({ simpleui_go_homescreen = true })
    return self:deferred(function()
        local home_after = get_sui_home()
        local top_after = top_widget()
        if home_after and is_shown(home_after) and (top_after == home_after or is_shown(home_after)) then
            return self:ok({ screen = "simpleui_homescreen" })
        end
        local stack_labels = {}
        for _, entry in ipairs(UIManager._window_stack or {}) do
            stack_labels[#stack_labels + 1] = widget_label(entry.widget or entry)
        end
        return self:fail(string.format(
            "SimpleUI homescreen instance is not visible on top: home=%s shown=%s top=%s home_is_top=%s stack=%s",
            tostring(home_after ~= nil), tostring(is_shown(home_after)),
            widget_label(top_after), tostring(top_after == home_after),
            table.concat(stack_labels, ">")))
    end)
end

function SimpleUIAdapter:home_to_library()
    -- Match ensure_filemanager(): close transient notices before the measured
    -- tab transition.  A lingering InfoMessage/timeout widget can remain on
    -- top of the FileManager after startup and block the next homescreen
    -- transition even though the library itself is healthy.
    for i = #(UIManager._window_stack or {}), 1, -1 do
        local entry = UIManager._window_stack[i]
        local w = entry and (entry.widget or entry)
        if w and (w.name == "infomessage" or w.is_infomessage or w.timeout) then
            pcall(function() UIManager:close(w) end)
        end
    end
    local _, instance_before = self:filemanager()
    local top = top_widget()
    if instance_before and is_shown(instance_before) and top == instance_before then
        return self:fail("Already at SimpleUI library before home_to_library")
    end
    local ok_core, UI_core = pcall(require, "infra/sui_core")
    if not sui_parks_home() and ok_core and UI_core and UI_core.getOpenScreen then
        local _, hs_inst = UI_core.getOpenScreen()
        if hs_inst then
            -- This is an intentional tab transition.  Without the flag,
            -- SimpleUI's UIManager.close hook schedules its automatic
            -- Homescreen restore, which can race the following
            -- simpleui_go_library action and leave the next start_to_home
            -- transition without a valid Homescreen state.
            hs_inst._navbar_closing_intentionally = true
            UIManager:close(hs_inst)
            hs_inst._navbar_closing_intentionally = nil
        end
    end
    Dispatcher:execute({ simpleui_go_library = true })
    return self:deferred(function()
        local _, instance_after, chooser = self:filemanager()
        if instance_after and is_shown(instance_after) and not get_sui_home() and chooser
                and type(chooser.item_table) == "table" and #chooser.item_table > 0 then
            return self:ok({ active_widget = "simpleui_filemanager", visible_signature = visible_signature(chooser) })
        end
        return self:fail("SimpleUI library/FileManager is not visible with loaded items")
    end)
end

function SimpleUIAdapter:ensure_filemanager()
    -- A KOReader notice on top ("Book info cache database updated") would take
    -- the library action below; the base adapter closes such notices too.
    for i = #(UIManager._window_stack or {}), 1, -1 do
        local entry = UIManager._window_stack[i]
        local w = entry and (entry.widget or entry)
        if w and (w.name == "infomessage" or w.is_infomessage or w.timeout) then
            pcall(function() UIManager:close(w) end)
        end
    end
    local ok_st, SUISettings = pcall(require, "infra/sui_store")
    if ok_st and SUISettings then
        SUISettings:set("simpleui_onboarding_done", true)
    end
    local root = self.paging_root or self.library_dir
    local settings = rawget(_G, "G_reader_settings")
    if settings and root then
        local hd = settings:readSetting("home_dir")
        if hd ~= root then
            settings:saveSetting("home_dir", root)
            settings:saveSetting("lastdir", root)
            settings:flush()
        end
    end
    local FM = require("apps/filemanager/filemanager")
    local ok_core, UI_core = pcall(require, "infra/sui_core")
    local hs_inst
    if ok_core and UI_core and UI_core.getOpenScreen then
        local _
        _, hs_inst = UI_core.getOpenScreen()
    end
    -- Already on the library at the root: navigating to it again would redraw
    -- it, work the action being measured did not ask for.
    local top = top_widget()
    local on_top = FM.instance and is_shown(FM.instance)
        and (top == FM.instance or top == FM.instance.show_parent)
    if not hs_inst and on_top and FM.instance.file_chooser
            and realpath(FM.instance.file_chooser.path) == root then
        return FM
    end
    if hs_inst and not sui_parks_home() then
        UIManager:close(hs_inst)
    end
    Dispatcher:execute({ simpleui_go_library = true })
    if not FM.instance then
        FM:showFiles(root)
    elseif FM.instance.file_chooser and realpath(FM.instance.file_chooser.path) ~= root then
        FM.instance:reinit(root)
    end
    return FM
end

local ZenOSAdapter = setmetatable({}, { __index = StockAdapter })
ZenOSAdapter.__index = ZenOSAdapter

function ZenOSAdapter:ensure_filemanager()
    local root = self.paging_root or self.library_dir
    local settings = rawget(_G, "G_reader_settings")
    if settings and root then
        local hd = settings:readSetting("home_dir")
        if hd ~= root then
            settings:saveSetting("home_dir", root)
            settings:saveSetting("lastdir", root)
            settings:flush()
        end
    end
    local FM = require("apps/filemanager/filemanager")
    -- Already on the library at the root: opening the Books tab again would
    -- rebuild it, a build the action being measured did not ask for.
    local top = top_widget()
    local on_top = FM.instance and is_shown(FM.instance)
        and (top == FM.instance or top == FM.instance.show_parent)
    if on_top and FM.instance.file_chooser and realpath(FM.instance.file_chooser.path) == root then
        return FM
    end
    local open_tab = rawget(_G, "__ZEN_UI_NAVBAR_OPEN_TAB")
    if type(open_tab) == "function" then
        open_tab("books")
    else
        Dispatcher:execute({ zen_ui_show_library = true })
    end
    if not FM.instance then
        FM:showFiles(root)
    elseif FM.instance.file_chooser and realpath(FM.instance.file_chooser.path) ~= root then
        FM.instance:reinit(root)
    end
    return FM
end

local function get_zen_home()
    local ok, shared = pcall(require, "common/shared_state")
    local plugin = rawget(_G, "__ZEN_UI_PLUGIN")
    if not plugin then
        local pl = package.loaded["pluginloader"]
        if pl and pl.loaded_plugins then
            plugin = pl.loaded_plugins["zenos"] or pl.loaded_plugins["zen_ui"]
        end
    end
    return ok and shared and plugin and shared.get(plugin, "home") or nil
end

function ZenOSAdapter:startup_ready()
    local home = get_zen_home()
    if home and type(home.isActiveOnTop) == "function" and home.isActiveOnTop() then
        return self:ok({ startup_widget = "zen_home" })
    end
    local FM, instance, chooser = self:filemanager()
    if instance and is_shown(instance) and chooser then
        return self:ok({ startup_widget = "zen_filemanager", visible_signature = visible_signature(chooser) })
    end
    return self:fail("ZenOS startup UI is not active on top")
end

function ZenOSAdapter:start_to_home()
    local home = get_zen_home()
    if home and type(home.isActiveOnTop) == "function" and home.isActiveOnTop() then
        return self:fail("Already at ZenOS home before start_to_home")
    end
    local open_tab = rawget(_G, "__ZEN_UI_NAVBAR_OPEN_TAB")
    if type(open_tab) == "function" then
        open_tab("home")
    else
        Dispatcher:execute({ zen_ui_show_home = true })
    end
    return self:deferred(function()
        local home_after = get_zen_home()
        if home_after and type(home_after.isActiveOnTop) == "function" and home_after.isActiveOnTop() then
            return self:ok({ screen = "zen_home", expected_refresh = true })
        end
        if home_after and type(home_after.hasActive) == "function" and home_after.hasActive() then
            return self:ok({ screen = "zen_home", expected_refresh = true })
        end
        local stack = UIManager._window_stack or {}
        for i = #stack, 1, -1 do
            local w = stack[i] and stack[i].widget
            if w and (w.name == "home" or w._zen_navbar_tab_id == "home") then
                return self:ok({ screen = "zen_home", expected_refresh = true })
            end
        end
        local top = top_widget()
        return self:fail(string.format(
            "ZenOS home is not active on top: home=%s top=%s stack_len=%d",
            tostring(home_after ~= nil),
            tostring(top and (top.name or top._zen_navbar_tab_id or top)),
            #stack))
    end)
end

function ZenOSAdapter:home_to_library()
    local _, instance_before = self:filemanager()
    local top = top_widget()
    if instance_before and is_shown(instance_before) and top == instance_before then
        return self:fail("Already at ZenOS library before home_to_library")
    end
    local open_tab = rawget(_G, "__ZEN_UI_NAVBAR_OPEN_TAB")
    if type(open_tab) == "function" then
        open_tab("books")
    else
        Dispatcher:execute({ zen_ui_show_library = true })
    end
    -- The Books tab has already built the library; reinit only if it landed elsewhere.
    local _, instance, opened_chooser = self:filemanager()
    if instance and not (opened_chooser and realpath(opened_chooser.path) == self.library_dir) then
        instance:reinit(self.library_dir)
    end
    return self:deferred(function()
        local _, instance_after, chooser = self:filemanager()
        if instance_after and is_shown(instance_after) and chooser
                and realpath(chooser.path) == self.library_dir
                and type(chooser.item_table) == "table" and #chooser.item_table > 0 then
            return self:ok({ screen = "zen_library", path = self.library_dir,
                visible_signature = visible_signature(chooser), expected_refresh = true })
        end
        return self:fail("ZenOS library did not expose the visible populated benchmark corpus")
    end)
end

local BookshelfAdapter = setmetatable({}, { __index = StockAdapter })
BookshelfAdapter.__index = BookshelfAdapter

function BookshelfAdapter:startup_ready()
    local widget = get_live_bookshelf()
    if widget and is_shown(widget) then
        return self:ok({ startup_widget = "bookshelf" })
    end
    local _, instance, chooser = self:filemanager()
    if instance and chooser and is_shown(instance)
            and chooser and type(chooser.item_table) == "table" and #chooser.item_table > 0 then
        return self:ok({ startup_widget = "bookshelf_filemanager", visible_signature = visible_signature(chooser) })
    end
    if instance and is_shown(instance) then
        return self:ok({ startup_widget = "bookshelf_filemanager_off_top", visible_signature = visible_signature(chooser) })
    end
    local top = top_widget()
    if top and is_shown(top) then
        return self:ok({ startup_widget = "bookshelf_fallback_top", visible_signature = visible_signature(chooser) })
    end
    return self:fail(string.format("Bookshelf startup UI is not usable on top: widget=%s fm=%s fm_shown=%s top=%s stack=%d",
        tostring(widget and widget.name), tostring(instance ~= nil), tostring(is_shown(instance)),
        tostring(top and (top.name or top._zen_navbar_tab_id or top)), #(UIManager._window_stack or {})))
end

function BookshelfAdapter:start_to_home()
    return self:unsupported("Bookshelf on Stock has no standalone Home Screen")
end

function BookshelfAdapter:home_to_library()
    return StockAdapter.home_to_library(self)
end

local ProjectTitleAdapter = setmetatable({}, { __index = StockAdapter })
ProjectTitleAdapter.__index = ProjectTitleAdapter
function ProjectTitleAdapter:start_to_home()
    return self:unsupported("Project: Title has no standalone Home Screen")
end


-- CyberUI is a full-screen window of its own (a home screen plus its own paged
-- library, sorting and folders) that sits above KOReader's file browser, so the
-- library scenarios drive its screens, not the FileChooser underneath.
local CyberUIAdapter = setmetatable({}, { __index = StockAdapter })
-- Its library is its own window: moving the hidden FileChooser is nothing a reader does.
CyberUIAdapter.library_hides_file_chooser = true
CyberUIAdapter.__index = CyberUIAdapter

local cyber_last_grid

local function cyber_app()
    local ok, App = pcall(require, "cyberui/app")
    return ok and App or nil
end

local function cyber_host()
    for _, entry in ipairs(UIManager._window_stack or {}) do
        local w = entry.widget or entry
        if w and w.name == "cyberui" and type(w.setRoot) == "function" then return w end
    end
end

-- Remember the library's grid (the only one with the 1.72 cell ratio) and the
-- capacity it laid out, so the visible page can be read back.
local function cyber_hook_grid()
    local Grid = require("cyberui/ui/grid")
    if Grid._bench_hooked then return end
    Grid._bench_hooked = true
    local layout = Grid.layout
    Grid.layout = function(self, w, h)
        if self.ratio == 1.72 then
            local on_layout = self.on_layout
            self.on_layout = function(cap, pages, page)
                self._bench_cap = cap
                if on_layout then return on_layout(cap, pages, page) end
            end
            cyber_last_grid = self
        end
        return layout(self, w, h)
    end
end

local function cyber_library()
    local App = cyber_app()
    local screen = App and App.isOpen() and App.current()
    if screen and screen.id == "library" then return screen end
end

function CyberUIAdapter:ensure_filemanager()
    local root = self.paging_root or self.library_dir
    local settings = rawget(_G, "G_reader_settings")
    if settings and root then
        if settings:readSetting("home_dir") ~= root then
            settings:saveSetting("home_dir", root)
            settings:saveSetting("lastdir", root)
            settings:flush()
        end
    end
    local FM = require("apps/filemanager/filemanager")
    if not FM.instance then FM:showFiles(root) end
    cyber_hook_grid()
    local App = cyber_app()
    if App and not App.isOpen() then App.open() end
    return FM
end

-- Transient notices (for example CoverBrowser's "Book info cache database
-- updated" on a fresh home) sit above the host; they are not part of what is
-- measured, so close them like the SimpleUI adapter does.
local function cyber_dismiss_notices()
    for i = #(UIManager._window_stack or {}), 1, -1 do
        local entry = UIManager._window_stack[i]
        local w = entry and (entry.widget or entry)
        if w and w ~= cyber_host() and (w.name == "infomessage" or w.is_infomessage or w.timeout or w.modal) then
            pcall(function() UIManager:close(w) end)
        end
    end
end

function CyberUIAdapter:startup_ready()
    cyber_hook_grid()
    cyber_dismiss_notices()
    local App = cyber_app()
    local host = cyber_host()
    if App and App.isOpen() and host and top_widget() == host then
        return self:ok({ startup_widget = "cyberui_home" })
    end
    local stack_labels = {}
    for _, entry in ipairs(UIManager._window_stack or {}) do
        local w = entry.widget or entry
        stack_labels[#stack_labels + 1] = widget_label(w) .. ":" .. tostring(w.name or w.id or w.title or w.text)
    end
    return self:fail(string.format("CyberUI home is not on top: open=%s host=%s top=%s stack=%s",
        tostring(App and App.isOpen()), tostring(host ~= nil), tostring(widget_label(top_widget())), table.concat(stack_labels, ">")))
end

function CyberUIAdapter:start_to_home()
    cyber_dismiss_notices()
    local App = cyber_app()
    local screen = App and App.isOpen() and App.current()
    if not screen then return self:fail("CyberUI is not open") end
    App.go("home")
    return self:deferred(function()
        local now = App.current()
        if App.isOpen() and now and now.id == "home" and top_widget() == cyber_host() then
            return self:ok({ screen = "cyberui_home", expected_refresh = true })
        end
        return self:fail("CyberUI home is not visible on top")
    end)
end

function CyberUIAdapter:get_page_info()
    local screen = cyber_library()
    if not screen then
        self:ensure_filemanager()
        local App = cyber_app()
        if App.current() and App.current().id ~= "library" then App.go("library") end
        screen = cyber_library()
    end
    local grid = cyber_last_grid
    if not screen or not grid or not grid.items or not grid._bench_cap then return nil end
    local first = (grid.page - 1) * grid._bench_cap
    local items, parts = {}, {}
    for i = 1, #grid.children do
        local item = grid.items[first + i]
        local val = item and (item.path or (item.folder and item.folder.path))
        if val then items[#items + 1] = val; parts[#parts + 1] = val end
    end
    local sig = table.concat(parts, "\31")
    return {
        current_page = tonumber(screen.page) or 1,
        total_pages = tonumber(screen.pages) or 1,
        visible_count = #items,
        visible_signature = sig ~= "" and sig or nil,
        visible_items = items,
        per_page_capacity = grid._bench_cap,
    }
end

function CyberUIAdapter:paint_target()
    return cyber_host()
end

function CyberUIAdapter:paint_signature()
    local App = cyber_app()
    local screen = App and App.isOpen() and App.current()
    if not screen then return nil end
    if screen.id == "library" then
        local info = self:get_page_info()
        return info and info.visible_signature and string.format("library|%s|%s", tostring(info.current_page), info.visible_signature) or nil
    end
    return "screen|" .. tostring(screen.id)
end

function CyberUIAdapter:goto_page(target_page)
    local screen = cyber_library()
    if not screen then
        self:get_page_info()
        screen = cyber_library()
    end
    if not screen then return false end
    screen.page = 1
    screen:setPage(target_page)
    if target_page == 1 then cyber_app().render("ui") end
    return true
end

function CyberUIAdapter:home_to_library()
    cyber_dismiss_notices()
    local App = cyber_app()
    if not (App and App.isOpen()) then self:ensure_filemanager(); App = cyber_app() end
    if cyber_library() then return self:fail("Already at CyberUI library before home_to_library") end
    App.go("library")
    return self:deferred(function()
        local info = self:get_page_info()
        if cyber_library() and top_widget() == cyber_host() and info and info.visible_signature then
            return self:ok({ active_widget = "cyberui_library", visible_signature = info.visible_signature, expected_refresh = true })
        end
        return self:fail("CyberUI library is not visible with loaded items")
    end)
end

function CyberUIAdapter:library_first_render()
    local App = cyber_app()
    if not (App and App.isOpen()) then self:ensure_filemanager(); App = cyber_app() end
    -- a fresh library screen: first page, nothing cached on the screen object
    App.go("library")
    return self:deferred(function()
        local info = self:get_page_info()
        if cyber_library() and top_widget() == cyber_host() and info and info.visible_signature then
            return self:ok({ items_loaded = info.visible_count, visible_signature = info.visible_signature, expected_refresh = true })
        end
        return self:fail("library_first_render fail: CyberUI library has no visible items")
    end)
end

local function cyber_page_transition(self, from_page, to_page, forward)
    local screen = cyber_library()
    if not screen then self:get_page_info(); screen = cyber_library() end
    if not screen then return self:fail("CyberUI library is unavailable") end
    local info_before = self:get_page_info()
    if not info_before then return self:fail("Failed to get page info before transition") end
    if info_before.current_page ~= from_page then
        return self:fail(string.format("Precondition failed: current page %s != expected %s", tostring(info_before.current_page), tostring(from_page)))
    end
    if forward then
        if to_page ~= from_page + 1 then return self:fail("Invalid sequential transition: to_page != from_page + 1") end
        if from_page >= info_before.total_pages then return self:unsupported("Already at the last page; cannot navigate forward without wrapping") end
    else
        if to_page ~= from_page - 1 then return self:fail("Invalid backward transition: to_page != from_page - 1") end
        if from_page <= 1 then return self:unsupported("Already at page 1; cannot navigate backward") end
    end
    if info_before.visible_count == 0 or info_before.visible_signature == nil then
        return self:fail("Precondition failed: empty visible signature or zero items before transition")
    end
    screen:setPage(to_page)
    return self:deferred(function()
        local info_after = self:get_page_info()
        if not info_after or top_widget() ~= cyber_host() then return self:fail("CyberUI library is not visible after page transition") end
        if info_after.current_page ~= to_page then
            return self:fail(string.format("Page number mismatch: got %s, expected %s", tostring(info_after.current_page), tostring(to_page)))
        end
        if info_after.visible_count == 0 or info_after.visible_signature == nil then
            return self:fail("Postcondition failed: page has zero items or empty signature after transition")
        end
        if info_after.visible_signature == info_before.visible_signature then
            return self:fail("Postcondition failed: visible signature did not change across page turn")
        end
        local occlusion = occlusion_report(cyber_host())
        return self:ok({
            page_before = info_before.current_page, page_after = info_after.current_page,
            visible_count_before = info_before.visible_count, visible_count_after = info_after.visible_count,
            visible_signature_before = info_before.visible_signature, visible_signature_after = info_after.visible_signature,
            visible_items_before = info_before.visible_items, visible_items_after = info_after.visible_items,
            total_pages = info_after.total_pages,
            top_widget = occlusion.top_widget, windows_above_measured = occlusion.windows_above,
            windows_above_names = occlusion.windows_above_names,
            measured_widget_on_stack = occlusion.measured_widget_on_stack,
            fullscreen_above = occlusion.fullscreen_above, expected_refresh = true,
        })
    end)
end

function CyberUIAdapter:library_next_page_transition(from_page, to_page)
    return cyber_page_transition(self, from_page, to_page, true)
end

function CyberUIAdapter:library_prev_page_transition(from_page, to_page)
    return cyber_page_transition(self, from_page, to_page, false)
end

function CyberUIAdapter:library_folder_enter()
    if not self.sample_folder then return self:unsupported("No deterministic subfolder exists") end
    local screen = cyber_library()
    if not screen then self:get_page_info(); screen = cyber_library() end
    if not screen or not screen.trail then return self:fail("CyberUI library is unavailable") end
    screen:go(self.sample_folder)
    return self:deferred(function()
        local now = cyber_library()
        if now and now:dir() == self.sample_folder and top_widget() == cyber_host() then
            local info = self:get_page_info()
            return self:ok({ path = self.sample_folder, visible_signature = info and info.visible_signature or "", expected_refresh = true })
        end
        return self:fail("Folder-enter path postcondition failed")
    end)
end

function CyberUIAdapter:library_folder_back()
    local screen = cyber_library()
    if not screen then self:get_page_info(); screen = cyber_library() end
    if not screen or not screen.trail then return self:fail("CyberUI library is unavailable") end
    screen:goTo(1)
    return self:deferred(function()
        local now = cyber_library()
        if now and #now.trail == 1 and top_widget() == cyber_host() then
            return self:ok({ path = self.library_dir, expected_refresh = true })
        end
        return self:fail("Folder-back postcondition failed")
    end)
end

-- Page one (folders first, then the sorted books) under a sort order.
local function cyber_first_page(screen, order, cap)
    local Data = require("cyberui/data/library")
    local folders, books = screen:source()
    books = Data.sort(books, order)
    local parts = {}
    for _, f in ipairs(folders) do parts[#parts + 1] = f.path end
    for _, p in ipairs(books) do parts[#parts + 1] = p end
    local out = {}
    for n = 1, math.min(cap, #parts) do out[n] = parts[n] end
    return table.concat(out, "\31")
end

function CyberUIAdapter:change_sort_mode()
    local screen = cyber_library()
    if not screen then self:get_page_info(); screen = cyber_library() end
    if not screen then return self:unsupported("CyberUI library is unavailable") end
    local Settings = require("cyberui/settings")
    local info = self:get_page_info()
    local cap = info and info.per_page_capacity or 8
    if not self._sort_pair then
        -- Find two of CyberUI's sort orders that put different books on page one
        -- for this corpus, so a sort change is visible and verifiable.
        local orders = require("cyberui/data/library").SORTS
        for _, a in ipairs(orders) do
            for _, b in ipairs(orders) do
                if a < b and cyber_first_page(screen, a, cap) ~= cyber_first_page(screen, b, cap) then
                    self._sort_pair = { a, b }
                    break
                end
            end
            if self._sort_pair then break end
        end
        if not self._sort_pair then self._sort_pair = false end
    end
    if not self._sort_pair then
        return self:unsupported("CyberUI sort orders give the same first page on this corpus (no visible sort change)")
    end
    local before = Settings.get("library_sort", "recent")
    local after = before == self._sort_pair[1] and self._sort_pair[2] or self._sort_pair[1]
    local sig_before = (self:get_page_info() or {}).visible_signature
    Settings.save("library_sort", after)
    screen.page = 1
    cyber_app().render("ui")
    return self:deferred(function()
        local now = self:get_page_info()
        if Settings.get("library_sort") == after and now and now.visible_signature and now.visible_signature ~= sig_before then
            return self:ok({ sort_before = before, sort_after = after, expected_refresh = true })
        end
        return self:fail(string.format("change_sort_mode fail: sort=%s expected=%s", tostring(Settings.get("library_sort")), after))
    end)
end

function CyberUIAdapter:open_book()
    if not self.sample_book then return self:unsupported("Deterministic target book is missing") end
    cyber_app().openBook(self.sample_book)
    local ReaderUI = require("apps/reader/readerui")
    return self:deferred(function()
        local reader = ReaderUI.instance
        if reader and is_shown(reader) and reader.document
                and realpath(reader.document.file) == self.sample_book and reader.view then
            return self:ok({ book = self.sample_book, expected_refresh = true })
        end
        return self:fail("Target ReaderUI/document/rendered view is not active on the window stack")
    end)
end

function CyberUIAdapter:close_book()
    local ReaderUI = require("apps/reader/readerui")
    local Event = require("ui/event")
    if not ReaderUI.instance or not is_shown(ReaderUI.instance) then
        return self:fail("No active ReaderUI for close_book")
    end
    local reader = ReaderUI.instance
    -- the Home event reaches CyberUI's handler first (its fast way home)
    reader:handleEvent(Event:new("Home"))
    return self:deferred(function()
        local App = cyber_app()
        -- CyberUI >= 1.5 parks the reader by default (System > Speed): home is
        -- raised over the live book, which is closed for real later (when another
        -- book opens, or after 30 s idle on home). That is what the reader sees,
        -- so it counts; the deferred close is recorded, not hidden.
        local ok_park, Park = pcall(require, "cyberui/park")
        local parked = ok_park and Park and Park.isParked and Park.isParked() and ReaderUI.instance == reader
        if (ReaderUI.instance == nil or parked) and App and App.isOpen() and top_widget() == cyber_host() then
            return self:ok({ restored_widget = "cyberui", expected_refresh = true, reader_parked = parked and true or false })
        end
        return self:fail(string.format("close_book fail: closed=%s parked=%s cyber_open=%s top=%s",
            tostring(ReaderUI.instance == nil), tostring(parked), tostring(App and App.isOpen()), tostring(widget_label(top_widget()))))
    end, 3)
end

-- Close a book CyberUI parked under home, as its idle check does; true if one was.
function CyberUIAdapter:finish_parked_reader()
    local ok, Park = pcall(require, "cyberui/park")
    if not (ok and Park and Park.finish) then return false end
    return Park.finish() == true
end

function CyberUIAdapter:open_quick_settings()
    return self:unsupported("CyberUI has no quick-settings panel (KOReader's menu is restyled)")
end

function CyberUIAdapter:close_quick_settings()
    return self:unsupported("CyberUI has no quick-settings panel (KOReader's menu is restyled)")
end

-- m1n1mal with its own library window (m1lib/library.lua, CyberUI's way):
-- the window sits over KOReader's file browser and shows the file chooser's
-- items itself; the hidden chooser builds no rows. Page turns, folders and
-- the visible page are read from the window; data actions (sort, folders)
-- still go through the chooser, as the window's own taps do. Without the
-- window (setting off) everything falls back to the stock adapter.
local M1n1malAdapter = setmetatable({}, { __index = StockAdapter })
M1n1malAdapter.__index = M1n1malAdapter

local function m1_lib()
    local Lib = package.loaded["m1lib/library"]
    if Lib and Lib.enabled() and Lib.host() then return Lib end
end

function M1n1malAdapter:startup_ready()
    local Lib = m1_lib()
    if not Lib then return StockAdapter.startup_ready(self) end
    for i = #(UIManager._window_stack or {}), 1, -1 do
        local w = UIManager._window_stack[i].widget
        if w and w ~= Lib.host() and (w.name == "infomessage" or w.is_infomessage or w.timeout or w.modal) then
            pcall(function() UIManager:close(w) end)
        end
    end
    if Lib.onTop() and #Lib.visible() > 0 then
        return self:ok({ startup_widget = "m1n1mal_library", visible_signature = table.concat(Lib.visible(), "\31") })
    end
    return self:fail("m1n1mal library window is not on top with items")
end

function M1n1malAdapter:paint_target()
    local Lib = m1_lib()
    if not Lib then
        local fm = require("apps/filemanager/filemanager").instance
        return fm and fm.file_chooser
    end
    return Lib.host()
end

-- The window stack from the top, for a failure message.
local function m1_top_info()
    local stack = UIManager._window_stack or {}
    local out = {}
    for i = #stack, math.max(1, #stack - 4), -1 do
        local w = stack[i].widget or stack[i]
        local keys = {}
        if type(w) == "table" then
            for k, v in pairs(w) do
                if type(v) == "string" or type(v) == "number" or type(v) == "boolean" then
                    keys[#keys + 1] = tostring(k) .. "=" .. tostring(v)
                end
            end
        end
        table.sort(keys)
        local n = {}
        for j = 1, math.min(#keys, 8) do n[j] = keys[j] end
        out[#out + 1] = "[" .. i .. ":" .. table.concat(n, ",") .. "]"
    end
    return table.concat(out, " ")
end

-- The library scrolls by rows; a "page" for the benchmark is one screen of rows.
local function m1_cap(Lib) return math.max(1, Lib.state.cap or 1) end
local function m1_pages(Lib) return math.max(1, math.ceil(#Lib.state.shown / m1_cap(Lib))) end
local function m1_page(Lib)
    local top = Lib.state.top or 0
    -- scrolled to the end: the last page, whatever its length
    if top > 0 and top >= math.max(0, #Lib.state.shown - m1_cap(Lib)) then return m1_pages(Lib) end
    return math.ceil((top + 1) / m1_cap(Lib))
end
local function m1_set_page(Lib, p)
    p = math.max(1, math.min(p, m1_pages(Lib)))
    Lib.scrollBy((p - 1) * m1_cap(Lib) - (Lib.state.top or 0))
end

function M1n1malAdapter:paint_signature(target)
    local Lib = m1_lib()
    if not Lib then return visible_signature(target) end
    local sig = table.concat(Lib.visible(), "\31")
    -- a folder without books (the up arrow is not an item) is told apart by its path
    if sig == "" then return "library|empty|" .. tostring(Lib.state.path) end
    return string.format("library|%d|%s", m1_page(Lib), sig)
end

function M1n1malAdapter:get_page_info()
    local Lib = m1_lib()
    if not Lib then return StockAdapter.get_page_info(self) end
    local items = Lib.visible()
    local sig = table.concat(items, "\31")
    return {
        current_page = m1_page(Lib), total_pages = m1_pages(Lib),
        visible_count = #items, visible_signature = sig ~= "" and sig or nil,
        visible_items = items, per_page_capacity = Lib.state.cap,
    }
end

function M1n1malAdapter:goto_page(target_page)
    local Lib = m1_lib()
    if not Lib then return StockAdapter.goto_page(self, target_page) end
    m1_set_page(Lib, target_page)
    return true
end

function M1n1malAdapter:show_book_page()
    local Lib = m1_lib()
    if not Lib then return StockAdapter.show_book_page(self) end
    for i, item in ipairs(Lib.state.shown) do
        if item.path and realpath(item.path) == self.sample_book then
            m1_set_page(Lib, math.ceil(i / m1_cap(Lib)))
            break
        end
    end
    UIManager:forceRePaint()
end

local function m1_page_transition(self, from_page, to_page, forward)
    local Lib = m1_lib()
    local info_before = self:get_page_info()
    if not info_before then return self:fail("Failed to get page info before transition") end
    if info_before.current_page ~= from_page then
        return self:fail(string.format("Precondition failed: current page %s != expected %s", tostring(info_before.current_page), tostring(from_page)))
    end
    if to_page ~= from_page + (forward and 1 or -1) then
        return self:fail(string.format("Invalid sequential transition: to_page %s from_page %s", tostring(to_page), tostring(from_page)))
    end
    if forward and from_page >= info_before.total_pages then return self:unsupported("Already at the last page") end
    if not forward and from_page <= 1 then return self:unsupported("Already at page 1") end
    if info_before.visible_count == 0 then return self:fail("Precondition failed: no visible items") end
    m1_set_page(Lib, to_page)
    return self:deferred(function()
        local info_after = self:get_page_info()
        if not (Lib.onTop() and info_after) then
            return self:fail("m1n1mal library is not on top after the page turn: top=" .. m1_top_info())
        end
        if info_after.current_page ~= to_page then
            return self:fail(string.format("Page number mismatch: got %s, expected %s", tostring(info_after.current_page), tostring(to_page)))
        end
        if info_after.visible_count == 0 or info_after.visible_signature == info_before.visible_signature then
            return self:fail("Postcondition failed: visible items did not change across the page turn")
        end
        local occlusion = occlusion_report(Lib.host())
        return self:ok({
            page_before = info_before.current_page, page_after = info_after.current_page,
            visible_count_before = info_before.visible_count, visible_count_after = info_after.visible_count,
            visible_signature_before = info_before.visible_signature, visible_signature_after = info_after.visible_signature,
            visible_items_before = info_before.visible_items, visible_items_after = info_after.visible_items,
            total_pages = info_after.total_pages,
            top_widget = occlusion.top_widget, windows_above_measured = occlusion.windows_above,
            windows_above_names = occlusion.windows_above_names,
            measured_widget_on_stack = occlusion.measured_widget_on_stack,
            fullscreen_above = occlusion.fullscreen_above, expected_refresh = true,
            partial_paint = require("m1lib/host").paint_partial,
        })
    end)
end

function M1n1malAdapter:library_next_page_transition(from_page, to_page)
    if not m1_lib() then return StockAdapter.library_next_page_transition(self, from_page, to_page) end
    return m1_page_transition(self, from_page, to_page, true)
end

function M1n1malAdapter:library_prev_page_transition(from_page, to_page)
    if not m1_lib() then return StockAdapter.library_prev_page_transition(self, from_page, to_page) end
    return m1_page_transition(self, from_page, to_page, false)
end

-- Window shown at `dir` with items, on top.
local function m1_at(self, dir, extra)
    return self:deferred(function()
        local Lib = m1_lib()
        local items = Lib and Lib.visible() or {}
        -- (a folder may be empty: its path and the window on top are the proof)
        if Lib and Lib.onTop() and Lib.state.path and realpath(Lib.state.path) == dir
                and (#items > 0 or dir ~= self.library_dir) then
            local out = { visible_signature = table.concat(items, "\31"), expected_refresh = true }
            for k, v in pairs(extra or {}) do out[k] = v end
            return self:ok(out)
        end
        return self:fail(string.format("m1n1mal library not shown at %s (path=%s top=%s)", tostring(dir),
            tostring(Lib and Lib.state.path), tostring(Lib and Lib.onTop())))
    end)
end

function M1n1malAdapter:home_to_library()
    if not m1_lib() then return StockAdapter.home_to_library(self) end
    local FM = self:ensure_filemanager()
    if FM.instance then FM.instance:reinit(self.library_dir) end
    return m1_at(self, self.library_dir, { active_widget = "m1n1mal_library" })
end

function M1n1malAdapter:library_first_render()
    if not m1_lib() then return StockAdapter.library_first_render(self) end
    local FM = self:ensure_filemanager()
    if FM.instance then FM.instance:reinit(self.library_dir) end
    return m1_at(self, self.library_dir)
end

function M1n1malAdapter:library_folder_enter()
    if not m1_lib() then return StockAdapter.library_folder_enter(self) end
    if not self.sample_folder then return self:unsupported("No deterministic subfolder exists") end
    local _, _, chooser = self:filemanager()
    chooser:changeToPath(self.sample_folder)
    return m1_at(self, self.sample_folder, { path = self.sample_folder })
end

function M1n1malAdapter:library_folder_back()
    if not m1_lib() then return StockAdapter.library_folder_back(self) end
    local _, _, chooser = self:filemanager()
    chooser:changeToPath(self.library_dir)
    return m1_at(self, self.library_dir, { path = self.library_dir })
end

function M1n1malAdapter:change_sort_mode()
    local Lib = m1_lib()
    if not Lib then return StockAdapter.change_sort_mode(self) end
    local _, instance = self:filemanager()
    local settings = rawget(_G, "G_reader_settings")
    local before_mode = settings:readSetting("collate", "strcoll")
    local before_sig = table.concat(Lib.visible(), "\31")
    local after_mode = before_mode == "size" and "strcoll" or "size"
    instance:onSetSortBy(after_mode)
    instance:onSetReverseSorting(not settings:isTrue("reverse_sorting"))
    return self:deferred(function()
        local after_sig = table.concat(Lib.visible(), "\31")
        if Lib.onTop() and settings:readSetting("collate", "strcoll") == after_mode and after_sig ~= before_sig then
            return self:ok({ sort_before = before_mode, sort_after = after_mode, expected_refresh = true })
        end
        return self:fail("change_sort_mode: the m1n1mal library did not show the new order")
    end)
end

function M1n1malAdapter:close_book()
    local ReaderUI = require("apps/reader/readerui")
    if not ReaderUI.instance or not is_shown(ReaderUI.instance) then
        return self:fail("No active ReaderUI for close_book")
    end
    if not m1_lib() then return StockAdapter.close_book(self) end
    ReaderUI.instance:onHome()
    return self:deferred(function()
        local Lib = m1_lib()
        if ReaderUI.instance == nil and Lib and Lib.onTop() then
            return self:ok({ restored_widget = "m1n1mal_library", expected_refresh = true })
        end
        return self:fail(string.format("close_book fail: closed=%s top=%s", tostring(ReaderUI.instance == nil),
            tostring(widget_label(top_widget()))))
    end, 3)
end

function M1n1malAdapter:close_quick_settings()
    local Lib = m1_lib()
    if not Lib then return StockAdapter.close_quick_settings(self) end
    local FM = require("apps/filemanager/filemanager")
    local container = FM.instance and FM.instance.menu and FM.instance.menu.menu_container
    if not container then return self:fail("No quick-settings menu to close") end
    FM.instance.menu:onCloseFileManagerMenu()
    return self:deferred(function()
        -- the scenarios before open the menu again without closing the one open (the stock check
        -- does not notice: it only looks for the file browser): close those left over
        local stack = UIManager._window_stack or {}
        for i = #stack, 1, -1 do
            local w = stack[i].widget
            if w and w ~= Lib.host() and w ~= FM.instance and w.ignore == "height" then
                pcall(function() UIManager:close(w) end)
            end
        end
        if not is_shown(container) and Lib.onTop() then return self:ok({ expected_refresh = true }) end
        return self:fail("Quick-settings menu did not close back to the m1n1mal library: top=" .. m1_top_info())
    end)
end

local function backend_for(config_name)
    if config_name:find("cyberui", 1, true) then return CyberUIAdapter end
    if config_name:find("m1n1mal", 1, true) then return M1n1malAdapter end
    if config_name:find("simpleui", 1, true) then return SimpleUIAdapter end
    if config_name:find("zenos", 1, true) then return ZenOSAdapter end
    if config_name:find("project_title", 1, true) then return ProjectTitleAdapter end
    if config_name:find("bookshelf", 1, true) then return BookshelfAdapter end
    return StockAdapter
end

function Adapters.get_adapter(config_name, library_dir, sample_book, sample_folder)
    return backend_for(config_name):new(library_dir, sample_book, sample_folder)
end

Adapters.visible_signature = visible_signature
return Adapters
