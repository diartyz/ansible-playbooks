return {
  'tpope/vim-surround',
  dependencies = 'tpope/vim-repeat',
  keys = {
    { 'ys', mode = 'n', desc = 'surround add' },
    { 'S', mode = 'x', desc = 'surround add' },
    { 'ds', mode = 'n', desc = 'surround delete' },
    { 'cs', mode = 'n', desc = 'surround change' },
  },
}
