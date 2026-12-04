# Neovim Configuration

A Windows-oriented Neovim configuration using [lazy.nvim](https://github.com/folke/lazy.nvim) for plugin management. It provides C and Lua development support, TypeScript/Biome tooling, file and text search, terminal integration, diagnostics, and a 42/1337 header.

## Requirements

- Neovim 0.10 or newer
- Git
- A Nerd Font (recommended for plugin icons)
- A C compiler or tools suitable for the platform
- `stylua` for Lua formatting
- `biome` for TypeScript, TypeScript React, JSON, and CSS tools

The Mason section automatically installs:

- `lua_ls`
- `clangd`
- `biome`

Lazy.nvim is bootstrapped automatically on the first Neovim startup.

## Installation

Clone this repository into your Neovim configuration directory:

```powershell
git clone https://github.com/achrafOuk/neovim-config `
  "$env:LOCALAPPDATA\nvim"
```

Open Neovim:

```powershell
nvim
```

Lazy.nvim will install the configured plugins. Mason will then install the configured language servers.

Useful plugin commands:

| Command | Purpose |
| --- | --- |
| `:Lazy` | Open the plugin manager |
| `:Lazy sync` | Install, update, and clean plugins |
| `:Mason` | Manage LSP servers and other tools |
| `:MasonUpdate` | Update Mason's registry |
| `:checkhealth` | Diagnose Neovim and plugin setup issues |
| `:TSUpdate` | Update Tree-sitter parsers |

## Plugins

### Core and interface

| Plugin | Purpose |
| --- | --- |
| [folke/lazy.nvim](https://github.com/folke/lazy.nvim) | Plugin manager and lazy loading |
| [EdenEast/nightfox.nvim](https://github.com/EdenEast/nightfox.nvim) | `duskfox` colorscheme |
| [nvim-lualine/lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Statusline |
| [akinsho/bufferline.nvim](https://github.com/akinsho/bufferline.nvim) | Buffer and tab line |
| [nvim-tree/nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | File and UI icons |

### Navigation and editing

| Plugin | Purpose |
| --- | --- |
| [nvim-neo-tree/neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim) | File explorer, buffers, and Git status views |
| [nvim-telescope/telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | File finder and live grep |
| [nvim-telescope/telescope-ui-select.nvim](https://github.com/nvim-telescope/telescope-ui-select.nvim) | Telescope UI for `vim.ui.select` |
| [s1n7ax/nvim-window-picker](https://github.com/s1n7ax/nvim-window-picker) | Window selection for Neo-tree |
| [hrsh7th/nvim-cmp](https://github.com/hrsh7th/nvim-cmp) | Completion engine |
| [tpope/vim-commentary](https://github.com/tpope/vim-commentary) | Toggle line and block comments |
| [akinsho/toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim) | Floating terminal |

### Development tools

| Plugin | Purpose |
| --- | --- |
| [neovim/nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | Language server configuration |
| [williamboman/mason.nvim](https://github.com/williamboman/mason.nvim) | Language server and tool installer |
| [williamboman/mason-lspconfig.nvim](https://github.com/williamboman/mason-lspconfig.nvim) | Mason integration for `nvim-lspconfig` |
| [nvim-treesitter/nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Syntax highlighting and indentation |
| [stevearc/conform.nvim](https://github.com/stevearc/conform.nvim) | Format-on-save |
| [mfussenegger/nvim-lint](https://github.com/mfussenegger/nvim-lint) | Filetype-based lint definitions |
| [rachartier/tiny-inline-diagnostic.nvim](https://github.com/rachartier/tiny-inline-diagnostic.nvim) | Compact inline LSP diagnostics |
| [Diogo-ss/42-header.nvim](https://github.com/Diogo-ss/42-header.nvim) | 42/1337 file headers |

### Supporting dependencies

- [nvim-lua/plenary.nvim](https://github.com/nvim-lua/plenary.nvim)
- [MunifTanjim/nui.nvim](https://github.com/MunifTanjim/nui.nvim)
- [hrsh7th/cmp-buffer](https://github.com/hrsh7th/cmp-buffer)
- [hrsh7th/cmp-nvim-lsp](https://github.com/hrsh7th/cmp-nvim-lsp)
- [hrsh7th/cmp-path](https://github.com/hrsh7th/cmp-path)
- [hrsh7th/cmp-cmdline](https://github.com/hrsh7th/cmp-cmdline)

## Language Support

| Language or format | Language server | Tree-sitter | Formatting or linting |
| --- | --- | --- | --- |
| Lua | `lua_ls` | Lua | `stylua` on save |
| C | `clangd` | C | LSP fallback formatting available; C/C++ format-on-save is explicitly disabled |
| C++ | `clangd` | Not explicitly enabled | C/C++ format-on-save is explicitly disabled |
| TypeScript | `biome` | Not explicitly enabled | `biome-check` on save and `biomejs` lint mapping |
| TypeScript React | `biome` | Not explicitly enabled | `biome-check` on save and `biomejs` lint mapping |
| JSON | `biome` | Not explicitly enabled | `biome-check` on save |
| CSS | `biome` | Not explicitly enabled | `biome-check` on save |

Tree-sitter currently requests C and Lua parsers. Other parsers can be added with `ensure_installed` in `lua/plugins/treesitter.lua`.

## Key Bindings

`<leader>` is documented as a space in the comments, but this configuration does not currently define `vim.g.mapleader` explicitly. Neo-tree defines `<Space>` locally for node toggling.

### General plugin bindings

| Mode | Key | Action |
| --- | --- | --- |
| Normal | `<C-f>` | Telescope find files |
| Normal | `<C-l>` | Telescope live grep |
| Normal/terminal insert behavior | `<C-k>` | Toggle floating terminal |
| Normal | `<F1>` | Insert/update the 42 header |
| Command | `:Stdheader` | Insert or update the 42 header |

### Buffers

| Mode | Key | Action |
| --- | --- | --- |
| Normal | `gt` | Next buffer |
| Normal | `GT` | Previous buffer |
| Normal | `g1` through `g9` | Go to buffer 1 through 9 |

Mouse buffer actions are also configured: left click switches buffers, and left/right close actions are enabled by Bufferline.

### LSP

These mappings are active only on buffers that attach to a configured language server.

| Mode | Key | Action |
| --- | --- | --- |
| Normal | `K` | Hover documentation |
| Normal | `gd` | Go to definition |
| Normal | `gD` | Go to declaration |
| Normal | `gi` | Go to implementation |
| Normal | `gr` | Show references |
| Normal | `rn` | Rename symbol |
| Normal | `ca` | Code action |
| Normal | `[d` | Previous diagnostic |
| Normal | `]d` | Next diagnostic |
| Normal | `e` | Open diagnostic float |
| Normal | `q` | Add diagnostics to the location list |
| Normal | `[f` | Format the buffer asynchronously |

### Completion

| Mode | Key | Action |
| --- | --- | --- |
| Insert | `<C-Space>` | Open completion menu |
| Insert | `<Down>` | Select next completion |
| Insert | `<Up>` | Select previous completion |
| Insert | `<PageDown>` | Scroll documentation down |
| Insert | `<PageUp>` | Scroll documentation up |
| Insert | `<C-e>` | Close completion menu |
| Insert | `<CR>` | Confirm selected completion |

### Neo-tree

Neo-tree opens through its commands; no global Neo-tree key binding is currently configured. The active window mappings include:

| Key | Action |
| --- | --- |
| `<Space>` | Toggle node |
| `<CR>` or double click | Open |
| `<Esc>` | Cancel or close preview/floating tree |
| `P` | Toggle preview |
| `l` | Focus preview |
| `S` | Open in a horizontal split |
| `s` | Open in a vertical split |
| `t` | Open in a new tab |
| `w` | Open with window picker |
| `C` | Close node |
| `z` | Close all nodes |
| `a` | Add file |
| `A` | Add directory |
| `d` | Delete |
| `r` | Rename |
| `y` | Copy path/name to clipboard |
| `x` | Cut to clipboard |
| `p` | Paste |
| `c` | Copy |
| `m` | Move |
| `q` | Close Neo-tree |
| `R` | Refresh |
| `?` | Show help |
| `<` | Previous source |
| `>` | Next source |
| `i` | Show file details |
| `<BS>` | Navigate to parent directory |
| `.` | Set root |
| `H` | Toggle hidden files |
| `/` | Fuzzy finder |
| `D` | Fuzzy find a directory |
| `f` | Submit filter |
| `<C-x>` | Clear filter |
| `[g` | Previous Git-modified file |
| `]g` | Next Git-modified file |

Additional Neo-tree views provide buffer deletion with `bd` and Git status commands such as `ga`, `gu`, `gr`, `gc`, `gp`, and `gg`.

## Configuration Structure

```text
init.lua                 Bootstraps lazy.nvim and loads lua/plugins/*.lua
lua/plugins/
  42-header.lua          42/1337 header
  bufferline.lua         Buffer tabs and navigation
  cmd-buf.lua            nvim-cmp completion
  inline-diag.lua        Inline diagnostics
  linter.lua            Conform formatting and lint definitions
  lsp-config.lua         Mason and LSP servers
  lua-line.lua           Statusline
  neo-tree.lua           File explorer
  telescope.lua          Search UI
  theme.lua              Nightfox theme
  toggleterm.lua         Floating terminal
  treesitter.lua         C and Lua parsers
  vim-coomentary.lua     Comment toggling
```
