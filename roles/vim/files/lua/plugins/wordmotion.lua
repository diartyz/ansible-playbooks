return {
  'chaoren/vim-wordmotion',
  keys = {
    { '<leader>b', mode = { 'n', 'x', 'o' }, desc = 'camel word back' },
    { '<leader>e', mode = { 'n', 'x', 'o' }, desc = 'camel word end' },
    { '<leader>ge', mode = { 'n', 'x', 'o' }, desc = 'camel word end back' },
    { '<leader>w', mode = { 'n', 'x', 'o' }, desc = 'camel word' },
    { 'a<leader>w', mode = { 'x', 'o' }, desc = 'around camel word' },
    { 'i<leader>w', mode = { 'x', 'o' }, desc = 'inner camel word' },
  },
  init = function() vim.g.wordmotion_prefix = '<leader>' end,
}
