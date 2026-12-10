local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "ankushbhagats/pastel.nvim",
    lazy = false,
}
