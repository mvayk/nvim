local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "datsfilipe/vesper.nvim",
    lazy = false,
}
