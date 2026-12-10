local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "zenbones-theme/zenbones.nvim",
    lazy = false,
}
