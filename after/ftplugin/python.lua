local map = vim.keymap.set

map('n', '<space>x', '<cmd>!uv run %<cr>', {
  buffer = true,
  desc = 'Run current python file',
})

map('n', '<leader>r', '<cmd>!uv run ruff check %<cr>', {
  buffer = true,
  desc = 'Run Ruff on current python file',
})

map('n', '<leader>y', '<cmd>!uv run ty check %<cr>', {
  buffer = true,
  desc = 'Run ty on current python file',
})
