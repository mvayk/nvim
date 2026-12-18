return {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    keys = {
        { "<leader>gn", "<cmd>DiffviewOpen<cr>", desc = "Git diff" },
        { "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "Close git diff" },
        { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "File history" },
    },
    opts = {},
}
