return {
  'kevinhwang91/nvim-ufo',
  dependencies = 'kevinhwang91/promise-async',
  event = 'VeryLazy',
  config = function()
    require('ufo').setup {
      open_fold_hl_timeout = 0,
      provider_selector = function() return { 'treesitter', 'indent' } end,
    }
    vim.opt.foldlevel = 99
    vim.opt.foldlevelstart = 99
  end,
}
