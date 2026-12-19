local enable = require("layer").layers["completion"]["lsp"].enable

if not enable then
    return {}
end

local settings = require("settings")
local theme = require("theme").get()
local map = vim.keymap.set
local is_nixos = vim.fn.executable("nix-store") == 1

local function diagnostics()
    local glyphs = theme.glyphs
    return {
        [vim.diagnostic.severity.ERROR] = glyphs.error,
        [vim.diagnostic.severity.WARN] = glyphs.warn,
        [vim.diagnostic.severity.INFO] = glyphs.info,
        [vim.diagnostic.severity.HINT] = glyphs.hint,
    }
end

local servers = {
    "lua_ls",
    "clangd",
    "rust_analyzer",
    "pyright",
    --"nil_ls",
    "nixd",
    "marksman",
    "bashls",
}

local mason_tools = {
    "ast_grep",
    "prettier",
    "ruff",
    "goimports",
    "shfmt",
    "taplo",
    "stylua",
    "shellcheck",
    "hadolint",
    "markdownlint-cli2",
}

map("n", "<leader>lr", vim.lsp.buf.rename, { desc = "Rename symbol" })
map("n", "<leader>ld", function()
    pcall(function()
        Snacks.picker.lsp_definitions()
    end)
end, { desc = "Goto definition" })
map("n", "<leader>la", vim.lsp.buf.code_action, { desc = "Code action" })
map({ "n", "v" }, "<leader>lf", vim.lsp.buf.format, { desc = "Format document/range" })
map("n", "<leader>lh", vim.lsp.buf.hover, { desc = "Hover documentation" })
map("n", "<leader>li", vim.lsp.buf.implementation, { desc = "Goto implementation" })
map("n", "<leader>lw", function()
    pcall(function()
        Snacks.picker.lsp_workspace_symbols()
    end)
end, { desc = "Workspace symbols" })
map("n", "<leader>ll", function()
    pcall(function()
        Snacks.picker.diagnostics()
    end)
end, { desc = "Diagnostics" })
map("n", "<leader>lk", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })
map("n", "<leader>lj", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "<leader>l;", vim.diagnostic.open_float, { desc = "Show diagnostics float" })

if settings.float_diagnostic then
    local float_win = nil

    local function close_float()
        if float_win and vim.api.nvim_win_is_valid(float_win) then
            vim.api.nvim_win_close(float_win, true)
            float_win = nil
        end
    end

    local function update_float()
        close_float()

        local line = vim.api.nvim_win_get_cursor(0)[1] - 1
        local current = vim.diagnostic.get(0, { lnum = line })

        if #current == 0 then
            return
        end

        local _, win = vim.diagnostic.open_float(nil, {
            border = settings.border,
            source = "always",
            prefix = " ",
            scope = "line",
            relative = "win",
            anchor = "NE",
            row = 0,
            col = vim.api.nvim_win_get_width(0) - 2,
            max_width = 85,
        })

        float_win = win
    end

    vim.api.nvim_create_autocmd("CursorMoved", {
        callback = update_float,
    })

    vim.api.nvim_create_autocmd("DiagnosticChanged", {
        callback = update_float,
    })
end

local plugins = {
    { "lopi-py/luau-lsp.nvim" },
    { "mfussenegger/nvim-lint" },
    {
        "saghen/blink.compat",
        version = "2.*",
        lazy = true,
        opts = {},
    },
}

if not is_nixos then
    table.insert(plugins, { "williamboman/mason.nvim" })
    table.insert(plugins, { "williamboman/mason-lspconfig.nvim" })

    vim.api.nvim_create_autocmd("User", {
        pattern = "MasonUpdateAllComplete",
        once = true,
        callback = function()
            vim.cmd("MasonInstall " .. table.concat(mason_tools, " "))
        end,
    })
end

table.insert(plugins, {
    "neovim/nvim-lspconfig",
    dependencies = not is_nixos and {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
        "saghen/blink.cmp",
    } or {
        "saghen/blink.cmp",
    },
    config = function()
        if not is_nixos then
            require("mason").setup()
            require("mason-lspconfig").setup({
                ensure_installed = servers,
                automatic_installation = true,
                automatic_enable = {
                    exclude = { "luau_lsp" },
                },
            })
        end

        require("luau-lsp").setup({
            platform = {
                type = "roblox",
            },
            types = {
                roblox_security_level = "PluginSecurity",
            },
        })

        vim.diagnostic.config({
            undercurl = theme.understyle == "undercurl",
            underline = theme.understyle ~= "none",
            update_in_insert = true,
            severity_sort = true,
            virtual_text = {
                true,
                spacing = 25,
                prefix = "!",
            },
            signs = {
                text = diagnostics(),
            },
            float = {
                border = settings.border,
                source = "always",
                header = "",
                prefix = "",
                focusable = false,
            },
        })

        local capabilities = require("blink.cmp").get_lsp_capabilities()
        local servers_to_enable

        if is_nixos then
            servers_to_enable = servers
        else
            servers_to_enable = require("mason-lspconfig").get_installed_servers()
        end

        for _, server_name in ipairs(servers_to_enable) do
            if server_name ~= "luau_lsp" then
                if server_name == "lua_ls" then
                    vim.lsp.config["lua_ls"] = {
                        capabilities = capabilities,
                        settings = {
                            Lua = {
                                diagnostics = {
                                    globals = { "vim" },
                                },
                                workspace = {
                                    library = { vim.env.VIMRUNTIME },
                                    checkThirdParty = false,
                                },
                            },
                        },
                    }
                else
                    vim.lsp.config[server_name] = {
                        capabilities = capabilities,
                    }
                end

                vim.lsp.enable(server_name)
            end
        end

        if settings.client == "neovide" then
            vim.lsp.inlay_hint.enable(true)
        end
    end,
})

return plugins
