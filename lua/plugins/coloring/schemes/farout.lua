local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "thallada/farout.nvim",
    lazy = false,
}
