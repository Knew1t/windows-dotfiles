-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- optionally enable 24-bit colour
vim.opt.termguicolors = true

-- empty setup using defaults
require("nvim-tree").setup()

-- OR setup with a config

local config = {
    sort = {
        sorter = "case_sensitive",
    },
    view = {
        width = {
            min = 30,
            max = 60,
            padding = 2,
        },
        number = true,
        relativenumber = true,
    },
    renderer = {
        icons = {
            show = {
                file = true,
                folder = true,
                folder_arrow = true,
            },
        },
    },
    filters = {
        dotfiles = true,
        git_ignored = false
    },
}
require("nvim-tree").setup(config)
