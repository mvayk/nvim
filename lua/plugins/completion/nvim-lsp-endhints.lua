local enable = require("layer").layers["completion"]["nvim-lsp-endhints"].enable

if not enable then
    return {}
end

local theme = require("theme").get()

return {
    "chrisgrieser/nvim-lsp-endhints",
    event = "LspAttach",
    opts = {},
    config = function()
        if theme.icons == "ascii" then
            require("lsp-endhints").setup({
                icons = {
                    type = "@",
                    parameter = "@",
                    offspec = "@",
                    unknown = "@",
                },
            })
        else
            require("lsp-endhints").setup({})
        end
    end,
}
