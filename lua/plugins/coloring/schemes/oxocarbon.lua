local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "nyoom-engineering/oxocarbon.nvim",
    lazy = false,
}
