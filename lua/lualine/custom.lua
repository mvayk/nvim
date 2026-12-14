local M = {}

local sepa = "|"

local function color(group, attribute)
    local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })
    if not ok or not hl then
        return nil
    end

    local value = hl[attribute]
    if type(value) == "number" then
        return string.format("#%06x", value)
    end

    return value
end

local function mode_suffix()
    local ok, highlight = pcall(require, "lualine.highlight")
    if not ok then
        return "_normal"
    end

    return highlight.get_mode_suffix()
end

local function bar_bg()
    return color("lualine_c" .. mode_suffix(), "bg")
        or color("lualine_c_normal", "bg")
        or color("StatusLine", "bg")
        or "NONE"
end

local function bar_fg()
    return color("lualine_c" .. mode_suffix(), "fg") or color("StatusLine", "fg") or color("Normal", "fg") or "NONE"
end

local function on_bar(fg, gui)
    return function()
        return {
            fg = type(fg) == "function" and fg() or fg or bar_fg(),
            bg = bar_bg(),
            gui = gui,
        }
    end
end

local function width_above(minimum)
    return function()
        return vim.fn.winwidth(0) >= minimum
    end
end

local palette_groups = {
    "Function",
    "Type",
    "String",
    "Special",
    "Constant",
    "Statement",
    "PreProc",
    "MoreMsg",
}

local function palette()
    local seen, colors = {}, {}

    for _, group in ipairs(palette_groups) do
        local fg = color(group, "fg")
        if fg and not seen[fg] then
            seen[fg] = true
            colors[#colors + 1] = fg
        end
    end

    return colors
end

local cosmic_sets = {
    { "\u{2726}", "\u{2727}", "\u{2736}", "\u{2737}", "\u{2738}", "\u{2739}" },
    { "\u{16df}", "\u{16a8}", "\u{16b1}", "\u{16b7}", "\u{16a0}", "\u{16c9}", "\u{16cf}" },
    { "\u{263e}", "\u{263d}", "\u{2720}", "\u{26e7}", "\u{2620}", "\u{2670}" },
    { "\u{2248}", "\u{223f}", "\u{224b}", "\u{2240}", "\u{2307}" },
}

local function cosmic_glyphs(count)
    local seed = os.time()
    local set = cosmic_sets[(seed % #cosmic_sets) + 1]
    local start = seed % #set
    local glyphs = {}

    for i = 1, math.min(count, #set) do
        glyphs[i] = set[((start + (i - 1)) % #set) + 1]
    end

    return glyphs
end

local function cosmic_color(offset)
    return function()
        local colors = palette()
        if #colors == 0 then
            return { fg = bar_fg(), bg = bar_bg() }
        end

        local seconds = (vim.uv or vim.loop).hrtime() / 1e9
        local tick = math.floor(seconds / 3)
        local index = (tick + offset) % #colors + 1

        return { fg = colors[index], bg = bar_bg() }
    end
end

local function build_theme()
    local auto
    local ok, loader = pcall(require, "lualine.utils.loader")
    if ok then
        local loaded
        ok, loaded = pcall(loader.load_theme, "auto")
        if ok then
            auto = loaded
        end
    end

    local normal = (auto and auto.normal) or {}
    local c = normal.c or {}
    local bg = c.bg or color("StatusLine", "bg") or color("Normal", "bg") or "NONE"
    local fg = c.fg or color("StatusLine", "fg") or color("Normal", "fg") or "NONE"
    local inactive_fg = color("StatusLineNC", "fg") or color("Comment", "fg") or fg

    local function flat(text)
        return { fg = text or fg, bg = bg }
    end

    local section = { a = flat(), b = flat(), c = flat() }

    return {
        normal = section,
        insert = section,
        visual = section,
        replace = section,
        command = section,
        terminal = section,
        inactive = { a = flat(inactive_fg), b = flat(inactive_fg), c = flat(inactive_fg) },
    }
end

local mode_icons = {
    NORMAL = " \u{e62b}",
    INSERT = " \u{f040}",
    VISUAL = " \u{f06e}",
    ["V-LINE"] = " \u{f06e}",
    ["V-BLOCK"] = " \u{f0c8}",
    SELECT = " \u{f245}",
    ["S-LINE"] = " \u{f245}",
    ["S-BLOCK"] = " \u{f0c8}",
    REPLACE = " \u{f01e}",
    ["V-REPLACE"] = " \u{f01e}",
    COMMAND = " \u{f120}",
    EX = " \u{f120}",
    MORE = " \u{f0ca}",
    CONFIRM = " \u{f00c}",
    SHELL = " \u{f120}",
    TERMINAL = " \u{f120}",
    ["O-PENDING"] = " \u{f245}",
}

local mode_groups = {
    _normal = "Function",
    _insert = "String",
    _visual = "Constant",
    _replace = "Number",
    _command = "Special",
    _terminal = "MoreMsg",
}

local function mode_fg()
    return color(mode_groups[mode_suffix()] or "Function", "fg") or bar_fg()
end

local function mode_fmt(mode)
    local icon = mode_icons[mode]
    return icon and (icon .. " " .. mode) or mode
end

local function branch_fmt(branch)
    if not branch or branch == "" then
        return ""
    end

    local parts = vim.split(branch, "/", { plain = true })
    if #parts == 1 then
        return branch
    end

    local head = {}
    for i = 1, #parts - 1 do
        head[i] = parts[i]:sub(1, 1)
    end

    local text = table.concat(head) .. "\u{203a}" .. parts[#parts]
    if #text > 20 then
        text = text:sub(1, 19) .. "\u{2026}"
    end

    return text
end

local lsp_short_names = {
    pyright = "py",
    basedpyright = "py",
    tsserver = "ts",
    ts_ls = "ts",
    rust_analyzer = "rs",
    lua_ls = "lua",
    clangd = "c++",
    bashls = "sh",
    jsonls = "json",
    html = "html",
    cssls = "css",
    tailwindcss = "tw",
    dockerls = "docker",
    sqlls = "sql",
    yamlls = "yml",
    gopls = "go",
    nil_ls = "nix",
    marksman = "md",
}

local function lsp_name()
    local get_clients = vim.lsp.get_clients or vim.lsp.get_active_clients
    if not get_clients then
        return ""
    end

    local clients = get_clients({ bufnr = 0 })
    if #clients == 0 then
        return ""
    end

    local filetype = vim.bo.filetype
    for _, client in ipairs(clients) do
        local filetypes = client.config and client.config.filetypes
        if not filetypes or vim.tbl_contains(filetypes, filetype) then
            return lsp_short_names[client.name] or client.name:sub(1, 2)
        end
    end

    return ""
end

local function recording()
    local register = vim.fn.reg_recording()
    return register ~= "" and ("REC " .. register) or ""
end

local function scroll_position()
    local current = vim.fn.line(".")
    local total = vim.fn.line("$")

    if total <= 1 then
        return "All"
    elseif current == 1 then
        return "Top"
    elseif current >= total then
        return "Bot"
    end

    return tostring(math.floor(((current - 1) / (total - 1)) * 100 + 0.5)) .. "%%"
end

function M.setup()
    local theme = require("theme")
    local icon_package = theme.get().icon_theme_package.name

    local function icon_info()
        local name = vim.api.nvim_buf_get_name(0)
        local filename = name ~= "" and vim.fn.fnamemodify(name, ":t") or ""

        if icon_package == "mini.icons" then
            local ok, mini = pcall(require, "mini.icons")
            if ok then
                local icon, group = mini.get("file", filename)
                return icon or "", color(group, "fg")
            end
        else
            local ok, devicons = pcall(require, "nvim-web-devicons")
            if ok then
                return devicons.get_icon_color(filename, nil, { default = true })
            end
        end

        return "", nil
    end

    local file_icon = {
        function()
            local icon = icon_info()
            return icon
        end,
        color = function()
            local _, fg = icon_info()
            return { fg = fg or bar_fg(), bg = bar_bg() }
        end,
        separator = "",
        padding = { left = 1, right = 0 },
    }

    local project = {
        function()
            return vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
        end,
        icon = "\u{f07b}",
        color = on_bar(function()
            return color("Directory", "fg") or color("Function", "fg") or bar_fg()
        end, "bold"),
        cond = width_above(80),
    }

    local filename = {
        "filename",
        path = 0,
        shorting_target = 80,
        symbols = {
            modified = "*",
            readonly = "%",
            unnamed = "[No Name]",
            newfile = "[New]",
        },
        color = on_bar(bar_fg, "bold"),
        padding = { left = 1, right = 1 },
    }

    local diagnostics = {
        "diagnostics",
        sources = { "nvim_diagnostic" },
        colored = true,
        update_in_insert = false,
    }

    local branch = {
        "branch",
        icon = "\u{e725}",
        fmt = branch_fmt,
        separator = "",
        color = on_bar(function()
            return color("Function", "fg") or bar_fg()
        end, "bold"),
        cond = width_above(80),
    }

    local diff = {
        "diff",
        colored = true,
        symbols = { added = "+", modified = "~", removed = "-" },
        separator = "",
        fmt = function(text)
            if not text or text == "" then
                return ""
            end

            return sepa .. " " .. text
        end,
        cond = width_above(90),
    }

    local lsp = {
        lsp_name,
        icon = "\u{f0ad}",
        color = on_bar(function()
            return color("Type", "fg") or bar_fg()
        end, "bold"),
        cond = function()
            return lsp_name() ~= ""
        end,
    }

    local filetype = {
        "filetype",
        fmt = string.lower,
        color = on_bar(function()
            return color("Special", "fg") or bar_fg()
        end),
    }

    local filetype_plain = {
        "filetype",
        fmt = string.lower,
    }

    local encoding = {
        "encoding",
        fmt = string.lower,
        color = on_bar(function()
            return color("Comment", "fg") or bar_fg()
        end),
        cond = width_above(90),
    }

    local fileformat = {
        "fileformat",
        icons_enabled = false,
        fmt = string.lower,
        color = on_bar(function()
            return color("Comment", "fg") or bar_fg()
        end),
        cond = width_above(80),
    }

    local mode = {
        "mode",
        fmt = mode_fmt,
        color = on_bar(mode_fg, "bold"),
        padding = { left = 0, right = 1 },
    }

    local edge_hl = "LualineCustomEdge"
    local function edge_block()
        vim.api.nvim_set_hl(0, edge_hl, { fg = mode_fg(), bg = "NONE" })
        return "%#" .. edge_hl .. "#\u{258a}"
    end

    local left_edge = {
        edge_block,
        padding = { left = 0, right = 0 },
        separator = "",
    }

    local right_edge = {
        edge_block,
        padding = { left = 0, right = 0 },
        separator = "",
    }

    local left = {
        left_edge,
        mode,
        project,
        file_icon,
        filename,
        diagnostics,
        branch,
        diff,
    }

    -- The cosmic glyphs sit between two `%=` expanders (the second one is
    -- lualine's own middle divider), which keeps them near the bar's centre.
    local glyphs = cosmic_glyphs(3)
    for i, glyph in ipairs(glyphs) do
        left[#left + 1] = {
            function()
                return (i == 1 and "%=" or "") .. glyph
            end,
            color = cosmic_color(i),
            separator = "",
            padding = { left = i == 1 and 1 or 0, right = 1 },
            cond = width_above(100),
        }
    end

    local right = {
        {
            recording,
            color = on_bar(function()
                return color("Error", "fg") or bar_fg()
            end, "bold"),
            cond = function()
                return vim.fn.reg_recording() ~= ""
            end,
        },
        {
            "searchcount",
            color = on_bar(function()
                return color("String", "fg") or bar_fg()
            end),
        },
        {
            "selectioncount",
            color = on_bar(function()
                return color("String", "fg") or bar_fg()
            end),
        },
        lsp,
        filetype,
        encoding,
        fileformat,
        {
            scroll_position,
            color = on_bar(function()
                return color("Comment", "fg") or bar_fg()
            end),
        },
        {
            "location",
            separator = "",
            color = on_bar(bar_fg, "bold"),
        },
        right_edge,
    }

    require("lualine").setup({
        options = {
            theme = build_theme,
            icons_enabled = true,
            globalstatus = true,
            always_divide_middle = true,
            component_separators = { left = sepa, right = sepa },
            section_separators = { left = "", right = "" },
            disabled_filetypes = {
                statusline = {},
                winbar = {},
            },
        },
        sections = {
            lualine_a = {},
            lualine_b = {},
            lualine_c = left,
            lualine_x = right,
            lualine_y = {},
            lualine_z = {},
        },
        inactive_sections = {
            lualine_a = {},
            lualine_b = {},
            lualine_c = {
                file_icon,
                { "filename", path = 0, file_status = false },
            },
            lualine_x = {
                filetype_plain,
                { "location" },
            },
            lualine_y = {},
            lualine_z = {},
        },
    })
end

return M
