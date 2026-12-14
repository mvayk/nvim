local M = {}

M.path = vim.fn.stdpath("config") .. "/lua/local.lua"
M.client = vim.g.neovide and "neovide" or "nvim"

local defaults = {
    theme = "default",
    colorscheme = "auto",
    background = "auto",
    icon_theme = "devicons",
    transparent_background = true,
    opacity = 0.9,
    neovide_animations = false,
    neovide_line_modes = true,
    lsp_enabled = true,
    show_blink_documentation = true,
    float_diagnostic = false,
    border = "none",
    cursor = "solid", --[[ mode, solid ]]
    understyle = "underline",
}

local function serialize(value)
    return vim.inspect(value, { newline = "\n", indent = "    " })
end

local function write_file(value)
    local file = io.open(M.path, "w")
    if not file then
        return
    end
    file:write("return " .. serialize(value) .. "\n")
    file:close()
end

if not (vim.uv or vim.loop).fs_stat(M.path) then
    write_file(defaults)
end

local ok, loaded = pcall(dofile, M.path)
if not ok or type(loaded) ~= "table" then
    loaded = {}
end

M.values = vim.tbl_deep_extend("force", defaults, loaded)

local reserved = {
    path = true,
    client = true,
    values = true,
    save = true,
    set = true,
}

for key, value in pairs(M.values) do
    if not reserved[key] then
        M[key] = value
    end
end

function M.save()
    write_file(M.values)
end

function M.set(key, value)
    M.values[key] = value
    M[key] = value
    M.save()
end

return M
