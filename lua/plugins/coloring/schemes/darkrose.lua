local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "water-sucks/darkrose.nvim",
    lazy = false,
}
