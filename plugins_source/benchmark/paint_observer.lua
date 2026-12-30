-- Target-content paint observation. Records are scoped to one action and never
-- escape into result history with widget/owner references attached.
local Observer = {}

function Observer.effectiveMode(chooser)
    return chooser and (chooser.display_mode or chooser.display_mode_type) or "stock"
end

function Observer.install(UI, resolve, signature, now)
    local original_repaint = UI._repaint
    local samples
    local observer = {}
    local function pack(...) return {n=select("#", ...), ...} end
    local function repaint(manager, ...)
        if not samples then return original_repaint(manager, ...) end
        -- Resolve on every repaint, AFTER the action may have replaced chooser.
        local target = resolve()
        local own = target and rawget(target, "paintTo")
        local paint = target and target.paintTo
        local painted = {}
        if paint then
            target.paintTo = function(widget, ...)
                local result = pack(paint(widget, ...))
                if widget == target then
                    painted[#painted+1] = {owner=target, page=target.page, signature=signature(target)}
                end
                return unpack(result, 1, result.n)
            end
        end
        -- The window holding the target may put the target's content on screen
        -- without painting the target itself (a whole-window picture copied
        -- back): a paint of that window counts as a paint of the target.
        local parent = target and rawget(target, "show_parent")
        local parent_own = parent and parent ~= target and rawget(parent, "paintTo")
        local parent_paint = parent and parent ~= target and parent.paintTo
        if parent_paint then
            parent.paintTo = function(widget, ...)
                local before = #painted
                local result = pack(parent_paint(widget, ...))
                -- only when the target itself was not painted inside
                if widget == parent and #painted == before then
                    painted[#painted+1] = {owner=target, page=target.page, signature=signature(target)}
                end
                return unpack(result, 1, result.n)
            end
        end
        local result = pack(pcall(original_repaint, manager, ...))
        if target then target.paintTo = own end
        if parent_paint then parent.paintTo = parent_own end
        if not result[1] then error(result[2], 0) end
        local at = now()
        for _, frame in ipairs(painted) do
            frame.at = at
            -- A pathological action fails closed instead of retaining trees
            -- indefinitely. Normal library actions paint once or twice.
            if #samples < 64 then samples[#samples+1] = frame end
        end
        return unpack(result, 2, result.n)
    end
    UI._repaint = repaint
    function observer:begin() samples = {} end
    function observer:first()
        local target = resolve()
        if not target then return nil end
        local wanted = signature(target)
        for _, frame in ipairs(samples or {}) do
            if frame.owner == target and frame.page == target.page
                    and frame.signature ~= nil and frame.signature == wanted then
                return frame.at, frame.signature
            end
        end
    end
    function observer:stop() samples = nil end
    function observer:restore()
        if UI._repaint == repaint then UI._repaint = original_repaint end
        samples = nil
    end
    return observer
end

return Observer
