local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "uhs-robert/oasis.nvim",
    lazy = false,
}
