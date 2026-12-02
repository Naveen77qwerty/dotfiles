-- Look and feel configuration

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        extend_border_grab_area = 10,
        resize_on_border = true,
        col = {
            active_border = {
                colors = { WHITE },
            },
            inactive_border = BLACK,
        },
        resize_on_border = true,
        allow_tearing = true,
        layout = "scrolling",
    },
    -- group = {
    --     col = {
    --         border_active = CACHYLBLUE,
    --         border_inactive = CACHYGRAY,
    --         border_locked_active = CACHYDBLUE,
    --         border_locked_inactive = CACHYGRAY,
    --     },
    --     groupbar = {
    --         col = {
    --             active = CACHYLGREEN,
    --             inactive = CACHYGRAY,
    --             locked_active = CACHYDBLUE,
    --             locked_inactive = CACHYGRAY,
    --         },
    --     },
    -- },
    decoration = {
        dim_special = 0.3,
        rounding = 8,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 0.80,
        blur = {
            enabled = true,
            size = 13,
            passes = 2,
            vibrancy = 0.1696,
            special = true,
        },
    },
    animations = {
        enabled = true,
    },
})