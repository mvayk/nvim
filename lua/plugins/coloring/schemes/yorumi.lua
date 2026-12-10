local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "yorumicolors/yorumi.nvim",
    lazy = false,
}
