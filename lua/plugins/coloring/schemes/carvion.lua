local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "zitrocode/carvion.nvim",
    lazy = false,
}
