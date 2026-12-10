local enable = require("layer").layers["completion"]["pretty-hover"].enable

if not enable then
    return {}
end

return {
    "Fildo7525/pretty_hover",
    event = "LspAttach",
    opts = {},
}
