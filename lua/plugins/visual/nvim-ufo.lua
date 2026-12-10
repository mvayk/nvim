local enable = require("layer").layers["visual"]["nvim-ufo"].enable

if not enable then
    return {}
end

return {
    "kevinhwang91/nvim-ufo",
    dependencies = { "kevinhwang91/promise-async" },
    lazy = true,
    event = "VeryLazy",
    opts = {
        provider_selector = function(bufnr, filetype, buftype)
            return { "treesitter", "indent" } -- fallback to indent if treesitter fails
        end,
    },
}
