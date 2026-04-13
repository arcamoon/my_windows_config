local wezterm = require("wezterm")
local config = wezterm.config_builder()
config.color_scheme = "tokyonight_moon"
config.font = wezterm.font("GeistMono NFM Medium")
config.font_size = 10.4
config.window_background_opacity = 0.98

config.window_decorations = "RESIZE"
config.window_padding = {
	left = 12,
	right = 12,
	top = 0,
	bottom = 5,
}
config.harfbuzz_features = { "calt=1", "liga=1", "clig=1" }

config.default_cwd = "E:/"
-- Configuración de pestañas (Tabs)
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = false

-- --- COMPORTAMIENTO ---
config.default_prog = { "pwsh.exe", "-NoLogo" } -- Cambia esto a 'powershell.exe' si no usas PowerShell 7

-- Tratamiento de mayúsculas con tildes
local function detect_uppercase_to_accent(letter)
	return function(window, pane)
		local mods, leds = window:keyboard_modifiers()
		if leds:find("CAPS_LOCK") then
			if letter == "á" then
				window:perform_action(wezterm.action.SendKey({ key = "Á", mods = "" }), pane)
			elseif letter == "é" then
				window:perform_action(wezterm.action.SendKey({ key = "É", mods = "" }), pane)
			elseif letter == "í" then
				window:perform_action(wezterm.action.SendKey({ key = "Í", mods = "" }), pane)
			elseif letter == "ó" then
				window:perform_action(wezterm.action.SendKey({ key = "Ó", mods = "" }), pane)
			elseif letter == "ú" then
				window:perform_action(wezterm.action.SendKey({ key = "Ú", mods = "" }), pane)
			end
		else
			window:perform_action(wezterm.action.SendKey({ key = letter, mods = "" }), pane)
		end
	end
end

config.keys = {
	{
		key = "á",
		mods = "",
		action = wezterm.action_callback(detect_uppercase_to_accent("á")),
	},
	{
		key = "é",
		mods = "",
		action = wezterm.action_callback(detect_uppercase_to_accent("é")),
	},
	{
		key = "í",
		mods = "",
		action = wezterm.action_callback(detect_uppercase_to_accent("í")),
	},
	{
		key = "ó",
		mods = "",
		action = wezterm.action_callback(detect_uppercase_to_accent("ó")),
	},
	{
		key = "ú",
		mods = "",
		action = wezterm.action_callback(detect_uppercase_to_accent("ú")),
	},
	{
		key = "Space",
		mods = "CTRL",
		action = wezterm.action.SendKey({ key = "Space", mods = "CTRL" }),
	},
}

return config
