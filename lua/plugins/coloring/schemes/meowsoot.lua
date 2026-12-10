local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "marekh19/meowsoot.nvim",
    lazy = false,
}
