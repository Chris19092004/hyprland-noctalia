local wezterm = require 'wezterm'
local act = wezterm.action
local config = {}

config.window_background_opacity = 0.80
config.wayland_window_background_blur = true

config.font = wezterm.font('JetBrains Mono', { weight = 'Bold' })

config.default_cursor_style = 'BlinkingUnderline'
cursor_blink_rate = 200
config.cursor_blink_ease_in = 'Linear'
config.cursor_blink_ease_out = 'Linear'

config.color_scheme = "Noctalia"

config.window_close_confirmation = "NeverPrompt"

-- Tab Bar Customization
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = true
config.tab_bar_at_bottom = true
config.show_new_tab_button_in_tab_bar = false
config.tab_max_width = 50

config.colors = {
	tab_bar = {
		background = "rgba(0, 0, 0, 0)",

		active_tab = {
			bg_color = "rgba(255, 255, 255, 0.15)",
      			fg_color = "#cccccc",
      			intensity = "Bold",
			italic = true,
		
		},

		inactive_tab = {
      			bg_color = "rgba(0, 0, 0, 0)",
      			fg_color = "#888888",
			intensity = "Half"
    		},

    		inactive_tab_hover = {
      			bg_color = "rgba(255, 255, 255, 0.08)",
      			fg_color = "#cccccc",
    		},
  	},
}

-- Keybinds

local mod = 'CTRL|SHIFT'

config.keys = {
  -- New Split
  {
    key = 'Enter',
    mods = mod,
    action = act.SplitHorizontal { domain = 'CurrentPaneDomain' },
  },

  {
    key = 'Space',
    mods = mod,
    action = act.SplitVertical { domain = 'CurrentPaneDomain' },
  },

  -- New Tab
  {
    key = 'T',
    mods = mod,
    action = act.SpawnTab 'CurrentPaneDomain',
  },

  -- Close current split
  {
    key = 'q',
    mods = 'CTRL|SHIFT',
    action = act.CloseCurrentPane { confirm = false },
  },
}

return config
