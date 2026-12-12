return {
  'nvim-treesitter/nvim-treesitter-textobjects',
  dependencies = 'nvim-treesitter/nvim-treesitter',
  keys = {
    { '[', mode = { 'n', 'o', 'x' }, desc = 'textobject prev' },
    { ']', mode = { 'n', 'o', 'x' }, desc = 'textobject next' },
    { 'af', mode = { 'o', 'x' }, desc = 'around function' },
    { 'if', mode = { 'o', 'x' }, desc = 'inner function' },
  },
  config = function()
    local utils = require 'core.utils'
    local move = require 'nvim-treesitter-textobjects.move'
    local select = require 'nvim-treesitter-textobjects.select'
    local swap = require 'nvim-treesitter-textobjects.swap'

    -- move
    local next_f, prev_f = utils.make_repeatable_pair(
      function() move.goto_next_start '@function.outer' end,
      function() move.goto_previous_end '@function.outer' end
    )
    local next_a, prev_a = utils.make_repeatable_pair(
      function() move.goto_next_start '@parameter.inner' end,
      function() move.goto_previous_end '@parameter.inner' end
    )
    vim.keymap.set({ 'n', 'x', 'o' }, ']f', next_f, { desc = 'next function' })
    vim.keymap.set({ 'n', 'x', 'o' }, ']a', next_a, { desc = 'next argument' })
    vim.keymap.set({ 'n', 'x', 'o' }, '[f', prev_f, { desc = 'prev function' })
    vim.keymap.set({ 'n', 'x', 'o' }, '[a', prev_a, { desc = 'prev argument' })

    -- select
    vim.keymap.set({ 'x', 'o' }, 'af', function() select.select_textobject '@function.outer' end, { desc = 'around function' })
    vim.keymap.set({ 'x', 'o' }, 'if', function() select.select_textobject '@function.inner' end, { desc = 'inner function' })

    -- swap
    vim.keymap.set('n', '][', function() swap.swap_next '@parameter.inner' end, { desc = 'swap next argument' })
    vim.keymap.set('n', '[]', function() swap.swap_previous '@parameter.inner' end, { desc = 'swap prev argument' })
  end,
}
