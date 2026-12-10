local enable = require("layer").layers["tools"]["dap"].enable

if not enable then
    return {}
end

return {
    "rcarriga/nvim-dap-ui",
    dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
    config = function()
        require("dapui").setup()
    end,
}
