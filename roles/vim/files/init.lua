-- general
vim.opt.clipboard = { 'unnamed', 'unnamedplus' }
-- vim.opt.exrc = true
-- vim.opt.fileencodings = { 'utf-8', 'gb2312' }
vim.opt.swapfile = false
vim.opt.undodir = '/tmp/nvim'
vim.opt.undofile = true
-- vim.opt.updatetime = 300
-- vim.opt.wildignore = { '*/.cache/*', '*/dist/*', '*/node_modules/*' }
if vim.fn.has 'wsl' == 1 then vim.g.clipboard = 'win32yank' end
-- if vim.fn.executable 'clip.exe' then
--   vim.g.clipboard = {
--     name = 'WslClipboard',
--     copy = {
--       ['+'] = 'clip.exe',
--       ['*'] = 'clip.exe',
--     },
--   }
-- end
vim.api.nvim_create_autocmd('BufReadPre', {
  group = vim.api.nvim_create_augroup('refuse_large_file', { clear = true }),
  command = "if getfsize(expand('<afile>')) > 10*1024*1024 | exe \"lua vim.notify('Refused: ' .. vim.fn.expand('<afile>') .. ' is too large', vim.log.levels.WARN)\" | throw 'Refused: too large' | endif",
})

-- search & tab
vim.opt.breakindent = true
vim.opt.expandtab = true
vim.opt.ignorecase = true
vim.opt.shiftround = true
vim.opt.shiftwidth = 0
vim.opt.tabstop = 2

-- mappings
vim.api.nvim_create_user_command('E', 'edit $MYVIMRC', { nargs = 0, desc = 'open config' })
vim.api.nvim_create_user_command('R', 'update|restart', { nargs = 0, desc = 'restart nvim' })
vim.api.nvim_create_user_command('Q', 'qa!', { nargs = 0, desc = 'quit all' })
vim.api.nvim_create_user_command('W', 'noautocmd wall', { nargs = 0, desc = 'save all' })
vim.api.nvim_create_user_command(
  'Code',
  [[exe "silent !code '" . getcwd() . "' --goto '" . expand('%') . ":" . line('.') . ":" . col('.') . "'" | redraw!]],
  { nargs = 0, desc = 'open vs code' }
)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.keymap.set('i', '<c-a>', '<c-o>I', { desc = 'beginning of line' })
vim.keymap.set('i', '<c-e>', '<c-o>A', { desc = 'end of line' })
vim.keymap.set('n', '<bs>', '<cmd>nohlsearch|match none<cr>', { desc = 'nohlsearch' })
vim.keymap.set('n', '<c-h>', '<cmd>nohlsearch|match none<cr>', { desc = 'nohlsearch' })
vim.keymap.set('n', '<leader><leader>q', '<cmd>q!<cr>', { desc = 'quit all force' })
vim.keymap.set('n', '<leader><leader>s', '<cmd>noautocmd update<cr>', { desc = 'save without autocmd' })
vim.keymap.set('n', '<leader><leader>d', '<cmd>bdelete!<cr>', { desc = 'delete buffer force' })
vim.keymap.set('n', '<leader>m', ':match IncSearch /\\<<c-r><c-w>\\>/<cr>', { desc = 'highlight word' })
vim.keymap.set('n', '<leader>q', '<cmd>q<cr>', { desc = 'quit' })
vim.keymap.set('n', '<leader>s', '<cmd>update<cr>', { desc = 'save' })
vim.keymap.set('n', '<leader>d', '<cmd>bdelete<cr>', { desc = 'delete buffer' })
vim.keymap.set('n', 'cp', [[<cmd>let @+=expand('%:p')<cr>]], { desc = 'copy absolute path' })
vim.keymap.set('n', 'cy', [[<cmd>let @+=expand('%')<cr>]], { desc = 'copy relative path' })
vim.keymap.set({ 'n', 'x' }, '$', 'g_', { desc = 'end no blanks' })
vim.keymap.set({ 'n', 'x' }, 'g_', '$', { desc = 'end with blanks' })
vim.keymap.set({ 'n', 'x' }, '0', '^', { desc = 'first non-blank' })
vim.keymap.set({ 'n', 'x' }, '^', '0', { desc = 'column zero' })
vim.keymap.set({ 'n', 'x' }, '<leader>y', function()
  local text
  if vim.fn.mode() == 'n' then
    text = vim.fn.expand '%' .. ':' .. vim.fn.line '.'
  else
    local l1 = math.min(vim.fn.line 'v', vim.fn.line '.')
    local l2 = math.max(vim.fn.line 'v', vim.fn.line '.')
    text = vim.fn.expand '%' .. ':' .. l1 .. '-' .. l2
  end
  vim.fn.setreg('+', text)
  local terminal = package.loaded['toggleterm.terminal']
  local pi_term = terminal and terminal.get(8, true)
  if pi_term and pi_term.job_id and pcall(pi_term.send, pi_term, text) then
    if not pi_term:is_open() then pi_term:open() end
    return
  end
  vim.fn.system { 'tmux', 'send-keys', '-t', '{last}', '-l', text }
  vim.fn.system { 'tmux', 'select-pane', '-t', '{last}' }
end, { desc = 'send to pi' })
if vim.fn.has 'nvim-0.11.3' == 1 then
  for _, m in ipairs {
    { 'i', '<c-s>' },
    { 'n', 'gO' },
    { 'n', 'gri' },
    { 'n', 'grn' },
    { 'n', 'grr' },
    { 'n', 'grt' },
    { { 'n', 'x' }, 'gra' },
  } do
    vim.keymap.del(m[1], m[2])
  end
end

-- syntax
vim.filetype.add {
  extension = {
    ets = 'typescript',
  },
}

-- ui
vim.opt.background = 'light'
vim.opt.cmdheight = 0
vim.opt.colorcolumn = { '80', '120' }
vim.opt.cursorline = true
vim.opt.jumpoptions = 'stack'
vim.opt.laststatus = 0
vim.opt.number = true
vim.opt.termguicolors = true
vim.api.nvim_create_autocmd('TextYankPost', {
  group = vim.api.nvim_create_augroup('highlight_yank', { clear = true }),
  callback = function() vim.hl.hl_op { higroup = 'Visual', timeout = 300 } end,
})
vim.api.nvim_create_autocmd({ 'WinEnter', 'WinLeave' }, {
  group = vim.api.nvim_create_augroup('cursorline', { clear = true }),
  callback = function(ev) vim.opt.cursorline = ev.event == 'WinEnter' end,
})

local load_local_config = require('core.utils').load_local_config
local load_plugins = require 'core.lazy'

load_local_config 'nvim.lua'
load_plugins {
  -- coding
  require 'plugins/comment',
  require 'plugins/flash',
  require 'plugins/indent-object',
  -- require 'plugins/leap',
  require 'plugins/multicursor',
  require 'plugins/neogen',
  require 'plugins/rip-substitute',
  -- require 'plugins/sort-json',
  require 'plugins/substitute',
  require 'plugins/surround',
  require 'plugins/switch',
  require 'plugins/targets',
  require 'plugins/text-case',
  require 'plugins/textobj-entire',
  require 'plugins/treesitter',
  require 'plugins/treesitter-textobjects',
  require 'plugins/treesj',
  require 'plugins/unimpaired',
  -- require 'plugins/various-textobjs',
  -- require 'plugins/visual-multi',
  require 'plugins/wordmotion',
  -- { 'diartyz/vim-utils', event = 'InsertEnter' },
  { 'inkarkat/vim-AdvancedSorters', dependencies = 'inkarkat/vim-ingo-library', cmd = 'SortRangesByHeader' },
  { 'inkarkat/vim-visualrepeat', keys = { { '.', mode = 'x', desc = 'repeat visual' } } },
  { 'junegunn/vim-easy-align', keys = { { 'ga', '<plug>(EasyAlign)', mode = { 'n', 'x' }, desc = 'easyalign' } } },
  { 'tpope/vim-sleuth' },

  -- editor
  require 'plugins/ctrlsf',
  require 'plugins/far',
  require 'plugins/fzf',
  require 'plugins/harpoon',
  require 'plugins/session',
  require 'plugins/telescope',
  require 'plugins/todo',
  require 'plugins/trouble',
  { 'andymass/vim-matchup', keys = { { '%', mode = { 'n', 'o', 'x' }, desc = 'matchup' } }, config = true },

  -- intelligence
  require 'plugins/blink',
  -- require 'plugins/cmp',
  -- require 'plugins/codecompanion',
  require 'plugins/conform',
  require 'plugins/copilot',
  require 'plugins/lexima',
  require 'plugins/lsp',
  -- require 'plugins/tabnine',
  { 'j-hui/fidget.nvim', event = 'LspAttach', opts = { notification = { window = { winblend = 0 } } } },
  -- { 'ray-x/lsp_signature.nvim', event = 'LspAttach', config = true },

  -- ui
  require 'plugins/bufferline',
  require 'plugins/dropbar',
  require 'plugins/everforest',
  require 'plugins/gitsigns',
  require 'plugins/indent-blankline',
  require 'plugins/lualine',
  require 'plugins/noice',
  require 'plugins/snacks',
  require 'plugins/tree',
  require 'plugins/ufo',
  { 'kevinhwang91/nvim-bqf', ft = 'qf' },
  { 'ntpeters/vim-better-whitespace', event = 'VeryLazy' },
  -- { 'nvim-treesitter/nvim-treesitter', build = ':TSUpdate' },

  -- util
  require 'plugins/close-buffers',
  require 'plugins/fugitive',
  require 'plugins/markdown-preview',
  -- require 'plugins/neoscroll',
  -- require 'plugins/osc52',
  -- require 'plugins/profile',
  require 'plugins/sniprun',
  require 'plugins/toggleterm',
  require 'plugins/undotree',
  require 'plugins/vgit',
  { 'dstein64/vim-startuptime', cmd = 'StartupTime' },
  { 'folke/which-key.nvim', cmd = 'WhichKey', opts = { delay = 300 } },
  { 'tpope/vim-eunuch', cmd = { 'Chmod', 'Delete', 'Move', 'Rename', 'SudoEdit', 'SudoWrite', 'Wall' } },
  { 'wsdjeg/vim-fetch' },
}
