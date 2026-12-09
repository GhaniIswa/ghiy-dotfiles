-- Generic floating position
hl.window_rule({
  match = { float = true },
  center = true
})

-- Picture-in-Picture
hl.window_rule({
  match             = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" },
  float             = true,
  keep_aspect_ratio = true,
  size              = { "max(monitor_w, monitor_h)*0.25", "min(monitor_w, monitor_h)*0.25" },
  pin               = true,
})

-- Workspace
local gamingWorkspace = "name:G"

-- Steam
hl.window_rule({ match = { class = "^(steam)$"}, center = true })
hl.window_rule({ match = { class = "^(steam)$", title = "^(Friends List)$" }, float = true })
hl.window_rule({ match = { class = "^(steam)$", title = "^(Launching\\.{3})$" }, float = true, center = true, workspace = gamingWorkspace })
hl.window_rule({ match = { class = "^(gamescope)$"}, fullscreen = true, workspace = gamingWorkspace })
hl.window_rule({ match = { class = "^(steam_app.*)"}, float = true })

hl.window_rule({
	match = {
		float = true,
		title = ".*",
		xwayland = 1,
	},

	center = false,
})

-- Games
hl.window_rule({
  match = { class = "^(steam_app_faugus.*)$"},
  workspace = gamingWorkspace
})

hl.window_rule({ match = { class = "^(Terraria.bin.x86_64|RimWorldLinux|Minecraft.*|com.mojang.minecraft)$"}, workspace = gamingWorkspace })

-- Float stuff
hl.window_rule({
  match = {
    class = "^(nwg-look|wiremix)"
  },
  float = true,
  size  = { 630, 430}
})

hl.window_rule({
  match = {
    class = "^(nwg-displays)"
  },
  float = true,
  size  = { 1020, 700}
})

hl.window_rule({
  match = { class = "^(impala)$"},
  float = true,
  size = { 750, 550 }
})

hl.window_rule({
  match = { class = "^(music-player)"},
  float = true,
  size = { 930, 597 }
})

-- Ignore maximize requests from all apps
hl.window_rule({
  match = { class = ".*" },
  suppress_event = "maximize",
})

-- Opacity Overrides
hl.window_rule({ match = { class = "^(kitty)" }, opacity = "1.0 override" })
hl.window_rule({ match = { class = "^(mpv)$" }, opacity = "1.0 override" })

-- Blur
hl.layer_rule({
  match = {
    namespace = "launcher|rofi|waybar|notifications"
  },
  blur = true,
  animation = "popin 75%",
  ignore_alpha = 0.5,
})
