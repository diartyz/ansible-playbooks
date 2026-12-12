return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  build = ':TSUpdate',
  event = { 'BufReadPost', 'BufNewFile' },
  config = function()
    require('nvim-treesitter').install({
      'bash', 'c', 'cpp', 'css', 'html', 'javascript', 'json', 'lua',
      'markdown', 'markdown_inline', 'python', 'query', 'rust',
      'typescript', 'vim', 'vimdoc', 'yaml',
    })
    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('treesitter_start', { clear = true }),
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)
        if not lang then return end
        if not pcall(vim.treesitter.language.add, lang) then
          require('nvim-treesitter').install({ lang })
          return
        end
        pcall(vim.treesitter.start)
      end,
    })
  end,
}
