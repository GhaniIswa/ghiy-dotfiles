-- Auto-start config
-- if you dont use UWSM add your auto start programs here, otherwise use XDG autostart https://wiki.archlinux.org/title/XDG_Autostart
hl.config({
  animations = {
    enabled = false
  },
})

hl.on("hyprland.start", function ()
  hl.exec_cmd("systemctl --user start hyprpolkitagent")
  hl.exec_cmd("dbus-update-activation-environment --systemd QT_QPA_PLATFORMTHEME")
  hl.exec_cmd("waybar")
  hl.exec_cmd("mako")
  hl.exec_cmd("awww-daemon & sleep 0.1 && awww img /home/ghani/Pictures/Wallpapers/me.png")
end)
