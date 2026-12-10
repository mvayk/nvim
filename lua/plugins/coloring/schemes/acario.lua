local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "0x-ximon/acario.nvim",
    lazy = false,
}
