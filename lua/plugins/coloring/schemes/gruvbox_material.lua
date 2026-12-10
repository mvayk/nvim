local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "sainnhe/gruvbox-material",
    lazy = false,
}
