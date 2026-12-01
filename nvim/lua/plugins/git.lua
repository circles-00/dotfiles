return {
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      local gitsigns = require('gitsigns')
      gitsigns.setup({
        current_line_blame = true,
        current_line_blame_opts = {
          delay = 200
        }
      })

      vim.keymap.set('n', "<leader>gp", ":Gitsigns preview_hunk<CR>", {})

      -- Hunk navigation; falls back to Vim's own ]c/[c inside diff mode.
      vim.keymap.set('n', ']c', function()
        if vim.wo.diff then return vim.cmd.normal({ ']c', bang = true }) end
        gitsigns.nav_hunk('next')
      end, { desc = 'Next hunk' })
      vim.keymap.set('n', '[c', function()
        if vim.wo.diff then return vim.cmd.normal({ '[c', bang = true }) end
        gitsigns.nav_hunk('prev')
      end, { desc = 'Previous hunk' })
    end
  },
  {
    'akinsho/git-conflict.nvim',
    config = true
  },
  {
    "kdheepak/lazygit.nvim",
    enabled = false,
    cmd = {
      "LazyGit",
      "LazyGitConfig",
      "LazyGitCurrentFile",
      "LazyGitFilter",
      "LazyGitFilterCurrentFile",
    },
    -- optional for floating window border decoration
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    -- setting the keybinding for LazyGit with 'keys' is recommended in
    -- order to load the plugin when the command is run for the first time
    keys = {
      { "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" }
    }
  }
}
