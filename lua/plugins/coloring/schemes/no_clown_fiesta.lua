local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "aktersnurra/no-clown-fiesta.nvim",
    lazy = false,
}
