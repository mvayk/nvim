local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "vague2k/vague.nvim",
    lazy = false,
}
