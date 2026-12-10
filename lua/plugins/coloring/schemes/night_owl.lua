local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "oxfist/night-owl.nvim",
    lazy = false,
}
