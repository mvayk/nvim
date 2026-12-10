local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "EdenEast/nightfox.nvim",
    lazy = false,
}
