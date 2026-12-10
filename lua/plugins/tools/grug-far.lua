local enable = require("layer").layers["tools"]["grug-far"].enable

if not enable then
    return {}
end

return {
    "MagicDuck/grug-far.nvim",
    config = function()
        require("grug-far").setup({})
    end,
}
