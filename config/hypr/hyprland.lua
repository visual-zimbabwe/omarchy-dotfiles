-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- Float Omafinance Alerts watchlist like mpv (floating over tiled windows,
-- centered, corner/edge resizable via Hyprland's global resize_on_border).
o.window({ title = "^Omafinance Alerts$" }, {
  float = true,
  center = true,
  size = { 660, 760 },
})

-- Workaround for omacom/omaview#26 & #63: Omaview 0.1.2 uses
-- Screen.desktopAvailableWidth/Height (combined virtual desktop across all
-- monitors), causing it to overflow on stacked multi-monitor setups. Cap its
-- max size to 80% of the active monitor until the upstream fix lands.
o.window("omaview", {
  max_size = "monitor_w*0.8 monitor_h*0.8",
})

-- Added by the Omarchy Workspace Layout plugin: registers its Lua tiling layouts.
do local path = (os.getenv("XDG_CONFIG_HOME") or os.getenv("HOME") .. "/.config") .. "/hypr/omarchy-workspace-layout.lua"; local file = io.open(path, "r"); if file then file:close(); dofile(path) end end
