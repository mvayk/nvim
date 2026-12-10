local enable = require("layer").layers["statuslines"]["galaxy-line"].enable

if not enable then
    return {}
end

return {
    "NTBBloodbath/galaxyline.nvim",
    lazy = false,
    config = function()
        require("galaxyline.themes.eviline")
    end,

    requires = { "kyazdani42/nvim-web-devicons", opt = true },
}
