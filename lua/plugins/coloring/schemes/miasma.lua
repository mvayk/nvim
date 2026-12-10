local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "xero/miasma.nvim",
    lazy = false,
}
