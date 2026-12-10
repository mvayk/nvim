local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "ficd0/ashen.nvim",
    lazy = false,
}
