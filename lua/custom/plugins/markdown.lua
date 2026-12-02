return {
  -- {
  --   'MeanderingProgrammer/render-markdown.nvim',
  --   dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.nvim' }, -- if you use the mini.nvim suite
  --   -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' }, -- if you use standalone mini plugins
  --   -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
  --   ---@module 'render-markdown'
  --   ---@type render.md.UserConfig
  --   config = function()
  --     require('render-markdown').setup {
  --       completions = { lsp = { enabled = true } },
  --     }
  --
  --     -- local cmp = require 'cmp'
  --     -- local cmp_config = cmp.get_config()
  --     -- table.insert(cmp_config.sources, {
  --     --   name = 'render-markdown',
  --     vim.keymap.set('n', '<leader>cr', '<cmd>RenderMarkdown toggle<cr>', { desc = '[R]ender markdown' })
  --   end,
  -- },
  {
    'iamcco/markdown-preview.nvim',
    cmd = { 'MarkdownPreviewToggle', 'MarkdownPreview', 'MarkdownPreviewStop' },
    build = 'cd app && npm install',
    init = function()
      vim.g.mkdp_filetypes = { 'markdown' }
      -- vim.g.mkdp_browserfunc = function(url)
      --   vim.ui.open(url)
      -- end
      vim.g.mkdp_echo_preview_url = 1
      vim.keymap.set('n', '<leader>cp', '<cmd>MarkdownPreview<cr>', { desc = '[P]review MD toggle' })
    end,
    ft = { 'markdown' },
  },
}
