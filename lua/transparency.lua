local function anti_background()
    local settings = require("settings")
    local theme = require("theme").get()

    if not theme.transparent then
        return
    end

    local groups = {
        "Normal",
        "NormalNC",
        "NormalFloat",
        "SignColumn",
        "LineNr",
        "CursorLineNr",
        "FoldColumn",
        "EndOfBuffer",
        "DiagnosticSignError",
        "DiagnosticSignWarn",
        "DiagnosticSignInfo",
        "DiagnosticSignHint",
        "LspCodeActionSign",

        "FloatBorder",
        -- "Pmenu",
        -- "PmenuSel",
        -- "PmenuSbar",
        -- "PmenuThumb",
        "WinSeparator",
        "StatusLine",
        "StatusLineNC",

        --[[ "lualine_a_normal",
            "lualine_b_normal",
            "lualine_c_normal",
            "lualine_x_normal",
            "lualine_y_normal",
            "lualine_z_normal",
            "lualine_a_insert",
            "lualine_b_insert",
            "lualine_c_insert",
            "lualine_x_insert",
            "lualine_y_insert",
            "lualine_z_insert", ]]

        "SnacksPicker",
        "SnacksPickerBorder",
        "SnacksPickerTitle",
        "SnacksPickerInput",
        "SnacksPickerList",
        "SnacksPickerPreview",
        "SnacksPickerPrompt",
        "SnacksPickerDir",
        "SnacksPickerMatch",
        "SnacksPickerIcon",
        --"SnacksPickerCursorLine",
        --"SnacksPickerListCursorLine",
        "SnacksDashboard",
        "SnacksDashboardIcon",
        "SnacksDashboardDesc",
        "SnacksDashboardKey",
        "SnacksDashboardTitle",

        "SnacksNotifierInfo",
        "SnacksNotifierWarn",
        "SnacksNotifierError",
        "SnacksNotifierDebug",
        "SnacksNotifierTrace",
        "SnacksNotifierBorder",

        "DropBarHover",
        "DropBarCurrentContext",
        "DropBarMenuCurrentContext",
        "DropBarMenuFloatBorder",
        "DropBarMenuHoverEntry",
        "DropBarMenuHoverIcon",
        "DropBarMenuHoverSymbol",
        "DropBarMenuSbar",

        "CursorLine",
        "ColorColumn",
        "Folded",
        "VertSplit",
        "TabLine",
        "TabLineFill",
        "TabLineSel",
        "MsgArea",
        "WinBar",
        "WinBarNC",
        "NormalSB",
        "TelescopeNormal",
        "TelescopeBorder",
        "NeoTreeStatusLine",
        "NeoTreeStatusLineNC",
        "SnacksNormal",
        "SnacksNormalNC",
        "SnacksWinBar",
        "LualineNormal",

        "NeoTreeNormal",
        "NeoTreeNormalNC",
        "NeoTreeEndOfBuffer",
        "NeoTreeFloatBorder",
        "NeoTreeTitleBar",
        "NeoTreeWinSeparator",
        "NeoTreeFileName",
        "NeoTreeDirectoryName",
        "NeoTreeRootName",
        "NeoTreeGitUntracked",
        "NeoTreeGitModified",

        "NeoTreeTabInactive",
        "NeoTreeTabActive",
        "NeoTreeTabInactive",
        "NeoTreeTabSeparatorInactive",
        "NeoTreeTabSeparatorActive",
    }

    local keep_in_neovide = { Normal = true, NormalNC = true }

    for _, group in ipairs(groups) do
        if not (settings.client == "neovide" and keep_in_neovide[group]) then
            vim.cmd(("hi %s guibg=NONE ctermbg=NONE"):format(group))
        end
    end

    vim.api.nvim_set_hl(0, "IblScope", { link = "LineNr" })

    if require("layer").layers["file-trees"]["neo-tree"].enable then
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "neo-tree",
            callback = function()
                vim.schedule(anti_background)
            end,
        })
    end
end

return anti_background
