--  Pulling wezterm Api
local wezterm = require 'wezterm'

-- This will hold the configuration
local config = wezterm.config_builder()

-- -------------------------------- /
-- Config Starts :) here            |
-- --------------------------------- / 
 config.front_end = "OpenGL"
config.enable_wayland = true
config.automatically_reload_config = true
config.enable_tab_bar = true
-- Intial Geometory and cursor style  for new windows:
config.cursor_thickness = 1.0
config.default_cursor_style = 'BlinkingBlock'
config.initial_cols=120
config.initial_rows=30
config.window_decorations = "NONE"
config.hide_tab_bar_if_only_one_tab = true
config.use_fancy_tab_bar = false
config.window_background_opacity = 0.6 
-- Font size and Color scheme changing 
config.font_size=11 
config.color_scheme = 'Tokyo Night'

--config.color_scheme = 'rose-pine-moon'
config.colors = {
  cursor_bg = "#ffb86c",
  cursor_fg = "#1a1a1a",
  cursor_border = "#ffb86c",
}
config.font = wezterm.font_with_fallback({
  "JetBrainsMono Nerd Font Mono",
  "Twemoji",
  "Noto Color Emoji",
})
config.window_padding = {
    left = 3,
    right = 3, 
    top = 0,
    bottom = 0,
}
-- ---------------------------------------/
--  Keybinds and stuff                    |
--  --------------------------------------/

-- timeout_milliseconds defaults to 1000 and can be omitted
config.leader = { key = 'a', mods = 'CTRL', timeout_milliseconds = 4001 }
config.keys = {
  {
    key = '|',
    mods = 'LEADER|SHIFT',
    action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' },
  },
  -- Send "CTRL-A" to the terminal when pressing CTRL-A, CTRL-A
  {
    key = '-',
    mods = 'LEADER',
    action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' },
  },
}


-- Finally, returning  the configuration to wezterm :
return config
