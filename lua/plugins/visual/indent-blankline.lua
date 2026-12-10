local enable = require("layer").layers["visual"]["indent-blankline"].enable

if not enable then
    return {}
end

return {
    "lukas-reineke/indent-blankline.nvim",
    lazy = true,
    event = "VeryLazy",
    main = "ibl",
    opts = {
        scope = {
            enabled = true,
            show_start = false,
            show_end = false,
        },
        whitespace = {
            highlight = "Whitespace",
            remove_blankline_trail = false,
        },
        exclude = { filetypes = { "dashboard" } },
    },
}
