require("telescope").setup({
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
        {
            "<C-b",
            function() require("telescope.builtin").buffers() end,
            desc = "Buffers",

        }
    }
})
