local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "luisiacc/gruvbox-baby",
    lazy = false,
}
