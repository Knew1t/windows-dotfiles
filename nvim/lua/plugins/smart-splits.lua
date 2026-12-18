return {
    "smart-splits-nvim/smart-splits.nvim",
    branch = "v3",
    opts = {
        mux = {
            backend = "smart-splits-backend-wezterm",
        },
    },
    keys = {
        -- Navigation
        {
            "<C-h>",
            function()
                require("smart-splits").move_cursor_left()
            end,
            mode = "n",
            desc = "Move left",
        },
        {
            "<C-j>",
            function()
                require("smart-splits").move_cursor_down()
            end,
            mode = "n",
            desc = "Move down",
        },
        {
            "<C-k>",
            function()
                require("smart-splits").move_cursor_up()
            end,
            mode = "n",
            desc = "Move up",
        },
        {
            "<C-l>",
            function()
                require("smart-splits").move_cursor_right()
            end,
            mode = "n",
            desc = "Move right",
        },

        -- Resize
        {
            "<M-h>",
            function()
                require("smart-splits").resize_left()
            end,
            mode = "n",
        },
        {
            "<M-j>",
            function()
                require("smart-splits").resize_down()
            end,
            mode = "n",
        },
        {
            "<M-k>",
            function()
                require("smart-splits").resize_up()
            end,
            mode = "n",
        },
        {
            "<M-l>",
            function()
                require("smart-splits").resize_right()
            end,
            mode = "n",
        },
    },
    dependencies = {
        {
            "smart-splits-nvim/backend-wezterm",
            opts = {
                -- name/path of the wezterm binary; used only by :checkhealth's diagnostic version probe,
                -- never on any hot path (see "How it works")
                cli_path = 'wezterm',
            },
        },
    },
}
