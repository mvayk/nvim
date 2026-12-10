local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "hyperb1iss/silkcircuit",
    lazy = false,
}
