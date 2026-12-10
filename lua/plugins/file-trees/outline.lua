local enable = require("layer").layers["file-trees"]["outline"].enable

if not enable then
    return {}
end

return {
    "hedyhli/outline.nvim",
    lazy = true,
    event = "VeryLazy",
    config = function()
        require("outline").setup({
            vim.keymap.set("n", "go", "<cmd>Outline<CR>", { desc = "Toggle Outline" }),
        })
    end,
}
