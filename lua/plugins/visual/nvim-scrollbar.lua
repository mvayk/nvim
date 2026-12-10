local enable = require("layer").layers["visual"]["nvim-scrollbar"].enable

if not enable then
    return {}
end

return {
    "petertriho/nvim-scrollbar",
    lazy = false,
    config = function()
        require("scrollbar").setup({})
    end,
}
