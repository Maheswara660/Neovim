# 🚀 Neovim Configuration Dotfiles

A professional, high-performance, and feature-rich Neovim configuration built for modern development. Inspired by the convenience of VS Code, optimized for extreme speed, keyboard-driven navigation, and extensible customization.

[![Neovim Version](https://img.shields.io/badge/Neovim-0.9%2B-blueviolet.svg?style=flat-round&logo=neovim)](https://neovim.io)
[![Plugin Manager](https://img.shields.io/badge/package%20manager-Lazy.nvim-green.svg?style=flat-round)](https://github.com/folke/lazy.nvim)
[![License](https://img.shields.io/badge/license-GPLv3-blue.svg?style=flat-round)](./LICENSE)
[![Platform](https://img.shields.io/badge/platform-macOS%20%7C%20Linux%20%7C%20Windows-lightgrey.svg?style=flat-round)](#prerequisites)

### Terminal Preview
Here is a preview of Neovim after installation:

<img width="3840" height="2160" alt="Maheswara660 Neovim Preview" src="https://github.com/user-attachments/assets/5235a9d9-c9dd-43c0-907a-e028146f3cdb" />


---

## ⚡ Features Overview

- **🎨 Premium UI Aesthetics**: Crafted with a gorgeous Catppuccin Mocha theme, a custom Lualine status bar, file icons, and smooth popups & floating command-line elements powered by `noice.nvim`.
- **💻 Modern IDE Capabilities**: Automatic Language Server Protocol (LSP) setup via `lspconfig` combined with `Mason` for effortless compiler, linter, and formatter installation.
- **🔍 Advanced Fuzzy Finding**: Instant search for files, live text grepping, active buffers, and commands using `Telescope.nvim`.
- **📝 Code Quality & Formatting**: Auto-format on save powered by `conform.nvim` and real-time syntax checking via `nvim-lint`.
- **🐚 Integrated Terminal**: Quickly toggle custom floating terminal windows without losing your active workspace.
- **📦 Smart Session Management**: Automatic workspace state saving and restoration when reopening projects.
- **🌱 Native Git Integration**: Visible gutter diff signs, interactive hunk stage/preview overlays, and an embedded LazyGit floating terminal pane.

---

## 📂 Project Structure

This configuration namespace is organized modularly under `Maheswara660` to keep runtime configurations tidy and isolated:

```
nvim/
├── init.lua                   # Entry point (Loads core config & plugins)
├── lazy-lock.json             # Locked plugin dependency versions
└── lua/Maheswara660/          # Isolated Namespace
    ├── core/                  # Core Editor Engine Setup
    │   ├── init.lua           # Loader for core components
    │   ├── keymaps.lua        # Global key mappings
    │   └── options.lua        # Neovim options & preferences
    └── plugins/               # Plugin Manifest & Setup Files
        ├── lsp/               # LSP Configuration Specifications
        │   ├── lspconfig.lua  # LSP client setup & bindings
        │   └── mason.lua      # Mason server & tool registry
        ├── init.lua           # Base dependencies catalog
        └── [30+ plugin setup profiles]
```

---

## ⌨️ Custom Keybindings Reference

> [!TIP]
> The `<leader>` key is mapped to `<Space>`. When starting a chord keybinding (e.g. `<leader>ff`), you can wait a moment to see a visual helper popup at the bottom of the screen (powered by `which-key.nvim`) mapping out all available choices.

### File & Editor Commands
| Keybinding | Mode | Action |
| :--- | :--- | :--- |
| `jf` | Insert | Exit insert mode and save file |
| `<C-s>` | Normal/Insert | Quick save file |
| `<C-x>` | Normal/Insert | Save file and close buffer |
| `qq` | Normal | Save file and exit Neovim |
| `cc` | Normal | Clear active search highlights |
| `<C-z>` | Normal/Insert | Undo last action |
| `<C-y>` | Normal/Insert | Redo last action |
| `<C-a>` | Normal | Select all text in active buffer |

### Window Management & Splits
| Keybinding | Mode | Action |
| :--- | :--- | :--- |
| `<leader>v` | Normal | Split editor layout vertically |
| `<leader>h` | Normal | Split editor layout horizontally |
| `<leader>ee` | Normal | Distribute splits with equal width/height |
| `<leader>ex` | Normal | Close current split pane |

### Tabbed Workspace Operations
| Keybinding | Mode | Action |
| :--- | :--- | :--- |
| `<leader>to` | Normal | Create a new workspace tab |
| `<leader>tx` | Normal | Close active workspace tab |
| `<C-n>` | Normal | Switch to next tab |
| `<C-p>` | Normal | Switch to previous tab |
| `<leader>tf` | Normal | Move current editor buffer into a new tab |

### Advanced Editing Commands
| Keybinding | Mode | Action |
| :--- | :--- | :--- |
| `dw` | Normal | Delete word backwards |
| `<C-d>` | Normal | Delete word backwards (does not replace clipboard register) |
| `df` | Normal | Delete text from cursor to end of line |
| `db` | Normal | Delete text from cursor to start of line |
| `p` | Visual | Paste text over selection (preserves paste register) |

---

## 📦 Installed Plugins Catalog

This environment leverages Lazy.nvim to load 30+ highly-tuned plugins with lazy-loading configurations to maintain <100ms startup times:

| Category | Plugins Included | Purpose |
| :--- | :--- | :--- |
| **Visual / Theme** | `catppuccin/nvim`, `nvim-tree/nvim-web-devicons` | Premium Mocha styling and file icons |
| **UI Enhancements** | `goolord/alpha-nvim`, `nvim-lualine/lualine.nvim`, `folke/noice.nvim`, `rcarriga/nvim-notify` | Welcome screen, custom statusline, notifications, and menus |
| **Workspace Navigation** | `nvim-telescope/telescope.nvim`, `nvim-tree/nvim-tree.lua`, `rmagatti/auto-session` | File finder, tree explorer, and session management |
| **Smart Editing** | `windwp/nvim-autopairs`, `numToStr/Comment.nvim`, `kylechui/nvim-surround`, `gbprod/substitute.nvim` | Automated tag closing, line commenting, surrounds, and text replacement |
| **LSP Setup** | `neovim/nvim-lspconfig`, `williamboman/mason.nvim` | Built-in LSP hookups and package manager |
| **Linting & Formatting** | `stevearc/conform.nvim`, `mfussenegger/nvim-lint` | Formatter-on-save (Prettier, black, etc.) and linter runner |
| **Git Tooling** | `lewis6991/gitsigns.nvim`, `kdheepak/lazygit.nvim` | Diff status columns and floating terminal LazyGit runner |
| **Utilities** | `folke/which-key.nvim`, `szw/vim-maximizer` | Visual keybind directory popup and split pane maximizer |

---

## 🛠️ Getting Started

### Prerequisites

Ensure the following tools are installed on your machine:
- **Neovim 0.9.0+**
- **Git**
- **ripgrep** (For text searching inside Telescope finder)
- **Node.js & Python 3** (Highly recommended for running LSP servers)

### Installation

1. **Create a backup** of your existing setup:
   ```bash
   mv ~/.config/nvim ~/.config/nvim.bak
   ```

2. **Clone the repository** to the default config location:
   ```bash
   git clone https://github.com/Maheswara660/Neovim.git ~/.config/nvim
   ```

3. **Open Neovim**:
   ```bash
   nvim
   ```
   *Lazy.nvim* will launch automatically and download the catalog of configured plugins.

4. **Install Development Tools**:
   Type `:Mason` inside Neovim to download LSPs, code formatters, and linters for your development languages.

---

## ⚙️ Maintenance & Troubleshooting

### Keeping Plugins Updated
You can keep all installed editor modules updated by running:
```vim
:Lazy update
```

### Keybinding Conflicts
If keybindings do not fire, verify your terminal emulator or operating system does not capture the mapping (especially `Ctrl` key mappings). Check conflict logs using:
```vim
:verbose map <key_combination>
```

### Checking System Health
For diagnosing system requirements, terminal color compatibility, or provider issues, run the built-in doctor utility:
```vim
:checkhealth
```

---

## 📄 License
This project is licensed under the GNU General Public License v3 - see the [LICENSE](LICENSE) file for details.
