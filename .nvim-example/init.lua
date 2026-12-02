local PROJECT_NAME = vim.fn.substitute(vim.uv.cwd(), '^.*/', '', '')
local CONTAINER_NAME = PROJECT_NAME .. '-clangd'
local WORKSPACE = vim.uv.cwd()
local WORKSPACE_MOUNT = WORKSPACE .. ':/workspace'
print(CONTAINER_NAME)
print(WORKSPACE_MOUNT)


MAKE_LINE = 'docker run -i --rm -v '
  .. WORKSPACE_MOUNT
  .. ' --entrypoint /bin/bash '
  .. CONTAINER_NAME
  .. ' -c "git config --global --add safe.directory /workspace; cmake --preset debug -DCMAKE_EXPORT_COMPILE_COMMANDS=ON && cmake --build --preset build-debug -j8 "'

vim.opt.makeprg = MAKE_LINE
vim.lsp.set_log_level 'debug'
require('lspconfig').clangd.setup {
  cmd = {
    'docker',
    'run',
    '-i',
    '--rm',
    '-v',
    WORKSPACE_MOUNT,
    CONTAINER_NAME,
    '--background-index',
    '--clang-tidy',
    '--fallback-style=llvm',
    '--log=verbose',
    '--header-insertion=never',
    '--query-driver=/usr/bin/c*',
  },
  filetypes = {
    'c',
    'cpp',
    'objc',
    'h',
    'hpp',
  },
}

