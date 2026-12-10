local enable = require("layer").layers["ui"]["dashboard"].enable

if not enable then
    return {}
end

return {
    "nvimdev/dashboard-nvim",
    lazy = false,
    dependencies = { require("theme").get().icon_theme_package.git },
    config = function()
        local dashboard = require("dashboard").setup({
            theme = "hyper",
        })
    end,
}
