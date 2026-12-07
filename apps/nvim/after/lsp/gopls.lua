local util = require('lspconfig.util')

return {
  root_dir = function(bufnr, ondir)
    local isInstalled = vim.fn.executable('gopls') == 1 and vim.fn.executable('go') == 1

    if not isInstalled then
      vim.notify('gopls or go not installed or not present in PATH', vim.log.levels.ERROR)

      return
    end

    local fname = vim.api.nvim_buf_get_name(bufnr)

    return ondir(util.root_pattern('go.work', 'go.mod', '.git')(fname))
  end,
}
