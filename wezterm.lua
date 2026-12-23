-- WezTerm · Tab bar refresh (native fancy tab bar, clean palette)
-- Keeps the original config's fonts, background, cursor, keybindings, domains,
-- launch menu, right status and general settings untouched.
-- Only the tab bar layout/colors are overridden.

local wezterm = require("wezterm")
local Config = require("config")

-- Keep original non-tab events. Do not load the old powerline tab-title event;
-- let WezTerm's native fancy tab bar render the tabs.
require("events.right-status").setup()
require("events.new-tab-button").setup()

local base_appearance = require("config.appearance")

local function shallow_copy(t)
  local out = {}
  for k, v in pairs(t or {}) do
    out[k] = v
  end
  return out
end

local appearance = shallow_copy(base_appearance)
appearance.colors = shallow_copy(base_appearance.colors)

-- Tab-only overrides ---------------------------------------------------------

appearance.enable_tab_bar = true
appearance.hide_tab_bar_if_only_one_tab = false
appearance.use_fancy_tab_bar = true
appearance.tab_max_width = 22
appearance.show_tab_index_in_tab_bar = true
appearance.switch_to_last_active_tab_when_closing_tab = true
appearance.show_new_tab_button_in_tab_bar = true

appearance.colors.tab_bar = {
  background = "#16161e",
  active_tab = {
    bg_color = "#7aa2f7",
    fg_color = "#16161e",
    intensity = "Bold",
  },
  inactive_tab = {
    bg_color = "#1f2335",
    fg_color = "#9aa5ce",
  },
  inactive_tab_hover = {
    bg_color = "#292e42",
    fg_color = "#c0caf5",
  },
  new_tab = {
    bg_color = "#16161e",
    fg_color = "#9aa5ce",
  },
  new_tab_hover = {
    bg_color = "#1f2335",
    fg_color = "#c0caf5",
  },
}

return Config:init()
  :append(require("config.general"))
  :append(require("config.bindings"))
  :append(require("config.domains"))
  :append(require("config.fonts"))
  :append(require("config.launch"))
  :append(appearance).options
