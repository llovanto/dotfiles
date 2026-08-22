local wezterm = require 'wezterm'

local config = wezterm.config_builder()

config.font = wezterm.font 'MesloLGS NF'
config.font_size = 14.5

config.initial_rows = 30
config.initial_cols = 90

config.window_decorations = "RESIZE"
config.show_new_tab_button_in_tab_bar = false

config.window_close_confirmation = "NeverPrompt"

function get_appearance()
  if wezterm.gui then
    return wezterm.gui.get_appearance()
  end
  return 'Dark'
end

function scheme_for_appearance(appearance)
  if appearance:find 'Dark' then
    return 'GruvboxDark'
  else
    return 'GruvboxLight'
  end
end

function get_titlebar_bg_color(appearance)
  if appearance:find 'Dark' then
    return '#32302f'
  else
    return '#f2e5bc'
  end
end

function get_active_tab_bg_color(appearance)
  if appearance:find 'Dark' then
    return '#282828'
  else
    return '#fbf1c7'
  end
end

function get_active_tab_fg_color(appearance)
  if appearance:find 'Dark' then
    return '#ebdbb2'
  else
    return '#3c3836'
  end
end

function get_inactive_tab_bg_color(appearance)
  if appearance:find 'Dark' then
    return '#504945'
  else
    return '#d5c4a1'
  end
end

function get_inactive_tab_fg_color(appearance)
  if appearance:find 'Dark' then
    return '#d5c4a1'
  else
    return '#504945'
  end
end

local appearance = get_appearance()
config.color_scheme = scheme_for_appearance(appearance)

config.window_frame = {
  active_titlebar_bg = get_titlebar_bg_color(appearance),
  font_size = 13.5,
}

config.colors = {
  tab_bar = {
    active_tab = {
      bg_color = get_active_tab_bg_color(appearance),
      fg_color = get_active_tab_fg_color(appearance),
    },
    inactive_tab = {
      bg_color = get_inactive_tab_bg_color(appearance),
      fg_color = get_inactive_tab_fg_color(appearance),
    },
    inactive_tab_hover = {
      bg_color = get_active_tab_bg_color(appearance),
      fg_color = get_active_tab_fg_color(appearance),
    },
  }
}

return config
