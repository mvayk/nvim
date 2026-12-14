local enable = require("layer").layers["statuslines"]["lualine"].enable

if not enable then
    return {}
end

local icon_package = require("theme").get().icon_theme_package

return {
    "nvim-lualine/lualine.nvim",
    lazy = false,
    dependencies = { icon_package.git },
    config = function()
        require("lualine.custom").setup()
    end,
}
