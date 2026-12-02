vim.api.nvim_create_user_command('OilConnect', function(opts)
  local args = unpack('%s %s %s', opts.args)
  local cmd = 'Oil oil-ssh://' .. args[0] .. '@' .. args[1] .. args[2]
  print(cmd)
  --vim.api.nvim_cmd(cmd)
end, { nargs = '*' })

return {
  {
    'stevearc/oil.nvim',
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {
      columns = {
        'icon',
        -- 'permissions',
        'size',
        'mtime',
      },
      view_options = {
        show_hidden = true,
      },
      win_options = {
        signcolumn = 'yes:2',
      },
      float = {
        max_width = 0.5,
        max_height = 0.5,
      },
    },
    config = function(_, opts)
      local oil = require 'oil'
      oil.setup(opts)
      vim.keymap.set('n', '<leader>e', oil.open, { desc = '[E]xplore files' })
      vim.keymap.set('n', '<leader>E', function()
        oil.open(vim.uv.cwd())
      end, { desc = '[E]xplore cwd' })
      oil.setup(opts)
    end,
    -- Optional dependencies
    -- dependencies = { { 'nvim-mini/mini.icons', opts = {} } },
    dependencies = { 'nvim-tree/nvim-web-devicons' }, -- use if you prefer nvim-web-devicons
    -- Lazy loading is not oecommended because it is very tricky to make it work correctly in all situations.
    lazy = false,
  },
  {
    'refractalize/oil-git-status.nvim',

    dependencies = {
      'stevearc/oil.nvim',
    },

    config = function()
      require('oil-git-status').setup {
        show_ignored = true,
        index = {
          ['!'] = '!',
          ['?'] = '?',
          ['A'] = 'A',
          ['C'] = 'C',
          ['D'] = 'D',
          ['M'] = 'M',
          ['R'] = 'R',
          ['T'] = 'T',
          ['U'] = 'U',
          [' '] = '-',
        },
        working_tree = {
          ['!'] = '!',
          ['?'] = '?',
          ['A'] = 'A',
          ['C'] = 'C',
          ['D'] = 'D',
          ['M'] = 'M',
          ['R'] = 'R',
          ['T'] = 'T',
          ['U'] = 'U',
          [' '] = '-',
        },
      }
    end,
  },
}
