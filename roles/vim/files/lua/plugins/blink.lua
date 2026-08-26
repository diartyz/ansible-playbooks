return {
  'Saghen/blink.cmp',
  version = '1.*',
  build = 'cargo build --release',
  dependencies = {
    {
      'L3MON4D3/LuaSnip',
      version = 'v2.*',
      build = 'make install_jsregexp',
      dependencies = { 'rafamadriz/friendly-snippets' },
      config = function()
        require('luasnip.loaders.from_vscode').lazy_load()
        local luasnip = require 'luasnip'
        vim.keymap.set({ 'i', 's' }, '<c-j>', function() luasnip.jump(1) end, { desc = 'snip jump next' })
        vim.keymap.set({ 'i', 's' }, '<c-k>', function() luasnip.jump(-1) end, { desc = 'snip jump prev' })
      end,
    },
    {
      'folke/lazydev.nvim',
      ft = 'lua',
      opts = { library = { { path = '${3rd}/luv/library', words = { 'vim%.uv' } } } },
    },
  },
  event = { 'CmdlineEnter', 'InsertEnter' },
  opts = {
    snippets = { preset = 'luasnip' },
    appearance = { nerd_font_variant = 'normal' },
    sources = {
      default = { 'lsp', 'snippets', 'buffer' },
      per_filetype = {
        lua = { 'lazydev', 'lsp', 'snippets', 'buffer' },
      },
      providers = {
        lazydev = {
          name = 'LazyDev',
          module = 'lazydev.integrations.blink',
        },
      },
    },
    cmdline = {
      keymap = {
        ['<c-]>'] = { 'hide', 'show' },
        ['<c-n>'] = { 'select_next', 'show' },
        ['<c-p>'] = { 'select_prev', 'show' },
        ['<tab>'] = { 'accept' },
      },
      sources = function()
        local type = vim.fn.getcmdtype()
        if type == '/' or type == '?' then return { 'buffer' } end
        if type == ':' then return { 'path', 'cmdline' } end
        return {}
      end,
      completion = {
        menu = { auto_show = true },
        list = { selection = { preselect = false, auto_insert = false } },
      },
    },
    keymap = {
      ['<c-]>'] = { 'hide', 'show' },
      ['<c-n>'] = { 'select_next', 'show' },
      ['<c-p>'] = { 'select_prev', 'show' },
      ['<tab>'] = { 'accept', 'snippet_forward', 'fallback' },
    },
    completion = {
      accept = { auto_brackets = { enabled = false } },
      list = { selection = { preselect = false, auto_insert = false } },
      documentation = { auto_show = true },
      menu = { draw = { columns = { { 'kind_icon' }, { 'label', 'label_description', gap = 1 } } } },
    },
  },
}
