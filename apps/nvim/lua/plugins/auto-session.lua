local allowed_dirs = {
  '/etc/dotfiles',
  '~/Documents/Code/**',
}

-- --- Get absolute, normalized path ending with a '/'.
-- --- @param path string - input path.
-- local function get_abs_path(path)
--   local res = vim.fs.normalize(vim.fs.abspath(path))
--
--   if not res:find('[/\\]$') then
--     res = res .. '/'
--   end
--
--   return res
-- end

return {
  'rmagatti/auto-session',
  lazy = false,

  ---@module "auto-session"
  ---@type AutoSession.Config
  opts = {
    allowed_dirs = allowed_dirs,
    -- auto_create = function()
    --   local cwd = vim.fn.getcwd()
    --
    --   local expanded = get_abs_path(cwd)
    --
    --   for _, dir in ipairs(allowed_dirs) do
    --     local expanded_allowed_dir = get_abs_path(dir)
    --
    --     if vim.startswith(expanded, expanded_allowed_dir) then
    --       return true
    --     end
    --   end
    --
    --   return false
    -- end,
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
