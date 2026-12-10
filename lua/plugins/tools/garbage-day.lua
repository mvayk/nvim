local enable = require("layer").layers["tools"]["garbage-day"].enable

if not enable then
    return {}
end

return {
    "zeioth/garbage-day.nvim",
    event = "VeryLazy",
    opts = {},
}
