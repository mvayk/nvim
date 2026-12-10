local enable = require("layer").layers["coloring"]["neopywal"].enable

if not enable then
    return {}
end

return {
    "RedsXDD/neopywal.nvim",
    name = "neopywal",
    lazy = false,
    priority = 1000,
    opts = {},
    config = function()
        require("neopywal").setup({
            use_pallete = "wallust",
        })
        vim.cmd.colorscheme("neopywal")
    end,
}
