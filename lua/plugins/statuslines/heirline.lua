local enable = require("layer").layers["statuslines"]["heirline"].enable

if not enable then
    return {}
end

return {
    "rebelot/heirline.nvim",
    -- You can optionally lazy-load heirline on UiEnter
    -- to make sure all required plugins and colorschemes are loaded before setup
    -- event = "UiEnter",
    config = function()
        require("heirline").setup({})
    end,
}
