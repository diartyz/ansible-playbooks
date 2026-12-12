return {
  'folke/flash.nvim',
  event = 'VeryLazy',
  keys = {
    { 's', mode = { 'n', 'o', 'x' }, function() require('flash').jump() end, desc = 'flash' },
  },
  opts = {
    labels = 'asfghjklqwertuiopzxbnm',
    config = function() vim.cmd.nohlsearch() end,
    highlight = { matches = false },
    label = {
      after = false,
      before = { 0, 0 },
    },
    modes = {
      char = { jump_labels = true },
    },
  },
}
