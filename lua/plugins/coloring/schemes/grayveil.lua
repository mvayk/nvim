local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "ZhiWei-Ou/grayveil.nvim",
    lazy = false,
}
