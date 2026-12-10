local enable = require("layer").layers["completion"]["lspsaga"].enable

if not enable then
    return {}
end

return {
    "nvimdev/lspsaga.nvim",
    lazy = true,
    event = "VeryLazy",
    config = function()
        require("lspsaga").setup({})
    end,
}
