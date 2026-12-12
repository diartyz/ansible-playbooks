return {
  'tanvirtin/vgit.nvim',
  dependencies = 'nvim-lua/plenary.nvim',
  event = 'VeryLazy',
  config = function()
    local vgit = require 'vgit'
    local next_hunk_repeat, prev_hunk_repeat =
      require('core.utils').make_repeatable_pair(vgit.hunk_down, vgit.hunk_up)

    vgit.setup {
      keymaps = {
        ['n <leader>gb'] = 'buffer_blame_preview',
        ['n <leader>gh'] = 'buffer_history_preview',
        ['n [c'] = prev_hunk_repeat,
        ['n ]c'] = next_hunk_repeat,
        ['n gj'] = 'buffer_conflict_accept_incoming',
        ['n gk'] = 'buffer_conflict_accept_current',
        ['n gl'] = 'buffer_conflict_accept_both',
      },
      settings = {
        live_blame = {
          enabled = false,
        },
        live_gutter = {
          enabled = false,
        },
        authorship_code_lens = {
          enabled = false,
        },
        signs = {
          definitions = {
            GitSignsAdd = {
              text = '+',
            },
            GitSignsDelete = {
              text = '-',
            },
            GitSignsChange = {
              text = '~',
            },
          },
        },
      },
    }
  end,
}
