-- Shortcut for searching notes
vim.keymap.set('n', '<leader>sp', function()
  require('telescope.builtin').find_files { cwd = '$HOME/notes' }
end, { desc = '[S]earch [P]roject Notes' })

return {}
