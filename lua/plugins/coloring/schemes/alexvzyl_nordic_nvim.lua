local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "AlexvZyl/nordic.nvim",
    lazy = false,
}
