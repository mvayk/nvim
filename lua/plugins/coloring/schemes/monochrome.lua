local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "kdheepak/monochrome.nvim",
    lazy = false,
}
