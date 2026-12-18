local signs = {
    add = { text = "+" },
    change = { text = "^" },
    delete = { text = "*" },
    topdelete = { text = "‾" },
    changedelete = { text = "~" },
    untracked = { text = "┆" },
}

return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    keys = {
        {
            "<leader>g.",
            function()
                require("gitsigns").next_hunk()
            end,
            desc = "Next git change",
        },
        {
            "<leader>g,",
            function()
                require("gitsigns").prev_hunk()
            end,
            desc = "Previous git change",
        },
        {
            "<leader>gp",
            function()
                require("gitsigns").preview_hunk()
            end,
            desc = "Preview git change",
        },
        {
            "<leader>gb",
            function()
                require("gitsigns").blame_line()
            end,
            desc = "Git blame",
        },
    },
    opts = {
        signs = signs,
        signs_staged = signs,
        signs_staged_enable = true,
        signcolumn = true,
        numhl = false,
        linehl = false,
        word_diff = false,
        watch_gitdir = {
            follow_files = true,
        },
        auto_attach = true,
        attach_to_untracked = false,
        current_line_blame = false,
        current_line_blame_opts = {
            virt_text = true,
            virt_text_pos = "eol",
            delay = 1000,
            ignore_whitespace = false,
            virt_text_priority = 100,
            use_focus = true,
        },
        current_line_blame_formatter = "<author>, <author_time:%R> - <summary>",
        sign_priority = 6,
        update_debounce = 100,
        max_file_length = 40000,
        preview_config = {
            style = "minimal",
            relative = "cursor",
            row = 0,
            col = 1,
        },
    },
}
