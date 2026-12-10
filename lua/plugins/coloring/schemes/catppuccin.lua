local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
}
