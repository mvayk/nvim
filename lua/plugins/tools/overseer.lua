local enable = require("layer").layers["tools"]["overseer"].enable

if not enable then
    return {}
end

return {
    "stevearc/overseer.nvim",
    ---@module 'overseer'
    ---@type overseer.SetupOpts
    opts = {},
    config = function()
        require("overseer").setup({})
    end,
}
