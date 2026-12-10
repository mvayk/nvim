local enable = require("layer").layers["visual"]["nvim-cursorline"].enable

if not enable then
    return {}
end

return {
    "ya2s/nvim-cursorline",
    lazy = false,
    config = function()
        require("nvim-cursorline").setup({
            cursorline = {
                enable = false,
                timeout = 0,
                number = true,
            },

            cursorcolumn = {
                enable = false,
                timeout = 0,
                number = true,
            },

            cursorword = {
                enable = false,
                min_length = 3,
                hl = { underline = true, undercurl = false },
            },
        })
    end,
}
