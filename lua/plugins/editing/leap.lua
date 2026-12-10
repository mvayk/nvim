local enable = require("layer").layers["editing"]["leap"].enable

if not enable then
    return {}
end

return {
    "ggandor/leap.nvim",
    lazy = true,
    event = "VeryLazy",
    config = function()
        require("leap").set_default_mappings()
    end,
}
