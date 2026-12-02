vim.opt.foldlevelstart = 999
vim.opt.foldlevel = 999

vim.api.nvim_create_autocmd({ 'BufReadPost' }, {
  desc = 'Set folding if treesitter parser present',
  group = vim.api.nvim_create_augroup('folding-treesitter', { clear = true }),
  pattern = { '*.c', '*.cpp', '*.h', '*.hpp', '*.json' },
  callback = function()
    -- if vim.treesitter.get_parser { opts = { error = false } } then
    vim.opt.foldmethod = 'expr'
    vim.opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    vim.opt.foldtext = 'v:lua.vim.treesitter.foldtext()'
    vim.opt.foldlevelstart = 999
    vim.opt.foldtext = ''
  end,
})

return {}
