# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Personal Neovim configuration (`~/.config/nvim`), forked from [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim). It is a single-`init.lua`-entry-point config using `lazy.nvim` for plugin management — not an application with a build/test pipeline.

## Commands

- **Initial setup** (installs all external deps + syncs plugins): `make setup` — Homebrew on macOS, `pacman`/`yay` on Arch-based systems (e.g. Omarchy). `make deps` / `make plugins` run those steps individually; `make clean` removes Neovim's data/state/cache dirs.
- **Format Lua**: `stylua .` (config in `.stylua.toml`: 2-space indent, 160 col width, single quotes, no parens on calls). CI (`.github/workflows/stylua.yml`) runs `stylua --check .` on PRs against the upstream `nvim-lua/kickstart.nvim` repo only — it's a no-op on this fork's own remote.
- **Sync/install plugins headlessly**: `nvim --headless "+Lazy! sync" +qa` (also `make plugins`)
- **Health check**: `:checkhealth kickstart` inside Neovim (or `nvim --headless "+checkhealth kickstart" +qa`) — reports Neovim version and required executables (`git`, `make`, `unzip`, `rg`).
- **Reload after editing**: restart Neovim (or `:source %` for the file you're editing, but plugin-spec changes need a restart to take effect through `lazy.nvim`).

There is no automated test suite; verification is manual (open Neovim, exercise the changed keymap/plugin, check `:checkhealth` and `:Lazy` for errors).

## Architecture

- **`init.lua`** is the entire base config: options, global keymaps, autocmds, the `lazy.nvim` bootstrap, and the full plugin spec (`require('lazy').setup({...})`). Most plugins are configured inline here rather than in separate files — check here first before assuming a plugin has its own module.
- **`lua/kickstart/plugins/*.lua`** — optional kickstart plugin specs (`debug`, `lint`, `autopairs`, `neo-tree`, `gitsigns`, `indent_line`) pulled into the `init.lua` spec via `require 'kickstart.plugins.X'`. Each returns a lazy.nvim plugin spec table.
- **`lua/custom/plugins/init.lua`** — kickstart's personal-plugin extension point, imported into the `lazy.nvim` spec via `{ import = 'custom.plugins' }` in `init.lua`; currently returns `{}`. Add new plugins here without touching `init.lua`.
- **`after/ftplugin/*.lua`** — filetype-scoped overrides loaded automatically by Neovim after the base config; buffer-local options and keymaps only (e.g. `go.lua` sets indent, `python.lua` adds `uv run`/`ruff`/`ty` keymaps).
- **`plugin/term.lua`** — auto-loaded on startup (Neovim's `plugin/` convention, no explicit `require` needed); defines the floating-terminal (`Floaterm`, `,t`) and split-terminal (`Winterm`, `<C-\`>`) toggles as standalone user commands, independent of the `lazy.nvim` spec.
- **`bin/lua`** — a shim on `PATH` (prepended in `init.lua` via `vim.env.PATH`) that reports itself as Lua 5.1.5 while exec'ing `luajit`; exists so tools that shell out to a `lua` binary and check `-v`/`--version` resolve to the JIT runtime Neovim actually embeds.
- **`lazy-lock.json`** is gitignored (unlike some kickstart forks that track it) — plugin versions are not pinned in version control.
- Leader is `<Space>`; `,` is used as a secondary prefix for window/terminal/tool toggles (splits, lazygit, lazydocker, floating terminal, venv selector) — see `README.md` for the full keymap table.
