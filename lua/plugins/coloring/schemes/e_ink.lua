local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "e-ink-colorscheme/e-ink.nvim",
    lazy = false,
}
