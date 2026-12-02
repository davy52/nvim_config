return { -- Autoformat
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },
  keys = {
    {
      '<leader>f',
      function()
        require('conform').format { async = true, lsp_format = 'fallback' }
      end,
      mode = '',
      desc = '[F]ormat buffer',
    },
  },
  config = function()
    require('conform').setup {
      log_level = vim.log.levels.DEBUG,
      notify_on_error = true,
      format_on_save = function(bufnr)
        -- Disable "format_on_save lsp_fallback" for languages that don't
        -- have a well standardized coding style. You can add additional
        -- languages here or re-enable it for the disabled ones.
        local disable_filetypes = { c = true, cpp = true, yaml = true, }
        local fallback_filetypes = {}
        local lsp_format_opt
        return nil
        -- if disable_filetypes[vim.bo[bufnr].filetype] then
        --   return nil
        -- elseif fallback_filetypes[vim.bo[bufnr].filetype] then
        --   lsp_format_opt = 'never'
        -- else
        --   lsp_format_opt = 'fallback'
        -- end
        -- return {
        --   timeout_ms = 500,
        --   lsp_format = lsp_format_opt,
        -- }
      end,
      formatters_by_ft = {
        lua = { 'stylua' },
        c = { 'clang_format' },
        cpp = { 'clang_format' },
        yaml = { 'yamlfix' },
        markdown= {'prettier'},
        -- Conform can also run multiple formatters sequentially
        -- python = { "isort", "black" },
        --
        -- You can use 'stop_after_first' to run the first available formatter from the list
        -- javascript = { "prettierd", "prettier", stop_after_first = true },
      },
      formatters = {
        uncrustify = {
          cwd = require('conform.util').root_file { '.uncrustify.cfg' },
          require_cwd = false,
        },
        clang_format = {
          command = 'clang-format-22',
          args = {
            '--style=file',
            '--fallback-style=llvm',
            '--fail-on-incomplete-format',
          },
          env = {},
        },
        -- yamlfix = {
        --   command = 'yamlfix',
        --   args = {},
        -- },
      },
    }
  end,
}
