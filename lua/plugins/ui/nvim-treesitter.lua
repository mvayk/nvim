local enable = require("layer").layers["ui"]["nvim-treesitter"].enable

if not enable then
    return {}
end

return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",

    config = function()
        require("nvim-treesitter").setup({})
        require("nvim-treesitter").install({ "rust", "lua" })
    end,
}
