require("autostart")
require("animations")
require("decorations")
require("environment")
require("inputs")
require("keybinds")
require("misc")
require("monitors")
require("windowrules")
require("workspaces")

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
