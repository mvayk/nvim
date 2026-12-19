local enable = require("layer").layers["tools"]["project"].enable

if not enable then
    return {}
end

return {
    "DrKJeff16/project.nvim",
    lazy = false,
    config = function()
        require("project").setup({
            manual_mode = true,
            -- your existing options here (e.g. detection_methods, silent_chdir, etc.)
            --detection_methods = { "lsp", "pattern" },
            patterns = { ".git", "package.json", "flake.nix", "shell.nix", "compile_commands.json" }, -- example
            -- add any other custom opts
            enable_autochdir = not vim.g.neovide,
            -- show_hidden = true,
        })
    end,
}
