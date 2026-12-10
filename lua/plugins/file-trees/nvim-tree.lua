local enable = require("layer").layers["file-trees"]["nvim-tree"].enable

if not enable then
    return {}
end

local theme = require("theme").get()

local function get_icons()
    if theme.icons == "ascii" then
        return {
            file = false,
            folder = false,
            folder_arrow = true,
            git = false,
            modified = false,
            diagnostics = false,
            bookmarks = false,
        }
    end

    return {}
end

return {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    lazy = false,
    dependencies = {
        theme.icon_theme_package.git,
    },

    config = function()
        vim.keymap.set("n", "<leader>e", "<CMD>NvimTreeToggle<CR>", { desc = "Open NvimTree" })
        require("nvim-tree").setup({
            sort = {
                sorter = "case_sensitive",
            },
            view = {
                width = 30,
                side = "right",
            },
            renderer = {
                group_empty = true,
                icons = {
                    show = get_icons(),
                },
            },
            filters = {
                dotfiles = false,
            },
        })
    end,
}
