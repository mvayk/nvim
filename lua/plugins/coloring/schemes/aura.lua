local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "fzdwx/aura.nvim",
    lazy = false,
}
