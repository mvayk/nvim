local M = {}

local ascii_glyphs = {
    error = "E",
    warn = "W",
    info = "I",
    hint = "H",
}

local fancy_glyphs = {
    error = "",
    warn = "",
    info = "",
    hint = "",
}

local win95_glyphs = {
    error = "X",
    warn = "!",
    info = "i",
    hint = "?",
}

local ascii_listchars = {
    tab = ">>",
    trail = ".",
    extends = ">",
    precedes = "<",
    nbsp = "x",
}

local win95_listchars = {
    tab = ">>",
    trail = "*",
    extends = ">",
    precedes = "<",
    nbsp = "x",
}

local fancy_listchars = {
    tab = "󰄾 ",
    trail = "•",
    extends = "❯",
    precedes = "❮",
    nbsp = "",
}

local cursor_shapes = {
    solid = {
        blink = "a:block-blinkon500-blinkoff500",
        steady = "a:block",
    },
    mode = {
        blink = "a:block-blinkon500-blinkoff500,i-ci-ve:ver25-blinkon500-blinkoff500",
        steady = "a:block,i-ci-ve:ver25",
    },
}

local function web_icons()
    return {
        name = "nvim-web-devicons",
        git = "nvim-tree/nvim-web-devicons",
        conf = {},
        setup = function(self)
            require("nvim-web-devicons").setup(self.conf)
        end,
    }
end

local function mini_icons(style)
    return {
        name = "mini.icons",
        git = "nvim-mini/mini.icons",
        conf = style and { style = style } or {},
        setup = function(self)
            require("mini.icons").setup(self.conf)
            require("mini.icons").mock_nvim_web_devicons()
        end,
    }
end

M.themes = {
    default = {
        name = "default",
        colorscheme = "rose-pine",
        background = "dark",
        transparent = true,
        understyle = "underline",
        icons = "unicode",
        cursorline = false,
        cursorcolumn = false,
        winbar = nil,
        statusline = "lualine",
        laststatus = 0,
        animations = false,
        font = "Annotation Mono:h16:#e-subpixelantialias",
        opacity = 0.9,
        listchars = nil,
        fillchars = { fold = " ", foldopen = "", foldclose = "", foldsep = " " },
        glyphs = fancy_glyphs,
        pixel_geometry = "RGBH",
        progress_bar = true,
        corner_radius = nil,
        floating_shadow = true,
        floating_z_height = 2,
        light_radius = 1,
        floating_blur = nil,
        antialiasing = nil,
        smooth_blink = true,
        scale_factor = nil,
    },
    win95 = {
        name = "win95",
        colorscheme = "win95",
        background = "dark",
        transparent = false,
        understyle = "undercurl",
        icons = "ascii",
        cursorline = true,
        cursorcolumn = false,
        winbar = " File  Edit  Search  View  Help",
        statusline = "lualine",
        laststatus = 2,
        animations = false,
        font = "Fixedsys Excelsior 3.01:h16:#e-alias:#h-full",
        opacity = 1.0,
        listchars = win95_listchars,
        fillchars = { fold = " ", foldopen = "+", foldclose = "-", foldsep = " " },
        glyphs = win95_glyphs,
        pixel_geometry = "RGBV",
        progress_bar = false,
        corner_radius = 0.0,
        floating_shadow = false,
        floating_z_height = 10,
        light_radius = 5,
        floating_blur = 0.0,
        antialiasing = false,
        smooth_blink = false,
        scale_factor = 1.0,
    },
}

function M.get()
    local settings = require("settings")
    local name = settings.theme or "default"
    local selected = M.themes[name] or M.themes.default
    local theme = vim.tbl_deep_extend("force", M.themes.default, selected)

    if name == "default" then
        theme.transparent = settings.transparent_background
        theme.understyle = settings.understyle
        theme.animations = settings.neovide_animations
        theme.cursorline = settings.neovide_line_modes and settings.client == "neovide"
        theme.opacity = settings.opacity

        if settings.colorscheme ~= "auto" then
            theme.colorscheme = settings.colorscheme
        end

        if settings.background ~= "auto" then
            theme.background = settings.background
        end
    end

    theme.name = name

    local cursor = cursor_shapes[settings.cursor] or cursor_shapes.solid
    theme.guicursor = settings.client == "neovide" and cursor.blink or cursor.steady

    if theme.icons == "ascii" or settings.icon_theme == "mini" then
        theme.icon_theme_package = mini_icons(theme.icons == "ascii" and "ascii" or nil)
    else
        theme.icon_theme_package = web_icons()
    end

    if settings.client ~= "neovide" and name == "default" then
        theme.listchars = ascii_listchars
        theme.glyphs = ascii_glyphs
    end

    theme.listchars = theme.listchars or fancy_listchars

    return theme
end

function M.apply()
    local theme = M.get()

    vim.g.theme_applying = true
    vim.o.background = theme.background
    local ok, err = pcall(vim.cmd.colorscheme, theme.colorscheme)
    vim.g.theme_applying = nil
    if not ok then
        vim.notify(err, vim.log.levels.ERROR)
    end
    vim.o.winbar = theme.winbar or ""
    vim.o.guicursor = theme.guicursor

    if theme.name == "win95" then
        local ok, statusline = pcall(require, "lualine.win95")
        if ok then
            statusline.setup()
        end
    elseif theme.statusline == "lualine" then
        local ok, statusline = pcall(require, "lualine")
        if ok then
            statusline.setup()
        end
    end
end

return M
