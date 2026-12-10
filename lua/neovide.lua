local M = {}

function M.setup()
    if not vim.g.neovide then
        return
    end

    local theme = require("theme").get()

    vim.o.linespace = 0
    vim.g.neovide_refresh_rate = 240
    vim.g.neovide_remember_window_size = true
    vim.g.neovide_hide_mouse_when_typing = true
    vim.g.neovide_floating_shadow = theme.floating_shadow
    vim.g.neovide_floating_z_height = theme.floating_z_height
    vim.g.neovide_light_radius = theme.light_radius
    vim.g.neovide_light_angle_degrees = 45
    vim.g.neovide_cursor_vfx_mode = theme.name == "win95" and "none" or ""
    vim.g.neovide_pixel_geometry = theme.pixel_geometry
    vim.g.neovide_progress_bar_enabled = theme.progress_bar
    vim.g.neovide_cursor_smooth_blink = theme.smooth_blink

    vim.o.guifont = theme.font

    if theme.corner_radius ~= nil then
        vim.g.neovide_floating_corner_radius = theme.corner_radius
    end

    if theme.floating_blur ~= nil then
        vim.g.neovide_floating_blur_amount_x = theme.floating_blur
        vim.g.neovide_floating_blur_amount_y = theme.floating_blur
    end

    if theme.antialiasing ~= nil then
        vim.g.neovide_cursor_antialiasing = theme.antialiasing
    end

    if theme.scale_factor ~= nil then
        vim.g.neovide_scale_factor = theme.scale_factor
    end

    vim.g.neovide_opacity = theme.opacity

    if not theme.animations then
        vim.g.neovide_cursor_animation_length = 0
        vim.g.neovide_cursor_trail_size = 0
        vim.g.neovide_scroll_animation_length = 0
        vim.g.neovide_scroll_animation_far_lines = 0
        vim.g.neovide_position_animation_length = 0
        vim.g.neovide_cursor_animate_in_insert_mode = false
        vim.g.neovide_cursor_animate_command_line = false
    else
        vim.g.neovide_cursor_animation_length = 0.06
        vim.g.neovide_cursor_trail_size = 0.4
        vim.g.neovide_cursor_short_animation_length = 0.04
        vim.g.neovide_scroll_animation_length = 0.15
        vim.g.neovide_scroll_animation_far_lines = 1
        vim.g.neovide_position_animation_length = 0.1
        vim.g.neovide_cursor_animate_in_insert_mode = true
        vim.g.neovide_cursor_animate_command_line = true

        local fast = { length = 0.06, short = 0.04, trail = 0.4 }
        local slow = { length = 0.25, short = 0.12, trail = 0.8 }

        local function apply(profile)
            vim.g.neovide_cursor_animation_length = profile.length
            vim.g.neovide_cursor_short_animation_length = profile.short
            vim.g.neovide_cursor_trail_size = profile.trail
        end

        apply(fast)

        local group = vim.api.nvim_create_augroup("NeovideInsertCursor", { clear = true })

        vim.api.nvim_create_autocmd("InsertEnter", {
            group = group,
            callback = function()
                apply(slow)
            end,
        })

        vim.api.nvim_create_autocmd("InsertLeave", {
            group = group,
            callback = function()
                apply(fast)
            end,
        })
    end

    local function change_font_size(delta)
        local font = vim.o.guifont
        local size = tonumber(font:match(":h(%d+)"))
        if not size then
            return
        end
        vim.o.guifont = font:gsub(":h%d+", ":h" .. math.max(6, size + delta))
    end

    vim.keymap.set("n", "<C-=>", function()
        change_font_size(1)
    end)

    vim.keymap.set("n", "<C-->", function()
        change_font_size(-1)
    end)
end

return M
