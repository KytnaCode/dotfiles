local servers = {
  'basedpyright',
  'bashls',
  'clangd',
  'cmake',
  'cssls',
  'gopls',
  -- 'harper_ls',
  'hls',
  'html',
  'jsonls',
  'just',
  'ltex_plus',
  'lua_ls',
  'nginx_language_server',
  'nixd',
  -- 'pylsp',
  'qmlls',
  'rust_analyzer',
  'shuck',
  'sqls',
  'systemd_lsp',
  'tailwindcss',
  'taplo',
  'texlab',
  'ts_ls',
  'yamlls',
}

for _, server in pairs(servers) do
  vim.lsp.enable(server)
end
