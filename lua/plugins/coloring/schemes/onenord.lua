local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "rmehri01/onenord.nvim",
    lazy = false,
}
