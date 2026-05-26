" Compatibility entrypoint for the Lua-based Neovim config.
" Keep the real configuration in init.lua so there is a single source of truth.

if has('nvim')
  execute 'lua dofile(vim.fn.stdpath("config") .. "/init.lua")'
endif
