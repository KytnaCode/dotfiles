local map = vim.keymap.set

--- @type vim.keymap.set.Opts
local default_opts = {
  noremap = true,
}

--- @param extend vim.keymap.set.Opts?
--- @return vim.keymap.set.Opts
local function opts(extend)
  return vim.tbl_extend('force', default_opts, extend)
end

local function OrganizeImports()
  local clients = vim.lsp.get_clients({ bufnr = 0 })

  local params = vim.lsp.util.make_range_params(nil, clients[1].offset_encoding)

  params['context'] = { only = { 'source.organizeImports' } }

  local result = vim.lsp.buf_request_sync(0, 'textDocument/codeAction', params, 3000)
  for _, res in pairs(result or {}) do
    for _, r in pairs(res.result or {}) do
      if r.edit then
        ---@diagnostic disable-next-line: undefined-field
        local enc = (vim.lsp.get_client_by_id(res.client_id) or {}).offset_encoding or 'utf-16'
        vim.lsp.util.apply_workspace_edit(r.edit, enc)
      end
    end
  end
  vim.lsp.buf.format({ async = false })
end

map('n', '<localleader>gi', OrganizeImports, opts({ desc = 'Organize imports' }))
