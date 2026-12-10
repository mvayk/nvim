local theme = require("theme").get()

vim.o.updatetime = 0
vim.o.laststatus = theme.laststatus
vim.o.cmdheight = 0
vim.o.showcmd = true
vim.o.showmode = true
vim.o.ruler = false
vim.opt.fillchars:append({ eob = " " })
vim.opt.nu = true
vim.opt.fileformats = { "unix", "dos" }
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.scrolloff = 1923800
vim.opt.clipboard = "unnamedplus"
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.undofile = true
vim.opt.smarttab = true
vim.opt.breakindent = false
vim.opt.expandtab = true
vim.opt.swapfile = false
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.termguicolors = true
vim.o.exrc = true
vim.o.mouse = "a"
vim.o.mousemodel = "popup"
vim.o.mousescroll = "ver:3,hor:6"
vim.o.mousemoveevent = true

vim.g.do_filetype_lua = 1
vim.g.loaded_lua_ftplugin = 1
vim.g.loaded_lua_indent = 1
vim.g.mapleader = " "

vim.o.list = true
vim.opt.listchars = theme.listchars

vim.opt.fillchars:append(theme.fillchars)

vim.opt.foldcolumn = "1"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true
vim.opt.signcolumn = "yes"

vim.o.cursorline = theme.cursorline
vim.o.cursorcolumn = theme.cursorcolumn
vim.opt.guicursor = theme.guicursor

vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
        vim.opt_local.formatoptions:remove({ "c", "r", "o" })
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "markdown, org",
    callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
        vim.opt_local.list = false
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "nix",
    callback = function()
        vim.bo.tabstop = 2
        vim.bo.shiftwidth = 2
        vim.bo.expandtab = true
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
        "html",
        "css",
        "scss",
        "json",
        "jsonc",
        "yaml",
        "markdown",
    },
    callback = function()
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.expandtab = true
    end,
})
