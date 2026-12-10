local enable = require("layer").layers["editing"]["nvim-autopairs"].enable

if not enable then
    return {}
end

return {
    "windwp/nvim-autopairs",
    check_ts = true,
    lazy = true,
    event = "VeryLazy",

    config = function()
        require("nvim-autopairs").setup({
            enable_moveright = true,
            enable_afterquote = true,
        })
        local rule = require("nvim-autopairs.rule")
        local npairs = require("nvim-autopairs")

        npairs.add_rule(rule("/*", "*/"))
    end,
}
