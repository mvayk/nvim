local enable = require("layer").layers["coloring"]["colorschemes"].enable

if not enable then
    return {}
end

return {
    "askfiy/visual_studio_code",
    lazy = false,
}
