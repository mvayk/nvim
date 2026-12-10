local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "bluz71/vim-moonfly-colors",
    lazy = false,
}
