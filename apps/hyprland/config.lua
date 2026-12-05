hl.config({
  general = {
    layout = 'hy3',
  },
  plugin = {
    hyprcapture = {
      default_mode = 'region',
      allow_quick = true,
      save_dir = '${XDG_PICTURES_DIR:-~/Pictures}/Screenshots',
      record_save_dir = '${XDG_VIDEOS_DIR:-~/Videos}/Screenrecords',
    },
  },
})
