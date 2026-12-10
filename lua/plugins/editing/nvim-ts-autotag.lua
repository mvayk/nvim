local enable = require("layer").layers["editing"]["nvim-ts-autotag"].enable

if not enable then
    return {}
end

return {
    "windwp/nvim-ts-autotag",
    lazy = true,
    event = "VeryLazy",
}
