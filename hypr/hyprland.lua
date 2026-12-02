require("config.autostart")
require("config.animations")
require("config.decorations")
require("config.environment")
require("config.inputs")
require("config.keybinds")
require("config.misc")
require("monitors")
require("config.windowrules")
require("config.workspaces")

local ok, colors = pcall(require, "colors")
if ok and type(colors) == "table" then
  hl.config({
    general = {
      col = {
        active_border = colors.primary,
        inactive_border = colors.surface_container,
      },
    },
  })
end
