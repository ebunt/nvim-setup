local state = {
  floating = {
    buf = -1,
    win = -1,
  },
}

local function create_floating_window(opts)
  opts = opts or {}
  local width = opts.width or math.floor(vim.o.columns * 0.8)
  local height = opts.height or math.floor(vim.o.lines * 0.8)

  -- Calculate the position to center the window
  local col = math.floor((vim.o.columns - width) / 2)
  local row = math.floor((vim.o.lines - height) / 2)

  -- Create a buffer
  local buf = nil
  if vim.api.nvim_buf_is_valid(opts.buf) then
    buf = opts.buf
    vim.cmd.startinsert()
  else
    buf = vim.api.nvim_create_buf(false, true) -- No file, scratch buffer
  end

  -- Define window configuration
  local win_config = {
    relative = 'editor',
    width = width,
    height = height,
    col = col,
    row = row,
    style = 'minimal', -- No borders or extra UI elements
    border = 'rounded',
  }

  -- Create the floating window
  local win = vim.api.nvim_open_win(buf, true, win_config)

  return { buf = buf, win = win }
end

local toggle_terminal = function()
  if not vim.api.nvim_win_is_valid(state.floating.win) then
    state.floating = create_floating_window { buf = state.floating.buf }
    if vim.bo[state.floating.buf].buftype ~= 'terminal' then
      vim.cmd.terminal()
      state.floating.buf = vim.api.nvim_get_current_buf()
      vim.cmd.startinsert()
    end
  else
    vim.api.nvim_win_hide(state.floating.win)
  end
end

-- toggle terminal window
local term_buf = 0
local term_win = 0

local function toggle_term_win()
  if vim.fn.win_gotoid(term_win) == 1 then
    vim.cmd.hide()
  else
    vim.cmd 'botright new'
    -- vim.cmd 'resize 15'
    vim.api.nvim_win_set_height(0, 15)
    if term_buf ~= 0 and vim.fn.bufexists(term_buf) == 1 then
      vim.cmd('buffer ' .. term_buf)
    else
      vim.cmd 'terminal'
      term_buf = vim.fn.bufnr ''
      vim.cmd 'setlocal nonumber'
      vim.cmd 'setlocal norelativenumber'
      vim.cmd 'setlocal signcolumn=no'
    end
    vim.cmd.startinsert()
    vim.cmd 'startinsert'
    term_win = vim.fn.win_getid()
  end
end

-- Create a floating window with default dimensions
vim.api.nvim_create_user_command('Floaterm', toggle_terminal, {})
vim.keymap.set({ 'n', 't' }, ',t', toggle_terminal, { desc = '[T]erminal' })

-- Toggle terminal window on/off with ctrl+`
vim.api.nvim_create_user_command('Winterm', toggle_terminal, {})
vim.keymap.set({ 't', 'n' }, '<C-`>', toggle_term_win)
