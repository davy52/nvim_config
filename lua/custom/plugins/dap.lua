return {
  'mfussenegger/nvim-dap',
  dependencies = {
    'rcarriga/nvim-dap-ui',
    'nvim-neotest/nvim-nio',
    'nvim-telescope/telescope.nvim',
    'nvim-telescope/telescope-dap.nvim',
    'theHamsta/nvim-dap-virtual-text',
    'igorlfs/nvim-dap-view'
  },
  config = function()
    local dap = require 'dap'
    local dap_ui_widgets = require 'dap.ui.widgets'

    vim.keymap.set('n', '<leader>gb', dap.toggle_breakpoint, { desc = '[GB] set breakpoint' })
    vim.keymap.set('n', '<leader>gc', dap.continue, { desc = '[GC] continue' })
    vim.keymap.set('n', '<leader>gs', dap.step_into, { desc = '[GS] step into' })
    vim.keymap.set('n', '<leader>gn', dap.step_over, { desc = '[GN] step over' })
    vim.keymap.set('n', '<leader>gf', dap.step_out, { desc = '[GF] step out' })
    vim.keymap.set('n', '<leader>gr', dap.restart, { desc = '[GR] restart' })
    vim.keymap.set('n', '<leader>gq', dap.close, { desc = '[GQ] close' })
    vim.keymap.set('n', '<leader>gx', dap.terminate, { desc = '[GX] terminate' })
    vim.keymap.set('n', '<leader>gi', dap.run_to_cursor, { desc = '[GI] run to cursor' })

    -- vim.keymap.set('n', '<leader>gh', dap_ui_widgets.hover, { desc = '[GH] hover' })
    vim.keymap.set('n', '<leader>gp', dap_ui_widgets.preview, { desc = '[GP] preview' })

    local dapui = require 'dapui'
    vim.keymap.set('n', '<leader>go', dapui.toggle, { desc = '[GO] open dap ui' })

    vim.keymap.set('n', '<leader>gg', '<cmd>Telescope dap commands<cr>', { desc = '[GG] dap commands list' })

    -- dap.listeners.before.attach.dapui_config = function()
    --   dapui.open()
    -- end
    -- dap.listeners.before.launch.dapui_config = function()
    --   dapui.open()
    -- end
    -- dap.listeners.before.event_terminated.dapui_config = function()
    --   dapui.close()
    -- end
    -- dap.listeners.before.event_exited.dapui_config = function()
    --   dapui.close()
    -- end
    -- dap.listeners.after.terminate.dapui_config = function()
    --   dapui.close()
    -- end

    dap.adapters.gdb_external = {
      type = 'executable',
      command = 'gdb',
      args = { '--interpreter=dap', '--eval-command', 'set print pretty on', '--eval-command', 'set print pretty on' },
      -- args = { '--interpreter=dap', '--eval-command', 'set print pretty on', '--eval-command', 'set substitute-path /workspace ' .. vim.uv.cwd() },
    }

    dap.configurations.c = {
      {
        name = 'Nvim debug with GDB server',
        type = 'gdb_external',
        request = 'attach',
        program = './build/debug/src/SECC',
        target = '192.168.1.4:2345',
        cwd = vim.uv.cwd(),
        stopAtEntry = true,
      }, 
      {
      name = "Nvim Launch",
      type = "gdb_external",
      request = "launch",
      program = function()
        return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
      end,
      args = {}, -- provide arguments if needed
      cwd = "${workspaceFolder}",
      stopAtBeginningOfMainSubprogram = false,
    },
    }

    dap.configurations.cpp = dap.configurations.c

    -- require('dapui').setup {
    --   layouts = {
    --     {
    --       position = 'left',
    --       size = 96,
    --       elements = {
    --         { id = 'scope', size = 0.4 },
    --         { id = 'rtt', size = 0.6 },
    --       },
    --     },
    --   },
    -- }

    -- NOTE: SIGNS:
    vim.fn.sign_define('DapBreakpoint', { text = '', texthl = 'ErrorMsg', linegl = '', numhl = '' })
    vim.fn.sign_define('DapBreakpointCondition', { text = '', texthl = 'ErrorMsg', linegl = '', numhl = '' })
    vim.fn.sign_define('DapLogPoint', { text = '', texthl = 'ErrorMsg', linegl = '', numhl = '' })
    vim.fn.sign_define('DapStopped', { text = '=>', texthl = 'Character', linegl = '', numhl = '' })
    vim.fn.sign_define('DapBrekpointRejected', { text = '', texthl = 'Statement', linegl = '', numhl = '' })
  end,
}
