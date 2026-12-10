local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "srcery-colors/srcery-vim",
    lazy = false,
}
