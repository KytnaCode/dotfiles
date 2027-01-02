return {
  'nvim-neotest/neotest',
  dependencies = {
    'nvim-neotest/nvim-nio',
    'antoinemadec/FixCursorHold.nvim',
    {
      'nvim-treesitter/nvim-treesitter', -- Optional, but recommended
      branch = 'main', -- NOTE; not the master branch!
      build = function()
        vim.cmd(':TSUpdate go')
      end,
    },
    {
      'fredrikaverpil/neotest-golang',
      version = '*', -- Optional, but recommended; track releases
      build = function()
        vim.system({ 'go', 'install', 'gotest.tools/gotestsum@latest' }):wait() -- Optional, but recommended
      end,
    },
  },
  opts = {
    adapters = {
      require('neotest-golang')({ runner = 'gotestsum' }),
    },
    summary = {
      --- @module "neotest.config"
      --- @type neotest.Config.summary.mappings
      mappings = {
        run = 'rr',
        expand = '<space>',
        attach = 'a',
        parent = 'p',
        mark = 'v',
        next_failed = ']d',
        next_sibling = ']t',
        prev_failed = '[d',
        prev_sibling = '[t',
        output = 'o',
        clear_marked = { 'V', '<esc>' },
        clear_target = { 'T', '<bs>' },
        target = 't',
        run_marked = 'rm',
        stop = 'ss',
        debug = 'dd',
        debug_marked = 'dm',
        short = 'rs',
        jumpto = 'gt',
        watch = 'w',
        expand_all = 'Z',
      },
      count = true,
    },
  },
}
