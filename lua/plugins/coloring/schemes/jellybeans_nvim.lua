local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "metalelf0/jellybeans-nvim",
    lazy = false,
}
