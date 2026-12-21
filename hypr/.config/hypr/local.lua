-- ~/.config/hypr/local.lua
-- Loaded last by Ricelin's hyprland.lua (pcall(require, "local")), and not part of the
-- managed deploy, so `ricelin update` should leave it alone. Your own setup lives here.

local mainMod  = "SUPER"
local terminal = "ghostty"
local menu     = "bemenu-run"
local browser  = "firefox"
local fileManager = terminal .. "-e lf"

---------------------------------------------------------------------------- environment
hl.env("EDITOR", "nvim")
hl.env("TERMINAL", "ghostty")
hl.env("BROWSER", "firefox")

---------------------------------------------------------------------------- monitors
-- Ricelin ships a single auto monitor; this overrides it for your hardware.
hl.monitor({
	output 		= "DP-1",
	mode 		= "3440x1440@165",
	position 	= "0x0",
	scale 		= 1,
	bitdepth 	= 10,
	cm 		= "hdr",

	-- AW3423DWF luminance mapping (QD-OLED)
	sdr_min_luminance 	= 0.005,
	sdr_max_luminance 	= 200,
	min_luminance 		= 0.0,
	max_luminance 		= 1000,
	max_avg_luminance 	= 250
})
-- TODO: add your ASUS on DP-2 (1920x1080@60 at 3440x0). It was not in the hyprland.lua
-- you sent, so copy that block over from your working setup.

---------------------------------------------------------------------------- layout
-- Decoration (gaps, borders, blur, rounding) stays Ricelin's: it recolours borders from
-- the wallpaper and the pill matches its gaps. Only the layout is yours.
hl.config({
	general = {
		layout = "scrolling",
	},
	scrolling = {
		direction			= "right",
		column_width 			= 0.333,
		follow_focus 			= true,
		fullscreen_on_one_column 	= true,
		focus_fit_method 		= 1,
		explicit_column_widths		= "0.25, 0.333, 0.5, 0.667, 1.0",
	},
	input = {
		repeat_delay = 300,
		repeat_rate  = 42,
	},
	cursor = {
		inactive_timeout = 3,
	},
	plugin = {
		scrolloverview = {
			gesture_distance = 300,
			scale = 0.5,
			workspace_gap = 100,
			layout = "vertical",
			wallpaper = 2,
			wallpaper_layer = "auto",
			blur = true,
			shadow = { enabled = true, range = 50 },
		},
	},
})

---------------------------------------------------------------------------- autostart
-- Ricelin's autostart handles wallpaper, lock, idle, polkit, clipboard and the pill.
-- Waybar, hyprpaper, dunst and hyprlock are intentionally not started.
hl.on("hyprland.start", function()
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
	hl.exec_cmd("hyprpm reload")
	hl.exec_cmd(os.getenv("HOME") .. "/.local/bin/foot-theme watch")
end)

---------------------------------------------------------------------------- binds
hl.bind(mainMod .. " + Return",    hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + D",         hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + W",         hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + R",         hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + E",         hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + Q",         hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exit())
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

hl.bind(mainMod .. " + SHIFT + Space", hl.dsp.window.float())
hl.bind("ALT + Tab",         hl.dsp.exec_cmd("snappy-switcher next --mod alt"))
hl.bind("ALT + SHIFT + Tab", hl.dsp.exec_cmd("snappy-switcher prev --mod alt"))

hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + F",         hl.dsp.window.fullscreen({ mode = 1, action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = 0, action = "toggle" }))

hl.bind(mainMod .. " + SHIFT + J", hl.dsp.layout("move +col"))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.layout("move -col"))
hl.bind(mainMod .. " + bracketright", hl.dsp.layout("colresize +0.05"))
hl.bind(mainMod .. " + bracketleft",  hl.dsp.layout("colresize -0.05"))
hl.bind(mainMod .. " + equal", hl.dsp.layout("colresize +conf"))
hl.bind(mainMod .. " + minus", hl.dsp.layout("colresize -conf"))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.layout("swapcol r"))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.layout("swapcol l"))

hl.bind("SUPER + g", function()
	hl.plugin.scrolloverview.overview("toggle all")
end)

-- mpd via mpc (P, comma, period)
hl.bind(mainMod .. " + P",      hl.dsp.exec_cmd("mpc toggle"))
hl.bind(mainMod .. " + comma",  hl.dsp.exec_cmd("mpc prev"))
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd("mpc next"))

-- Floating scratch terminal: SUPER+SHIFT+Return opens a foot window outside the
-- scrolling layout. It is a normal floating window, so SUPER+left-drag moves it and
-- SUPER+right-drag resizes it.
hl.window_rule({
	name   = "float-term-scratch",
	match  = { class = "^com[.]local[.]scratch$" },
	float  = true,
	size   = { 1100, 700 },
	center = true,
})
hl.bind(mainMod .. " + SHIFT + Return",
	hl.dsp.exec_cmd(terminal .. " --gtk-single-instance=false --class=com.local.scratch"))
