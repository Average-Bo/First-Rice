-- ~/.config/hypr/hyprland.lua  (Hyprland 0.55+)
-- Draft: created by Tyler Powell

local mainMod  = "SUPER"
local terminal = "foot"
local menu     = "bemenu-run"
local browser  = "firefox"
local fileManager = terminal .. " lf"

--------------------------------------------------------------------------------------------------------------------------------	environment
hl.env("XCURSOR_SIZE", "24")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("EDITOR", "nvim")
hl.env("TERMINAL", "foot")
hl.env("BROWSER", "firefox")

--------------------------------------------------------------------------------------------------------------------------------	monitors
-- Find real output names and the exact refresh rate with: hyprctl monitors
hl.monitor({
	output 		= "DP-1",
    	mode 		= "3440x1440@165",
    	position 	= "0x0",
	scale 		= 1,
    	bitdepth 	= 10,
    	cm 		= "hdr",

   	 -- AW3423DWF Luminance Mapping (Critical for QD-OLED)
    	sdr_min_luminance 	= 0.005, -- Prevents raised gray blacks on OLED (default is 0.2)
    	sdr_max_luminance 	= 200,   -- Maps SDR white to ~200 nits (AW3423DWF SDR cap is ~250 nits)
    	min_luminance 		= 0.0,
   	max_luminance 		= 1000,      -- Use 1000 for HDR Peak 1000 mode, or 400 for DisplayHDR True Black 400
   	max_avg_luminance 	= 250
})

--------------------------------------------------------------------------------------------------------------------------------	settings
hl.config({
    	general = {
        	layout      = "scrolling",
       		gaps_in     = 5,
        	gaps_out    = 10,
        	border_size = 2,

		col = {
			active_border	= { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},

		allow_tearing = false,

	},

    	scrolling = {
		direction			= "right",
		column_width 			= 0.333,
		follow_focus 			= true,
		fullscreen_on_one_column 	= true,
		focus_fit_method 		= 1,
		explicit_column_widths		= "0.25, 0.333, 0.5, 0.667, 1.0",
	},

	decoration = {
		rounding	= 13,
		rounding_power	= 8,

		-- Transparency
		active_opacity		= 1,
		inactive_opacity	= 0.8,

		shadow = {
            		enabled      = true,
            		range        = 4,
            		render_power = 3,
            		color        = 0xee1a1a1a,
		},

		blur = {
			enabled		= true,
			size		= 4,
			passes		= 2,
			vibrancy	= 0.2,
		}
	},

	input = {
        	kb_layout    = "us",		-- faster repeated characters from long press
		repeat_delay = 300,             -- replaces xset from xorg
        	repeat_rate  = 42,
        	follow_mouse = 1,
    	},

    	cursor = {
        	inactive_timeout = 3,           -- replaces unclutter
    	},

    	animations = {
        	enabled = true,
    	},

    	misc = {
        	disable_hyprland_logo = true,
    	},

	----------------------------------------------------------------------------------------------------------------	scrolloverview plugin
    	plugin = {
        	scrolloverview = {
            		gesture_distance = 300, 	-- how far is the "max" for the gesture
            		scale = 0.5, 			-- preferred overview scale
            		workspace_gap = 100,
            		layout = "vertical", 		-- vertical, horizontal, or auto (per-monitor orientation)
            		wallpaper = 2, 			-- 0: global only, 1: per-workspace only, 2: both
            		wallpaper_layer = "auto", 	-- auto, background, or bottom
            		blur = true, 			-- blur only the main overview wallpaper

            		shadow = {
                		enabled = true,
                		range = 50,
            		},
        	},
    	},
})

-- Toggle ScrollOverview with SUPER+g
hl.bind("SUPER + g", function()
    	hl.plugin.scrolloverview.overview("toggle all")
end)

--------------------------------------------------------------------------------------------------------------------------------	window dragging fix
hl.window_rule({
	-- Fix some dragging issues with XWayland
    	name  = "fix-xwayland-drags",
    	match = {
        	class      = "^$",
        	title      = "^$",
        	xwayland   = true,
        	float      = true,
        	fullscreen = false,
        	pin        = false,
    	},

    	no_focus = true,
})

--------------------------------------------------------------------------------------------------------------------------------	animation behavior
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("md3_standard", { type = "bezier", points = { { 0.2, 0 }, { 0, 1 } } })
hl.curve("md3_decel", { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })
hl.curve("md3_accel", { type = "bezier", points = { { 0.3, 0 }, { 0.8, 0.15 } } })
hl.curve("overshot", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.0 } } })
hl.curve("crazyshot", { type = "bezier", points = { { 0.1, 1.0 }, { 0.76, 0.92 } } })
hl.curve("hyprnostretch", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.0 } } })
hl.curve("menu_decel", { type = "bezier", points = { { 0.1, 1 }, { 0, 1 } } })
hl.curve("menu_accel", { type = "bezier", points = { { 0.38, 0.04 }, { 1, 0.07 } } })
hl.curve("easeInOutCirc", { type = "bezier", points = { { 0.85, 0 }, { 0.15, 1 } } })
hl.curve("easeOutCirc", { type = "bezier", points = { { 0, 0.55 }, { 0.45, 1 } } })
hl.curve("easeOutExpo", { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1 } } })
hl.curve("softAcDecel", { type = "bezier", points = { { 0.26, 0.26 }, { 0.15, 1 } } })
hl.curve("md2", { type = "bezier", points = { { 0.4, 0 }, { 0.2, 1 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 3, bezier = "md3_decel", style = "popin 60%" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3, bezier = "md3_decel", style = "popin 60%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "md3_accel", style = "popin 60%" })
hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "md3_decel" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 3, bezier = "menu_decel", style = "slide" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.6, bezier = "menu_accel" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 2, bezier = "menu_decel" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 4.5, bezier = "menu_accel" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 7, bezier = "menu_decel", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3, bezier = "md3_decel", style = "slidevert" })

--------------------------------------------------------------------------------------------------------------------------------	autostart
-- mpd: run it as a user service instead:  systemctl --user enable --now mpd
hl.on("hyprland.start", function()
    	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    	hl.exec_cmd("systemctl --user start hyprpolkitagent")
    	hl.exec_cmd("waybar")
    	hl.exec_cmd("hyprpaper")
    	hl.exec_cmd("dunst")
    	hl.exec_cmd("hypridle")
	hl.exec_cmd("hyprpm reload")
end)

--------------------------------------------------------------------------------------------------------------------------------	launchers
hl.bind(mainMod .. " + Return",    hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + D",         hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + W",         hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + R",         hl.dsp.exec_cmd(terminal .. " lf"))
hl.bind(mainMod .. " + BackSpace", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + Q",         hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exit())   -- uwsm users: replace this

--------------------------------------------------------------------------------------------------------------------------------	floating + mouse controls
hl.bind(mainMod .. " + SHIFT + Space", hl.dsp.window.float())          -- togglefloating
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

--------------------------------------------------------------------------------------------------------------------------------	navigation keybinds
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))

-- hl.bind(mainMod .. "+Space", hl.dsp.exec_cmd(ipc ..  " panel-toggle launcher"))		-- [TODO] idk this is fucked up
hl.bind("ALT + Tab", hl.dsp.exec_cmd("snappy-switcher next --mod alt"))
hl.bind("ALT + SHIFT + Tab", hl.dsp.exec_cmd("snappy-switcher prev --mod alt"))
-- Move focus with mainMod + hjkl
hl.bind(mainMod .. " + H",  hl.dsp.focus({ direction = "left" }))				-- focus left
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))				-- focus right
hl.bind(mainMod .. " + K",    hl.dsp.focus({ direction = "up" }))				-- focus up
hl.bind(mainMod .. " + J",  hl.dsp.focus({ direction = "down" }))				-- focus down
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = 1, action = "toggle" }))		-- toggle fullscreen
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = 0, action = "toggle" }))	-- toggle absolute fullscreen

hl.bind(mainMod .. " + SHIFT + J", hl.dsp.layout("move +col"))					-- column up
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.layout("move -col"))					-- column down
hl.bind(mainMod .. " + bracketright", hl.dsp.layout("colresize +0.05"))				-- increase column width
hl.bind(mainMod .. " + bracketleft",  hl.dsp.layout("colresize -0.05"))				-- decrease column width
hl.bind(mainMod .. " + equal", hl.dsp.layout("colresize +conf"))				-- increase column width by specified values
hl.bind(mainMod .. " + minus", hl.dsp.layout("colresize -conf"))				-- decrease column width by specified values
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.layout("swapcol r"))					-- swap currently focused column with columnto the right
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.layout("swapcol l"))					-- swap currently focused column with column to the left


-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

--------------------------------------------------------------------------------------------------------------------------------	media / screenshots
hl.bind(mainMod .. " + P",      hl.dsp.exec_cmd("mpc toggle"))
hl.bind(mainMod .. " + comma",  hl.dsp.exec_cmd("mpc prev"))
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd("mpc next"))

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })

hl.bind("Print",         hl.dsp.exec_cmd('grim -g "$(slurp -d)" - | wl-copy'))					-- Snip/screenshot
hl.bind("SHIFT + Print", hl.dsp.exec_cmd('grim -g "$(slurp -d)" ~/Pictures/shot-$(date +%F-%H%M%S).png'))	-- Full screenshot, save to ~/Pictures
