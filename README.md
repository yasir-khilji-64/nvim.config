# Neovim Config

A compact, modular Neovim configuration written in Lua. This repo contains a personal Neovim setup (init.lua + `lua/` directory) that configures editor options, keymaps, UI, and plugins (LSP, completion, treesitter, fuzzy finder, file tree, git integration, formatters, and more).

## Features

- Fast, modular Lua config using `init.lua` and `lua/` submodules
- Plugin management with `lazy.nvim` (lockfile present)
- LSP support, autocompletion, snippets
- Treesitter for syntax and highlighting
- Telescope for fuzzy finding, Neotree for file explorer
- Git signs, statusline, pairs, commenting and other editor niceties

## Requirements

- Neovim 0.8+ (Lua support). 0.9+ recommended for latest features
- Git
- Optional (recommended): `ripgrep`, `bat`, `fzf`, `fd`, `node` (for some tools), `gofmt`/`stylua` etc. for language tooling

## Installation

1. Backup any existing config folder.
2. Place this repository as your Neovim config folder:

	- Windows (recommended path):

        ```powershell
        mv $env:LOCALAPPDATA\nvim $env:LOCALAPPDATA\nvim.bak
        cp -Recurse "path\to\this\repo\*" $env:LOCALAPPDATA\nvim
        ```

    - Unix/macOS:

        ```bash
        mv ~/.config/nvim ~/.config/nvim.bak
        cp -r /path/to/this/repo/* ~/.config/nvim
        ```

3. Open Neovim. `lazy.nvim` will bootstrap and install the configured plugins automatically. If needed, run inside Neovim:

    ```vim
    :Lazy sync
    ```

## Usage

- Open Neovim and allow plugins to install.
- Common commands and quick actions are defined in `lua/core/keymaps.lua`.
- LSP features (go-to-definition, hover, formatting) are configured under `lua/plugins/coding/lsp.lua`.

## Repository Structure (important files)

- `init.lua` — entrypoint that loads `lua/` modules
- `lua/core/options.lua` — editor options
- `lua/core/keymaps.lua` — key mappings
- `lua/plugins/` — plugin modules (LSP, completion, formatters, treesitter, telescope, neotree, terminal, etc.)
- `lua/ui/` — UI components (colorscheme, lualine, neotree)
- `lua/utils/` — small utilities and helpers

## Customization

- Edit `lua/core/options.lua` and `lua/core/keymaps.lua` to change behavior and shortcuts.
- Add or modify plugin configs in `lua/plugins/` to enable/disable features.

## Contributing

- This is a personal config; feel free to open issues or PRs if you spot improvements.
