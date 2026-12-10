local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "nikolvs/vim-sunbather",
    lazy = false,
}
