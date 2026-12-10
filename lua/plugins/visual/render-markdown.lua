local enable = require("layer").layers["visual"]["render-markdown"].enable

if not enable then
    return {}
end

return {
    "MeanderingProgrammer/render-markdown.nvim",
    lazy = true,
    event = "VeryLazy",
    dependencies = { "nvim-treesitter/nvim-treesitter", require("theme").get().icon_theme_package.git },
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {},
    config = function()
        require("render-markdown").setup({
            completions = { lsp = { enabled = true } },
        })
    end,
}
