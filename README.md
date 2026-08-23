# nvim-setup

My personal Neovim configuration, based on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim).

Single `init.lua` entry point, plugins managed with [lazy.nvim](https://github.com/folke/lazy.nvim).

## Requirements

- Neovim (latest stable)
- `git`, `make`, `unzip`, a C compiler
- [ripgrep](https://github.com/BurntSushi/ripgrep#installation)
- A clipboard tool (xclip/xsel/win32yank, or macOS/Wayland native)
- A [Nerd Font](https://www.nerdfonts.com/) (`vim.g.have_nerd_font` is `true`)
- `npm`, `go`, `uv` for the languages below
- `lazygit`, `lazydocker`, `stylua` for the `,g`/`,d` toggles and Lua formatting

## Install

```sh
git clone https://github.com/ebunt/nvim-setup.git "${XDG_CONFIG_HOME:-$HOME/.config}"/nvim
cd "${XDG_CONFIG_HOME:-$HOME/.config}"/nvim
make setup
```

`make setup` installs all of the above (via Homebrew on macOS, `pacman`/`yay` on Arch-based systems like Omarchy) and syncs plugins through `lazy.nvim`. Run `make help` to see individual targets (`deps`, `plugins`, `clean`).

## Layout

```
init.lua                       options, keymaps, and the lazy.nvim plugin spec
lua/kickstart/plugins/         kickstart's optional plugins (debug, lint, autopairs, neo-tree, gitsigns, indent_line)
lua/custom/plugins/init.lua    empty extension point for personal plugins
after/ftplugin/                per-filetype overrides (go, python)
plugin/term.lua                floating + split terminal toggles
```

## Notable config choices

- Leader is `<Space>`; local leader too.
- `,` is a secondary prefix for window/terminal management (`,v`/`,s`/`,h`/`,n` for splits, `,g` lazygit, `,d` lazydocker, `,t` floating terminal, `,w` venv selector).
- `qq` quits, `jj` exits insert mode, `ge` jumps to end of file.
- Netrw is disabled in favor of `neo-tree`.
- Relative + absolute line numbers, `undofile`, `list`/`listchars`, 10-line `scrolloff`, 4-space indent.
- `.env*` files are filetyped as `bash`.

## Plugins

- **Editing**: `mini.nvim` (`mini.ai`, `mini.surround`, `mini.statusline`), `guess-indent.nvim`, `todo-comments.nvim`, `render-markdown.nvim`
- **LSP**: `nvim-lspconfig` + `mason.nvim`, `fidget.nvim` for progress, `lazydev.nvim` for Lua; configured servers: `gopls`, `pyright`, `lua_ls`
- **Completion**: `nvim-cmp`, `LuaSnip`
- **Formatting/linting**: `conform.nvim` (`stylua` for Lua, `ruff_format` for Python), `nvim-lint`
- **Search**: `telescope.nvim` with `fzf-native` and `ui-select`
- **Treesitter**: `nvim-treesitter`
- **Git**: `gitsigns.nvim`, `snacks.nvim` (lazygit integration)
- **Debug**: `nvim-dap` + `nvim-dap-python`, `venv-selector.nvim`
- **AI**: `claudecode.nvim` (Claude Code integration, `<leader>a*` mappings), `copilot.vim`
- **Navigation**: `neo-tree.nvim`, `breadcrumbs.nvim`/`nvim-navic`
- **Theme**: `tokyonight.nvim` (`tokyonight-night`)

## Key mappings

Beyond kickstart's defaults (`<leader>s*` search, `<leader>f` format, `gd`/`gr`/`grn` LSP navigation):

| Keys | Mode | Action |
| :--- | :--- | :--- |
| `<leader>a` | n | Claude Code (`ac` toggle, `af` focus, `ar` resume, `aC` continue, `am` model, `ab` add buffer, `aa`/`ad` accept/deny diff) |
| `as` | v | Send selection to Claude |
| `,g` | n/t | Toggle lazygit |
| `,d` | n/t | Toggle lazydocker |
| `,t` | n/t | Toggle floating terminal |
| `,w` | n | Venv selector |
| `,v` / `,s` | n | Vertical split (new / current) |
| `,h` / `,n` | n | Horizontal split (current / new) |
| `<C-h/j/k/l>` | n/t | Move focus between windows |
| `qq` | n | Quit |
| `jj` | i | Escape insert mode |

### Python (`after/ftplugin/python.lua`)

| Keys | Action |
| :--- | :--- |
| `<space>x` | Run current file with `uv run` |
| `<leader>r` | `uv run ruff check` |
| `<leader>t` | `uv run ty check` |

