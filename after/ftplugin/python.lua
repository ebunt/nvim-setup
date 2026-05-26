local map = vim.keymap.set

map('n', '<space>x', '<cmd>!python %<cr>', {
  buffer = true,
  desc = 'Run current Python file',
})

map('n', '<leader>b', '<cmd>!ruff check %<cr>', {
  buffer = true,
  desc = 'Run Ruff on current Python file',
})
