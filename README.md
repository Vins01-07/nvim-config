# Neovim Config

![Neovim](https://img.shields.io/badge/Neovim-%3E%3D0.8-00ADF0)
![Lua](https://img.shields.io/badge/Lua-%3E%3D5.1-2EA44F)
![Status](https://img.shields.io/badge/Status-Personal-blue)

A focused, minimal personal Neovim configuration written in Lua. This repository contains my `init.lua` and modular Lua configuration under the `lua/` directory.

## Features
- LSP configuration and language integrations
- Treesitter-based syntax and folding
- Fuzzy finding with Telescope
- File tree with Neo-tree
- Git integration with gitsigns
- Completion and snippets
- Custom keymaps and sensible defaults

## Prerequisites
- Neovim >= 0.8
- Git
- Optional: Node.js / npm, Python, and language toolchains for LSPs and some plugins

## Installation
1. Clone this repository to your Neovim config folder.

On Unix/macOS:

```bash
git clone <repo-url> ~/.config/nvim
```

On Windows (PowerShell):

```powershell
git clone <repo-url> $Env:USERPROFILE\AppData\Local\nvim
```

2. Open Neovim and follow the plugin manager prompts to install plugins (see `lua/plugins.lua`).

## Structure
- `init.lua` — top-level entry (loads `lua/`)
- `lua/plugins.lua` — main plugin manager configuration
- `lua/core/options.lua` — editor options
- `lua/core/keymaps.lua` — custom keymaps
- `lua/core` — core setup files
- `lua/plugins/` — individual plugin configs

Key files and plugin configs in this repo:

- [init.lua](init.lua)
- [lua/plugins.lua](lua/plugins.lua)
- [lua/core/options.lua](lua/core/options.lua)
- [lua/core/keymaps.lua](lua/core/keymaps.lua)
- [lua/plugins/alpha.lua](lua/plugins/alpha.lua)
- [lua/plugins/autotag.lua](lua/plugins/autotag.lua)
- [lua/plugins/catppuccin.lua](lua/plugins/catppuccin.lua)
- [lua/plugins/completions.lua](lua/plugins/completions.lua)
- [lua/plugins/debugging.lua](lua/plugins/debugging.lua)
- [lua/plugins/fidget.lua](lua/plugins/fidget.lua)
- [lua/plugins/gitsigns.lua](lua/plugins/gitsigns.lua)
- [lua/plugins/live-server.lua](lua/plugins/live-server.lua)
- [lua/plugins/lsp-config.lua](lua/plugins/lsp-config.lua)
- [lua/plugins/lualine.lua](lua/plugins/lualine.lua)
- [lua/plugins/neo-tree.lua](lua/plugins/neo-tree.lua)
- [lua/plugins/none-ls.lua](lua/plugins/none-ls.lua)
- [lua/plugins/nvim-surround.lua](lua/plugins/nvim-surround.lua)
- [lua/plugins/telescope.lua](lua/plugins/telescope.lua)
- [lua/plugins/treesitter.lua](lua/plugins/treesitter.lua)

## Usage
- Open Neovim and allow the plugin manager to install plugins.
- Customize settings in `lua/core/options.lua` and `lua/core/keymaps.lua`.

## Contributing
This is a personal configuration. Feel free to use it as a reference or fork it — PRs are welcome but optional.

## License
No license specified. Use at your own risk.

## Credits
Inspired by many community Neovim configs and examples.
