local enable = require("layer").layers["winbars"]["bufferline"].enable

if not enable then
    return {}
end

return {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = require("theme").get().icon_theme_package.git,
    config = function()
        require("bufferline").setup({
            options = {
                mode = "buffers",
                show_buffer_close_icons = false,
                show_close_icon = false,

                highlights = {
                    background = {
                        fg = "NONE",
                        bg = "NONE",
                    },
                },

                indicator = {
                    style = "icon",
                },

                separator_style = "slope",
                always_show_bufferline = true,
            },
        })
    end,
}
