local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "dgox16/oldworld.nvim",
    lazy = false,
}
