local enable = require("layer").layers["completion"]["fidget"].enable

if not enable then
    return {}
end

return {
    "j-hui/fidget.nvim",
    opts = {
        -- options
    },
}
