return {
  'saghen/blink.cmp',
  version = '1.*',
  dependencies = {
    'L3MON4D3/LuaSnip',
    version = '2.*',
  },
  opts = {
    keymap = {
      preset = 'enter',
      ['<A-1>'] = {
        function(cmp)
          cmp.accept({ index = 1 })
        end,
      },
      ['<A-2>'] = {
        function(cmp)
          cmp.accept({ index = 2 })
        end,
      },
      ['<A-3>'] = {
        function(cmp)
          cmp.accept({ index = 3 })
        end,
      },
      ['<A-4>'] = {
        function(cmp)
          cmp.accept({ index = 4 })
        end,
      },
      ['<A-5>'] = {
        function(cmp)
          cmp.accept({ index = 5 })
        end,
      },
      ['<A-6>'] = {
        function(cmp)
          cmp.accept({ index = 6 })
        end,
      },
      ['<A-7>'] = {
        function(cmp)
          cmp.accept({ index = 7 })
        end,
      },
      ['<A-8>'] = {
        function(cmp)
          cmp.accept({ index = 8 })
        end,
      },
      ['<A-9>'] = {
        function(cmp)
          cmp.accept({ index = 9 })
        end,
      },
      ['<A-0>'] = {
        function(cmp)
          cmp.accept({ index = 10 })
        end,
      },
    },

    cmdline = {
      enabled = true,
      completion = {
        ghost_text = {
          enabled = true,
        },
      },
    },

    snippets = { preset = 'luasnip' },

    sources = {
      default = { 'lazydev', 'lsp', 'path', 'snippets', 'buffer' },
      providers = {
        lazydev = {
          name = 'LazyDev',
          module = 'lazydev.integrations.blink',
          score_offset = 100,
        },
        buffer = {
          opts = {
            get_bufnrs = function()
              return vim.tbl_filter(function(bufnr)
                return vim.bo[bufnr].buftype == ''
              end, vim.api.nvim_list_bufs())
            end,
          },
        },
      },
    },

    fuzzy = {
      sorts = {
        'score',
        function(a, b)
          local kinds = vim.lsp.protocol.CompletionItemKind

          local kind_a = a.kind
          local kind_b = b.kind

          local sort = require('blink.cmp.fuzzy.sort')

          if kind_a == kinds.Field then
            if kind_b == kinds.Field then
              return sort.score(a, b)
            end

            return true
          else
            if kind_b == kinds.Field then
              return false
            end

            return sort.score(a, b)
          end
        end,
        'sort_text',
      },
    },

    completion = {
      documentation = { window = { border = 'rounded' } },

      ghost_text = { enabled = false },

      menu = {
        border = 'rounded',
        draw = {
          columns = { { 'item_idx' }, { 'kind_icon' }, { 'label', 'label_description', gap = 1 } },
          components = {
            item_idx = {
              text = function(ctx)
                return ctx.idx == 10 and '0' or ctx.idx >= 10 and ' ' or tostring(ctx.idx)
              end,
              highlight = 'BlinkCmpItemIdx', -- optional, only if you want to change its color
            },
            kind_icon = {
              text = function(ctx)
                return require('lspkind').symbol_map[ctx.kind] or ''
              end,
            },
          },
        },
      },

      accept = {
        auto_brackets = {
          enabled = false,
        },
      },
    },
  },
}
