local enable = require("layer").layers["tools"]["nvim-luapad"].enable

if not enable then
    return {}
end

return {
    "rafcamlet/nvim-luapad",
    lazy = true,
    event = "VeryLazy",
    config = function() end,
}
