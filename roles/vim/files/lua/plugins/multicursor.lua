return {
  'jake-stewart/multicursor.nvim',
  branch = '1.0',
  keys = {
    { '<c-n>', mode = { 'n', 'x' }, desc = 'mc: add cursor on next match' },
    { '<c-e>', mode = 'x', desc = 'mc: add cursor per line' },
    { '<c-up>', mode = { 'n', 'x' }, desc = 'mc: add cursor above' },
    { '<c-down>', mode = { 'n', 'x' }, desc = 'mc: add cursor below' },
    { '<c-q>', mode = { 'n', 'x' }, desc = 'mc: toggle cursor' },
    { '<leader>A', mode = { 'n', 'x' }, desc = 'mc: select all matches' },
    { '<leader>a', mode = { 'n', 'x' }, desc = 'mc: align cursors' },
    { '<leader>gv', mode = { 'n', 'x' }, desc = 'mc: restore cursors' },
  },
  config = function()
    local mc = require('multicursor-nvim')
    mc.setup()

    local set = vim.keymap.set

    set({ 'n', 'x' }, '<c-n>', function() mc.matchAddCursor(1) end)
    set('x', '<c-e>', mc.addCursorOperator)
    set({ 'n', 'x' }, '<c-up>', function() mc.lineAddCursor(-1) end)
    set({ 'n', 'x' }, '<c-down>', function() mc.lineAddCursor(1) end)
    set({ 'n', 'x' }, '<c-q>', mc.toggleCursor)
    set({ 'n', 'x' }, '<leader>A', mc.matchAllAddCursors)
    set({ 'n', 'x' }, '<leader>a', mc.alignCursors)
    set({ 'n', 'x' }, '<leader>gv', mc.restoreCursors)

    mc.addKeymapLayer(function(layerSet)
      layerSet({ 'n', 'x' }, 'n', function() mc.matchAddCursor(1) end, { nowait = true })
      layerSet({ 'n', 'x' }, 'N', function() mc.matchAddCursor(-1) end, { nowait = true })
      layerSet({ 'n', 'x' }, 'q', function() mc.matchSkipCursor(1) end, { nowait = true })
      layerSet({ 'n', 'x' }, 'Q', mc.deleteCursor, { nowait = true })
      layerSet({ 'n', 'x' }, ']', mc.nextCursor, { nowait = true })
      layerSet({ 'n', 'x' }, '[', mc.prevCursor, { nowait = true })
      layerSet({ 'n', 'x' }, 'g<c-a>', mc.sequenceIncrement)
      layerSet({ 'n', 'x' }, 'g<c-x>', mc.sequenceDecrement)
      layerSet({ 'n', 'x' }, '<esc>', function()
        if not mc.cursorsEnabled() then
          mc.enableCursors()
        else
          mc.clearCursors()
        end
      end)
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
