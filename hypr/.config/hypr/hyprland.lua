local util = require("hyprland.util")

hl.monitor(util.eDP_1)
hl.monitor(util.DP_2)

hl.bind(
    "switch:on:Lid Switch",
    function()
        hl.monitor({ output = "eDP-1", disabled = true })
    end
)
hl.bind(
    "switch:off:Lid Switch",
    function()
        hl.monitor({ output = "eDP-1", disabled = false })
    end
)

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("playerctld daemon")
    hl.exec_cmd("hyprpaper & swaync & hypridle & blueman-applet &")
end)

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

require("hyprland.looks")
require("hyprland.input")
require("hyprland.keys")
