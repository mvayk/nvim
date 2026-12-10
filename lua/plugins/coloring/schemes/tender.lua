local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "jacoborus/tender.vim",
    lazy = false,
}
