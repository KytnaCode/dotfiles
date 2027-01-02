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

-- Editing
map({ 'n', 'x' }, 'd', '"_d', opts({ desc = 'delete without copying' }))
map({ 'n', 'x' }, 'x', 'd', opts({ desc = 'cut text' }))
map({ 'n', 'x' }, 'c', '"_c', opts({ desc = 'change without copying' }))
map({ 'n', 'x' }, 'C', '"_C', opts({ desc = 'change without copying' }))
map('n', '<leader>rn', '<CMD>Lspsaga rename<CR>', opts({ desc = 'rename symbol' }))
map('n', '<leader>ca', require('actions-preview').code_actions, opts({ desc = 'code action' }))
map('n', 'rD', '<CMD>Glance definitions<CR>')
map('n', 'rR', '<CMD>Glance references<CR>')
map('n', 'rY', '<CMD>Glance type_definitions<CR>')
map('n', 'rM', '<CMD>Glance implementations<CR>')
map('n', '<leader>a', '<CMD>AerialToggle!<CR>', opts({ desc = 'toggle aerial' }))
map('n', '<leader>o', function()
  local target = vim.fn.expand('<cfile>')
  vim.ui.open(target)
end, opts({ desc = 'open URL' }))

-- Terminal
map('t', '<C-j>', [[<C-\><C-n>]], opts({ desc = 'Unfocus terminal' }))

-- Snippets

-- Testing
local neotest = require('neotest')

map('n', '<leader>rr', function()
  neotest.run.run()
end, opts({ desc = 'run test under cursor' }))
map('n', '<leader>rf', function()
  neotest.run.run(vim.fn.expand('%'))
end, opts({ desc = 'run tests from current file' }))
map('n', '<leader>ro', function()
  neotest.output.open()
end, opts({ desc = 'show test output' }))
map('n', '<leader>rp', function()
  neotest.output_panel.toggle()
end, opts({ desc = 'toggle test output panel' }))
map('n', '<leader>rs', function()
  neotest.summary.toggle()
end, opts({ desc = 'toggle test summary' }))

-- Pickers
local pickers = Snacks.picker

map('n', '<leader>fcc', pickers.commands, opts({ desc = 'find commands' }))
map('n', '<leader>fch', pickers.command_history, opts({ desc = 'find command history' }))
map('n', '<leader>ff', pickers.files, opts({ desc = 'find files' }))
map('n', '<leader>fhb', pickers.git_branches, opts({ desc = 'find git branches' }))
map('n', '<leader>fhd', pickers.git_diff, opts({ desc = 'pick git diff' }))
map('n', '<leader>fhb', pickers.git_log, opts({ desc = 'find git log' }))
map('n', '<leader>fhs', pickers.git_stash, opts({ desc = 'find git stash' }))
map('n', '<leader>fhh', pickers.git_status, opts({ desc = 'find git status' }))
map('n', '<leader>fg', pickers.grep, opts({ desc = 'grep' }))
map('n', '<leader>fb', pickers.lines, opts({ desc = 'search lines' }))
map('n', '<leader>fmh', pickers.help, opts({ desc = 'search help files' }))
map('n', '<leader>fmk', pickers.keymaps, opts({ desc = 'search keymaps' }))
map('n', '<leader>fmm', pickers.marks, opts({ desc = 'search marks' }))
map('n', '<leader>fmn', pickers.notifications, opts({ desc = 'search notifications' }))
map('n', '<leader>fmp', pickers.pickers, opts({ desc = 'search pickers' }))
map('n', '<leader>fu', pickers.undo, opts({ desc = 'pick undo' }))
map('n', '<leader>fld', pickers.lsp_declarations, opts({ desc = 'lsp declarations' }))
map('n', '<leader>flf', pickers.lsp_definitions, opts({ desc = 'lsp definitions' }))
map('n', '<leader>flm', pickers.lsp_implementations, opts({ desc = 'lsp implementations' }))
map('n', '<leader>fli', pickers.lsp_incoming_calls, opts({ desc = 'lsp incoming calls' }))
map('n', '<leader>flo', pickers.lsp_outgoing_calls, opts({ desc = 'lsp doutgoing calls' }))
map('n', '<leader>flr', pickers.lsp_references, opts({ desc = 'lsp references' }))

-- File tree.
map('n', '<leader>tt', '<CMD>Neotree toggle<CR>', opts({ desc = 'Toggle file tree' }))

-- Motion.
map({ 'n', 'x', 'o' }, 's', '<Plug>(leap)', opts({ desc = 'Leap within window' }))
map('n', 'S', '<Plug>(leap-from-window)', opts({ desc = 'Leap from window' }))

-- Buffers.
map('n', [[<m-,>]], '<CMD>BufferLineCyclePrev<CR>', opts({ desc = 'Previous buffer' }))
map('n', [[<m-.>]], '<CMD>BufferLineCycleNext<CR>', opts({ desc = 'Next buffer' }))
map('n', [[<m-<>]], '<CMD>BufferLineMovePrev<CR>', opts({ desc = 'Move current buffer left' }))
map('n', [[<m->>]], '<CMD>BufferLineMoveNext<CR>', opts({ desc = 'Move current buffer right' }))
map('n', [[<m-x>]], Snacks.bufdelete.delete, opts({ desc = 'delete buffer' }))
map('n', [[<m-X>]], function()
  Snacks.bufdelete.delete({ wipe = true })
end, opts({ desc = 'wipeout buffer' }))

-- Git
map('n', '<leader>gc', '<CMD>Git commit --verbose<CR>', opts({ desc = 'Commit stagged changes' }))
map('n', '<leader>gn', '<CMD>Git commit --amend<CR>', opts({ desc = 'Commit amend' }))
map('n', '<leader>gl', '<CMD>Git log<CR>', opts({ desc = 'Open git logs' }))
map('n', '<leader>gA', '<CMD>Git add .<CR>', opts({ desc = 'git add all' }))

-- Terminal
map({ 'n', 't' }, [[<c-\>]], '<CMD>ToggleTerm direction=float<CR>', opts({ desc = 'toggle floating terminal' }))
