local enable = require("layer").layers["git"]["gitsigns"].enable

if not enable then
    return {}
end

return {
    "lewis6991/gitsigns.nvim",
    lazy = true,
    config = function()
        require("gitsigns").setup({
            signs = {
                add = { text = "+" },
                change = { text = "^" },
                delete = { text = "*" },
                topdelete = { text = "‾" },
                changedelete = { text = "~" },
                untracked = { text = "┆" },
            },
            signs_staged = {
                add = { text = "+" },
                change = { text = "^" },
                delete = { text = "*" },
                topdelete = { text = "‾" },
                changedelete = { text = "~" },
                untracked = { text = "┆" },
            },
            signs_staged_enable = true,
            signcolumn = true, -- Toggle with `:Gitsigns toggle_signs`
            numhl = false, -- Toggle with `:Gitsigns toggle_numhl`
            linehl = false, -- Toggle with `:Gitsigns toggle_linehl`
            word_diff = false, -- Toggle with `:Gitsigns toggle_word_diff`
            watch_gitdir = {
                follow_files = true,
            },
            auto_attach = true,
            attach_to_untracked = false,
            current_line_blame = false, -- Toggle with `:Gitsigns toggle_current_line_blame`
            current_line_blame_opts = {
                virt_text = true,
                virt_text_pos = "eol", -- 'eol' | 'overlay' | 'right_align'
                delay = 1000,
                ignore_whitespace = false,
                virt_text_priority = 100,
                use_focus = true,
            },
            current_line_blame_formatter = "<author>, <author_time:%R> - <summary>",
            sign_priority = 6,
            update_debounce = 100,
            status_formatter = nil, -- Use default
            max_file_length = 40000, -- Disable if file is longer than this (in lines)
            preview_config = {
                -- Options passed to nvim_open_win
                style = "minimal",
                relative = "cursor",
                row = 0,
                col = 1,
            },
            on_attach = function(bufnr)
                local gs = package.loaded.gitsigns
                vim.keymap.set("n", "<leader>g.", gs.next_hunk, { desc = "Next Git Change" })
                vim.keymap.set("n", "<leader>g,", gs.prev_hunk, { desc = "Prev Git Change" })
                vim.keymap.set("n", "<leader>gp", gs.preview_hunk, { desc = "Preview Git Change" })
                vim.keymap.set("n", "<leader>gb", gs.blame_line, { desc = "Git Blame" })
            end,
        })
    end,
}
