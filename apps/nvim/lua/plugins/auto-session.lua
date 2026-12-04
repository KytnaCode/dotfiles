return {
  'rmagatti/auto-session',
  lazy = false,

  ---@module "auto-session"
  ---@type AutoSession.Config
  opts = {
    allowed_dirs = {
      '/etc/dotfiles/',
      '~/Documents/**',
    },
    suppressed_dirs = {
      '~/Documents/pkm/',
    },
    bypass_save_filetypes = {
      'help',
    },
    close_filetypes_on_save = {
      'neo-tree',
      'help',
      'git',
      'gitcommit',
      'trouble',
      'checkhealth',
    },
    save_and_restore_shada = true,
  },
}
