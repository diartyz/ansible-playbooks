return {
  'jake-stewart/multicursor.nvim',
  branch = '1.0',
  keys = {
    { '<c-l>', mode = { 'n', 'x' }, desc = 'mc: add cursor per line' },
    { '<c-q>', mode = { 'n', 'x' }, desc = 'mc: toggle cursor' },
    { '<c-n>', mode = { 'n', 'x' }, desc = 'mc: add cursor on next match' },
    { '<c-down>', mode = { 'n', 'x' }, desc = 'mc: add cursor below' },
    { '<c-up>', mode = { 'n', 'x' }, desc = 'mc: add cursor above' },
    { '<leader>A', mode = { 'n', 'x' }, desc = 'mc: select all matches' },
    { '<leader>gv', mode = { 'n', 'x' }, desc = 'mc: restore cursors' },
  },
  config = function()
    local mc = require('multicursor-nvim')
    mc.setup()

    local set = vim.keymap.set

    set({ 'n', 'x' }, '<c-l>', mc.addCursorOperator)
    set({ 'n', 'x' }, '<c-q>', mc.toggleCursor)
    set({ 'n', 'x' }, '<c-n>', function() mc.matchAddCursor(1) end)
    set({ 'n', 'x' }, '<c-down>', function() mc.lineAddCursor(1) end)
    set({ 'n', 'x' }, '<c-up>', function() mc.lineAddCursor(-1) end)
    set({ 'n', 'x' }, '<leader>A', mc.matchAllAddCursors)
    set({ 'n', 'x' }, '<leader>gv', mc.restoreCursors)

    mc.addKeymapLayer(function(layerSet)
      layerSet({ 'n', 'x' }, 'n', function() mc.matchAddCursor(1) end, { nowait = true, desc = 'mc: add cursor on next match' })
      layerSet({ 'n', 'x' }, 'N', function() mc.matchAddCursor(-1) end, { nowait = true, desc = 'mc: add cursor on prev match' })
      layerSet({ 'n', 'x' }, 'q', function() mc.matchSkipCursor(1) end, { nowait = true, desc = 'mc: skip cursor' })
      layerSet({ 'n', 'x' }, 'Q', mc.deleteCursor, { nowait = true, desc = 'mc: delete cursor' })
      layerSet({ 'n', 'x' }, '[', mc.prevCursor, { nowait = true, desc = 'mc: prev cursor' })
      layerSet({ 'n', 'x' }, ']', mc.nextCursor, { nowait = true, desc = 'mc: next cursor' })
      layerSet({ 'n', 'x' }, 'g<c-a>', mc.sequenceIncrement, { desc = 'mc: increment sequence' })
      layerSet({ 'n', 'x' }, 'g<c-x>', mc.sequenceDecrement, { desc = 'mc: decrement sequence' })
      layerSet({ 'n', 'x' }, '<leader>a', mc.alignCursors, { nowait = true, desc = 'mc: align cursors' })
      layerSet({ 'n', 'x' }, '<esc>', function()
        if not mc.cursorsEnabled() then
          mc.enableCursors()
        else
          mc.clearCursors()
        end
      end, { desc = 'mc: clear cursors' })
    end)

    local hl = vim.api.nvim_set_hl
    hl(0, 'MultiCursorCursor', { reverse = true })
    hl(0, 'MultiCursorVisual', { link = 'Visual' })
    hl(0, 'MultiCursorSign', { link = 'SignColumn' })
    hl(0, 'MultiCursorMatchPreview', { link = 'Search' })
    hl(0, 'MultiCursorDisabledCursor', { reverse = true })
    hl(0, 'MultiCursorDisabledVisual', { link = 'Visual' })
    hl(0, 'MultiCursorDisabledSign', { link = 'SignColumn' })
  end,
}
