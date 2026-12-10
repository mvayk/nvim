local enable = require("layer").layers["visual"]["no-neck-pain"].enable

if not enable then
    return {}
end

return {
    "shortcuts/no-neck-pain.nvim",
    lazy = false,
    config = function()
        require("no-neck-pain").setup({
            width = 120,
            mappings = { enabled = true },
            autocmds = { enableOnVimEnter = true },
        })
    end,
}
