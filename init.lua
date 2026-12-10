local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

local settings = require("settings")
local theme = require("theme")

require("core.config")
require("bindings")

require("lazy").setup({ import = "plugins" })

vim.api.nvim_create_autocmd("ColorSchemePre", {
    callback = function()
        vim.cmd("highlight clear")
        if vim.fn.exists("syntax_on") == 1 then
            vim.cmd("syntax reset")
        end
    end,
})

vim.api.nvim_create_autocmd("ColorScheme", {
    callback = function()
        vim.api.nvim_set_hl(0, "CursorLineSign", { link = "CursorLine" })
        vim.api.nvim_set_hl(0, "LspInlayHint", { link = "Comment" })

        require("underline").apply()

        if theme.get().transparent then
            vim.schedule(require("transparency"))
        end

        if not vim.g.theme_applying then
            if vim.g.colors_name then
                settings.set("colorscheme", vim.g.colors_name)
            end

            settings.set("background", vim.o.background)
        end
    end,
})

require("neovide").setup()

theme.apply()
