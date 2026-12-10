local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "scottmckendry/cyberdream.nvim",
    lazy = false,
}
