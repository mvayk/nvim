local enable = require("layer").layers["tools"]["todo-comments"].enable

if not enable then
    return {}
end

return {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    event = "VeryLazy",
    opts = {},
    keys = {
        {
            "<leader>ft",
            function()
                Snacks.picker.todo_comments()
            end,
            desc = "Find todos",
        },
    },
}
