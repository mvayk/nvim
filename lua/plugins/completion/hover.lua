local enable = require("layer").layers["completion"]["hover"].enable

if not enable then
    return {}
end

local settings = require("settings")
return {
    "lewis6991/hover.nvim",
    lazy = true,
    event = "VeryLazy",
    config = function()
        vim.keymap.set("n", "K", require("hover").hover, { desc = "hover.nvim" })
        vim.keymap.set("n", "gK", require("hover").hover_select, { desc = "hover.nvim (select)" })
        vim.keymap.set("n", "<C-l>", function()
            require("hover").hover_switch("previous")
        end, { desc = "hover.nvim (previous source)" })
        vim.keymap.set("n", "<C-m>", function()
            require("hover").hover_switch("next")
        end, { desc = "hover.nvim (next source)" })

        -- Mouse support
        vim.keymap.set("n", "<MouseMove>", require("hover").hover_mouse, { desc = "hover.nvim (mouse)" })
        vim.o.mousemoveevent = true
        require("hover").setup({
            init = function()
                require("hover.providers.lsp")
            end,
            preview_opts = {
                border = settings.border,
            },

            preview_window = true,
            title = true,
            mouse_providers = {
                "LSP",
            },
            mouse_delay = 1000,
        })
    end,
}
