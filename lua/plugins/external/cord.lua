local enable = require("layer").layers["external"]["cord"].enable

if not enable then
    return {}
end

return {
    "vyfor/cord.nvim",
    build = ":Cord update",
    ---@type CordConfig
    opts = {
        editor = {
            client = "1566984524280102992",
            icon = "1566988663991304233",
            tooltip = "THE Superior Text Editor",
        },
        display = {
            flavor = "dark",
            swap_fields = true,
            swap_icons = true,
        },
    },
}
