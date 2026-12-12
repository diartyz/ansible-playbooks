return {
  'kana/vim-textobj-entire',
  dependencies = 'kana/vim-textobj-user',
  keys = {
    { 'ae', mode = { 'o', 'x' }, desc = 'around entire' },
    { 'ie', mode = { 'o', 'x' }, desc = 'inner entire' },
  },
}
