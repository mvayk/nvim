local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = false,
}
