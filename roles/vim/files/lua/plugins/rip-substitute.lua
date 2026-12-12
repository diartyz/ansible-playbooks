return {
  'chrisgrieser/nvim-rip-substitute',
  cmd = 'RipSubstitute',
  keys = {
    { '<leader>/', '<cmd>RipSubstitute<cr>', mode = { 'n', 'x' }, desc = 'rip substitute' },
  },
  opts = {
    popupWin = {
      position = 'top',
    },
  },
}
