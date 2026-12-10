local enable = require("layer").layers["coloring"]["colorizer"].enable

if not enable then
    return {}
end

return {
    "NvChad/nvim-colorizer.lua",
    lazy = true,
    config = function()
        require("colorizer").setup({})
    end,
}
