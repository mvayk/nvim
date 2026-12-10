local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "zootedb0t/citruszest.nvim",
    lazy = false,
}
