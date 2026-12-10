local enable = require("layer").layers["tools"]["undotree"].enable

if not enable then
    return {}
end

return {
    "mbbill/undotree",
    lazy = true,
    event = "VeryLazy",
    keys = {
        { "<leader>u", "<cmd>UndotreeToggle<CR>", desc = "Toggle Undotree" },
    },
}
