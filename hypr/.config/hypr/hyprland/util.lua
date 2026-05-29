---@module "hyprland.util"
local M = {}

---@class HL.MonitorSpec
M.eDP_1 = {
    output   = "eDP-1",
    mode     = "preferred",
    position = "0x0",
    scale    = "1",
}

---@class HL.MonitorSpec
M.DP_2 = {
    output = "DP-2",
    mode = "preferred",
    position = '1920x0',
    scale = "1",
}

---@param text string
M.test = function(text)
    hl.notification.create({ text = text, duration = 2000 })
end

return M
