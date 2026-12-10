local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "xiantang/darcula-dark.nvim",
    lazy = false,
}
