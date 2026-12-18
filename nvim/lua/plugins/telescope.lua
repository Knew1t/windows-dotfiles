return {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    keys = {
        {
            "<C-f>",
            function() require("telescope.builtin").find_files() end,
            desc = "Find files",
        },
        {
            "<leader>r",
            function() require("telescope.builtin").live_grep() end,
            desc = "Live grep",
        },
    },
}
