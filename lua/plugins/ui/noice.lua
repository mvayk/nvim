local enable = require("layer").layers["ui"]["noice"].enable

if not enable then
    return {}
end

return {
    "folke/noice.nvim",
    lazy = false,
    opts = {},
    dependencies = {
        "MunifTanjim/nui.nvim",
    },
    config = function()
        require("noice").setup({
            cmdline = {
                view = "cmdline",
            },
            messages = {
                enabled = true,
            },
            popupmenu = {
                enabled = true,
                backend = "nui",
                kind_icons = {},
            },
            notify = {
                enabled = true,
            },
        })
    end,
}
