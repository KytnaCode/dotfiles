local palette = require('palette')

hl.config({
  general = {
    float_gaps = 10,
    modal_parent_blocking = false,
    no_focus_fallback = true,

    col = {
      active_border = palette.carnation_pink,
      inactive_border = palette.cotton_candy,
    },

    snap = {
      enabled = true,
      respect_gaps = true,
    },
  },

  decoration = {
    dim_modal = true,
    rounding = 12,

    blur = {
      enabled = true,
    },

    shadow = {
      enabled = true,
      color = palette.muted_eggplant,
    },

    glow = {
      enabled = true,
      color = palette.carnation_pink,
      color_inactive = palette.muted_eggplant,
    },

    wobble = {
      enabled = true,
      stiffness = 300,
      damping = 16,
      mass = 0.3,
      intensity = 0.08,
    },
  },

  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    enable_swallow = true,
    swallow_regex = '^kitty$',
    force_default_wallpaper = 0,
    middle_click_paste = false,
  },

  binds = {
    allow_pin_fullscreen = true,
  },

  xwayland = {
    force_zero_scaling = true,
  },

  plugin = {
    hyprcapture = {
      default_mode = 'region',
      allow_quick = true,
      save_dir = '$XDG_PICTURES_DIR/Screenshots',
      record_save_dir = '$XDG_VIDEOS_DIR/Screenrecords',
    },
  },
})
