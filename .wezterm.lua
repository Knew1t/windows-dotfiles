local wezterm = require 'wezterm'
local config = wezterm.config_builder()
local smart_splits = wezterm.plugin.require('https://github.com/smart-splits-nvim/backend-wezterm')

local act = wezterm.action


config.default_prog = {
    'cmd.exe',
    '/k',
    'D:/Programming/misc/shell.bat'
}

smart_splits.apply_to_config(config, {
    -- the default config is shown here; omit the table entirely to use it as-is

    -- directional keys, in order of: left, down, up, right
    direction_keys = { 'h', 'j', 'k', 'l' },
    -- move/resize can also be configured separately, e.g.:
    --   direction_keys = {
    --     move = { 'h', 'j', 'k', 'l' },
    --     resize = { 'LeftArrow', 'DownArrow', 'UpArrow', 'RightArrow' },
    --   },

    modifiers = {
        move = 'CTRL',   -- e.g. CTRL+h to move left
        resize = 'META', -- e.g. META+h to resize left
    },

    -- what happens when there's no WezTerm pane in that direction: both a *direct* keypress in a
    -- pane not running Neovim, and a request from Neovim reporting it hit its own edge, resolve
    -- through this same option — smart-splits.nvim's own `move.at_edge` config has no effect here:
    --   'stop'  -- pass the keystroke through to the program in the pane (default)
    --   'wrap'  -- activate the farthest pane in the opposite direction
    --   'split' -- split the current pane in that direction
    --   function(ctx) ... end -- decide yourself; see below
    at_edge = 'stop',

    -- block navigation (both a direct keypress and a request from Neovim) while the current pane
    -- is zoomed in
    block_nav_on_zoom = false,

    log_level = 'info', -- 'error' | 'warn' | 'info'
})

config.leader = {
    key = 'b',
    mods = 'CTRL',
    timeout_milliseconds = 1000,
}

config.keys = config.keys or {}

-- Ctrl+b, w: vertical split (left/right)
table.insert(config.keys, {
    key = 'w',
    mods = 'LEADER',
    action = act.SplitPane {
        direction = 'Right',
        size = { Percent = 50 },
    },
})

-- Ctrl+b, s: horizontal split (top/bottom)
table.insert(config.keys, {
    key = 's',
    mods = 'LEADER',
    action = act.SplitPane {
        direction = 'Down',
        size = { Percent = 50 },
    },
})

table.insert(config.keys, {
    key = 'x',
    mods = 'LEADER',
    action = act.CloseCurrentPane {
        confirm = true,
    },
})

-- Ctrl+b, c: Create a new tab
table.insert(config.keys, {
    key = 'c',
    mods = 'LEADER',
    action = act.SpawnTab 'CurrentPaneDomain',
})

-- Ctrl+b, n: Next tab
table.insert(config.keys, {
    key = 'n',
    mods = 'LEADER',
    action = act.ActivateTabRelative(1),
})

-- Ctrl+b, p: Previous tab
table.insert(config.keys, {
    key = 'p',
    mods = 'LEADER',
    action = act.ActivateTabRelative(-1),
})

-- resize panes local wezterm = require 'wezterm'

table.insert(config.keys, {
    key = 'LeftArrow',
    mods = 'CTRL|SHIFT',
    action = act.AdjustPaneSize { 'Left', 5 },
})

table.insert(config.keys, {
    key = 'RightArrow',
    mods = 'CTRL|SHIFT',
    action = act.AdjustPaneSize { 'Right', 5 },
})

table.insert(config.keys, {
    key = 'UpArrow',
    mods = 'CTRL|SHIFT',
    action = act.AdjustPaneSize { 'Up', 5 },
})

table.insert(config.keys, {
    key = 'DownArrow',
    mods = 'CTRL|SHIFT',
    action = act.AdjustPaneSize { 'Down', 5 },
})

return config
