local map = vim.keymap.set
local settings = require("settings")

map("n", "<C-n>", ":bnext<CR>", { desc = "Next buffer" })
map("n", "<C-p>", ":bprev<CR>", { desc = "Previous buffer" })
map("n", "<leader><space>", ":nohlsearch<CR>", { desc = "Clear search highlight" })
map({ "n", "x", "o" }, "<C-x>", "/\\s<CR>", { desc = "Next space", silent = true })
map({ "n", "x", "o" }, "<C-a>", "?\\s<CR>", { desc = "Previous space", silent = true })
map("n", "<leader>bq", ":bd!<CR>", { desc = "Force delete buffer", silent = true })
map("i", "<C-y>", '<C-r>"', { desc = "Yank last delete" })
map({ "n", "v" }, "j", "gj", { desc = "Down" })
map({ "n", "v" }, "k", "gk", { desc = "Up" })
map("n", "<C-j>", "o<Esc>", { desc = "Insert line below" })
map("n", "<C-k>", "O<Esc>", { desc = "Insert line above" })

map("n", "<tab>n", "<cmd>tabnext<cr>", { desc = "Next tab" })
map("n", "<tab>p", "<cmd>tabprevious<cr>", { desc = "Previous tab" })
map("n", "<tab>c", "<cmd>tabnew<cr>", { desc = "New tab" })
map("n", "<tab>q", "<cmd>tabclose<cr>", { desc = "Close tab" })
map("n", "<tab>l", "<cmd>ProjectTabs<cr>", { desc = "List project tabs" })
map("n", "<tab>N", "<cmd>tabmove +1<cr>", { desc = "Move tab right" })
map("n", "<tab>P", "<cmd>tabmove -1<cr>", { desc = "Move tab left" })

map("t", "<Esc>", "<C-\\><C-N>", { desc = "Exit terminal mode" })
map("n", "<leader>tn", function()
    vim.cmd("botright split")
    vim.cmd("resize " .. math.floor(vim.o.lines / 3))
    vim.cmd("term")
end, { desc = "Open terminal in bottom third" })

if settings.client ~= "neovide" then
    map("n", "<leader>q", ":q!<CR>", { desc = "Force quit" })
end

map("n", "<leader>w", ":w<CR>", { desc = "Write file" })
map("n", "<CR>", "za", { desc = "Toggle fold" })

map({ "n", "x" }, "x", '"_x')
map({ "n", "x" }, "X", '"_X')
map({ "n", "x" }, "c", '"_c')
map({ "n", "x" }, "C", '"_C')
map("x", "p", "P")

local original = vim.o.scrolloff
local wheeling = false

local function start_wheeling()
    if not wheeling then
        original = vim.o.scrolloff
        wheeling = true
        vim.o.scrolloff = 0
    end
end

for _, key in ipairs({
    "<ScrollWheelUp>",
    "<ScrollWheelDown>",
    "<ScrollWheelLeft>",
    "<ScrollWheelRight>",
    "<LeftMouse>",
    "<RightMouse>",
}) do
    map({ "n", "v", "i" }, key, function()
        start_wheeling()
        return key
    end, { expr = true, silent = true })
end

local function is_mouse(typed)
    local key = vim.fn.keytrans(typed)
    return key:find("Mouse") or key:find("Drag") or key:find("Release") or key:find("ScrollWheel")
end

vim.on_key(function(_, typed)
    if wheeling and typed and typed ~= "" and not is_mouse(typed) then
        wheeling = false
        vim.schedule(function()
            if not wheeling then
                vim.o.scrolloff = original
            end
        end)
    end
end, vim.api.nvim_create_namespace("scrolloff_on_wheel"))

return {}
