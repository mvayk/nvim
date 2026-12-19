local enable = require("layer").layers["ui"]["snacks"].enable

if not enable then
    return {}
end

local settings = require("settings")

return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        dashboard = {
            enabled = false,
            sections = {
                { padding = 1 },
                { section = "header" },
                { icon = " ", title = "Keymaps", section = "keys", indent = 2, padding = 1 },
                { icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
                { icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
                { section = "startup" },
            },
        },
        explorer = {
            enabled = false,
            replace_netrw = true,
            trash = true,
        },
        picker = {
            enabled = true,
            layout = {
                preset = "vertical",
                border = settings.border,
                layout = {
                    border = false,
                    backdrop = true,
                },
            },
            sources = {
                grep = { regex = false },
                explorer = {
                    tree = true,
                    follow_file = false,
                    git_status = true,
                    hidden = true,
                    layout = {
                        layout = {
                            width = 0.2,
                            height = 1,
                            position = "right",
                        },
                    },
                },
                files = { hidden = true }, -- for regular file picker
            },
        },
    },
    keys = {
        {
            "<leader>ff",
            function()
                if not vim.g.neovide then
                    local ok, api = pcall(require, "project.api")
                    local root = ok and api.get_project_root and api.get_project_root() or nil
                    Snacks.picker.files({ cwd = root or vim.uv.cwd() })
                else
                    Snacks.picker.files()
                end
            end,
            desc = "Find files at project root",
        },
        {
            "<leader>fr",
            function()
                local dir = require("oil").get_current_dir()
                if not dir then
                    -- not in an oil buffer: use the current file's directory
                    local name = vim.api.nvim_buf_get_name(0)
                    dir = name ~= "" and vim.fs.dirname(name) or vim.uv.cwd()
                end
                Snacks.picker.files({ cwd = dir })
            end,
            desc = "Find files relative to oil dir / current file",
        },
        {
            "<leader>fb",
            function()
                Snacks.picker.buffers()
            end,
            desc = "Find buffers",
        },
        {
            "<leader>fg",
            function()
                Snacks.picker.git_files()
            end,
            desc = "Find git files",
        },
        {
            "<leader>fi",
            function()
                Snacks.picker.git_log()
            end,
            desc = "Git log",
        },
        {
            "<leader>/",
            function()
                Snacks.picker.grep()
            end,
            desc = "Grep",
        },
    },
}
