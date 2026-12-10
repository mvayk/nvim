local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "chip0tle/nvim-occult-umbral",
    lazy = false,
}
