local enable = require("layer").layers["tools"]["nvim-window-picker"].enable

if not enable then
    return {}
end

return {
    "s1n7ax/nvim-window-picker",
    name = "window-picker",
    lazy = true,
    event = "VeryLazy",
    version = "2.*",
    config = function()
        require("window-picker").setup()
    end,
}
