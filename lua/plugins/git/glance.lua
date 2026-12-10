local enable = require("layer").layers["git"]["glance"].enable

if not enable then
    return {}
end

local map = vim.keymap.set

map("n", "<leader>lgd", "<CMD>Glance definitions<CR>", { desc = "Glance definitions" })
map("n", "<leader>lgr", "<CMD>Glance references<CR>", { desc = "Glance references" })
map("n", "<leader>lgt", "<CMD>Glance type_definitions<CR>", { desc = "Glance type definitions" })
map("n", "<leader>lgi", "<CMD>Glance implementations<CR>", { desc = "Glance implementations" })

return {
    "dnlhc/glance.nvim",
    cmd = "Glance",

    config = function()
        require("glance").setup({})
    end,
}
