return {
  'rmagatti/auto-session',
  opts = {
    session_lens = {
      load_on_setup = false,
    },
    restore_error_handler = function(err)
      vim.notify('Session restore error: ' .. tostring(err), vim.log.levels.WARN)
      return true
    end,
  },
}
