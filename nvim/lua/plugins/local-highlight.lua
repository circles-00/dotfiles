return {
  'tzachar/local-highlight.nvim',
  enabled = false,
  dependencies = {
    'folke/snacks.nvim',
  },
  config = function()
    require('local-highlight').setup({
      animate = {
        enabled = false
      }
    })
  end
}
