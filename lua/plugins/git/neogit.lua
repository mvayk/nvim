local layers = require("layer").layers
local git = layers.git

local dependencies = {
    "nvim-lua/plenary.nvim",
}

if git.diffview.enable then
    dependencies[#dependencies + 1] = "sindrets/diffview.nvim"
end

if layers.ui.snacks.enable then
    dependencies[#dependencies + 1] = "folke/snacks.nvim"
end

return {
    "NeogitOrg/neogit",
    event = "VeryLazy",
    cmd = "Neogit",
    keys = {
        { "<leader>gg", "<cmd>Neogit<cr>", desc = "Show Neogit UI" },
    },
    dependencies = dependencies,
    opts = {
        integrations = {
            diffview = git.diffview.enable,
            snacks = layers.ui.snacks.enable,
        },
    },
}
