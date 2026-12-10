local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "marko-cerovac/material.nvim",
    lazy = false,
}
