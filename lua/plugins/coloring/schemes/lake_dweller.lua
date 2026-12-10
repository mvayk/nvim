local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "yonatan-perel/lake-dweller.nvim",
    lazy = false,
}
