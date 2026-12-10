local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "vossenwout/guts.nvim",
    lazy = false,
}
