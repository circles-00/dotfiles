return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ":TSUpdate",
  config = function ()
    local treesitter = require('nvim-treesitter')

    treesitter.install({
      'astro',
      'bash',
      'c',
      'clojure',
      'cpp',
      'css',
      'go',
      'html',
      'hyprlang',
      'javascript',
      'json',
      'lua',
      'markdown',
      'markdown_inline',
      'python',
      'query',
      'rust',
      'scss',
      'sql',
      'toml',
      'tsx',
      'typescript',
      'vim',
      'vimdoc',
      'yaml',
    })

    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
      callback = function(args)
        local language = vim.treesitter.language.get_lang(args.match) or args.match
        pcall(vim.treesitter.start, args.buf, language)
      end,
    })
  end
}
