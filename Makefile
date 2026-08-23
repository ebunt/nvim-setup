.PHONY: setup deps plugins clean help

UNAME_S := $(shell uname -s)

help:
	@echo "Targets:"
	@echo "  setup    Install dependencies and sync plugins (default)"
	@echo "  deps     Install external dependencies only"
	@echo "  plugins  Sync Neovim plugins via lazy.nvim"
	@echo "  clean    Remove Neovim data/state/cache directories (plugins, undo history, etc.)"

setup: deps plugins

deps:
ifeq ($(UNAME_S),Darwin)
	@echo "==> Installing dependencies via Homebrew (macOS)"
	@command -v brew >/dev/null || { echo "Homebrew not found. Install it from https://brew.sh"; exit 1; }
	brew install neovim git make unzip ripgrep node go uv lazygit lazydocker stylua
	brew install --cask font-jetbrains-mono-nerd-font
else
	@echo "==> Installing dependencies via pacman/yay (Arch-based, e.g. Omarchy)"
	@command -v pacman >/dev/null || { echo "pacman not found; this target targets Arch-based systems (e.g. Omarchy)"; exit 1; }
	sudo pacman -S --needed --noconfirm neovim git make unzip gcc ripgrep nodejs npm go lazygit wl-clipboard ttf-jetbrains-mono-nerd
	@command -v yay >/dev/null 2>&1 && yay -S --needed --noconfirm uv lazydocker stylua-bin || echo "yay not found; install uv, lazydocker, and stylua manually (e.g. via AUR)"
endif

plugins:
	@echo "==> Syncing Neovim plugins"
	nvim --headless "+Lazy! sync" +qa

clean:
	@echo "==> Removing Neovim data/state/cache directories"
	rm -rf "$${XDG_DATA_HOME:-$$HOME/.local/share}/nvim"
	rm -rf "$${XDG_STATE_HOME:-$$HOME/.local/state}/nvim"
	rm -rf "$${XDG_CACHE_HOME:-$$HOME/.cache}/nvim"
