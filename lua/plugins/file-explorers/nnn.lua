local enable = require("layer").layers["file-explorers"]["nnn"].enable

if not enable then
    return {}
end

return {
    "luukvbaal/nnn.nvim",
    lazy = true,
    event = "VeryLazy",
    config = function()
        require("nnn").setup({})
        vim.keymap.set("n", "<leader>n", ":NnnPicker<CR>", { noremap = true, silent = true })
    end,
}
