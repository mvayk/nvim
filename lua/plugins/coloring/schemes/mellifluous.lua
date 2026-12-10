local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "ramojus/mellifluous.nvim",
    lazy = false,
}
