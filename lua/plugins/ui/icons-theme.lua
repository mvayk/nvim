local enable = require("layer").layers["ui"]["icons-theme"].enable

if not enable then
    return {}
end

local icon_package = require("theme").get().icon_theme_package

if not icon_package then
    return {}
end

return {
    icon_package.git,
    lazy = false,
    priority = 1000,
    config = function()
        icon_package:setup()
    end,
}
