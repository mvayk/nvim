local layer = require("layer")

local plugins = {}

for _, layer_name in ipairs(layer.order) do
    local entries = layer.layers[layer_name] or {}
    local names = vim.tbl_keys(entries)
    table.sort(names)

    for _, plugin_name in ipairs(names) do
        if entries[plugin_name].enable then
            local module = "plugins." .. layer_name .. "." .. plugin_name
            local ok, specs = pcall(require, module)

            if ok and specs then
                plugins[#plugins + 1] = specs
            elseif not ok then
                vim.notify(("Failed to load %s: %s"):format(module, specs), vim.log.levels.ERROR)
            end
        end
    end
end

return plugins
