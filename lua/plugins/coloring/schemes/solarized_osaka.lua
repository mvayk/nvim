local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "craftzdog/solarized-osaka.nvim",
    lazy = false,
}
