-- Copyright (C) 2020-2026 Aditya Shakya <adi1090x@gmail.com>
--
-- Hyprland configuration : Input ---------------------------

hl.config({
    input = {
        kb_model                    = "",
        kb_layout                   = "",
        kb_variant                  = "",
        kb_options                  = "",
        kb_rules                    = "",
        kb_file                     = "",
        numlock_by_default          = false,
        resolve_binds_by_sym        = false,
        repeat_rate                 = 25,
        repeat_delay                = 600,
        sensitivity                 = 1.0,
        accel_profile               = "adaptive",
        force_no_accel              = false,
        rotation                    = 0,
        left_handed                 = false,
        scroll_points               = "",
        scroll_method               = "2fg",
        scroll_button               = 0,
        scroll_button_lock          = 0,
        scroll_factor               = 1.0,
        natural_scroll              = false,
        follow_mouse                = 1,
        follow_mouse_shrink         = 0,
        follow_mouse_threshold      = 0.0,
        focus_on_close              = 0,
        mouse_refocus               = true,
        float_switch_override_focus = 1,
        special_fallthrough         = false,
        off_window_axis_events      = 1,
        emulate_discrete_scroll     = 1,

        touchpad = {
            disable_while_typing    = true,
            natural_scroll          = false,
            scroll_factor           = 1.0,
            middle_button_emulation = false,
            tap_button_map          = "lrm",
            clickfinger_behavior    = false,
            tap_to_click            = true,
            drag_lock               = false,
            tap_and_drag            = true,
            flip_x                  = false,
            flip_y                  = false,
            drag_3fg                = 0,
        },

        touchdevice = {
            enabled   = true,
            transform = 0,
            output    = "",
        },

        virtualkeyboard = {
            share_states             = 2,
            release_pressed_on_close = false,
        },

        tablet = {
            transform                = 0,
            output                   = "",
            region_position          = { 0, 0 },
            absolute_region_position = false,
            region_size              = { 1, 1 },
            relative_input           = false,
            left_handed              = false,
            active_area_size         = { 0, 0 },
            active_area_position     = { 0, 0 },
        },

        tablettool = {
            eraser_button_mode     = 0,
            eraser_button_override = 0,
            pressure_range_min     = -1.0,
            pressure_range_max     = -1.0,
        },
    },
})
