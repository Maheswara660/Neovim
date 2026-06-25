-- options.lua
-- Core Neovim options configuration for Maheswara660's setup.

local opt = vim.opt

-- --- File Explorer (netrw) ---
vim.cmd("let g:netrw_liststyle = 3") -- Set netrw list style to tree view

-- --- Line Numbers ---
opt.number = true         -- Show absolute line number for the current line
opt.relativenumber = true -- Show relative line numbers for other lines

-- --- Tabs & Indentation ---
opt.tabstop = 4           -- Number of spaces that a tab counts for
opt.shiftwidth = 4        -- Size of an indent
opt.expandtab = true      -- Convert tabs to spaces

-- --- Layout & Scrolling ---
opt.wrap = true           -- Enable line wrapping
opt.linebreak = true      -- Break lines at word boundaries instead of mid-word
opt.cursorline = true     -- Highlight the current cursor line
opt.signcolumn = "yes"    -- Always show the sign column to prevent layout shifts

-- --- Search ---
opt.ignorecase = true     -- Case-insensitive search
opt.smartcase = true      -- Case-sensitive search if it contains uppercase characters

-- --- Appearance & Colors ---
opt.termguicolors = true  -- Enable 24-bit RGB colors in the TUI
opt.background = "dark"   -- Set default background to dark

-- --- Behavior ---
opt.backspace = "indent,eol,start" -- Allow backspace over everything in insert mode
opt.clipboard:append("unnamedplus") -- Synchronize clipboard with system clipboard
opt.swapfile = false      -- Disable creation of swap files
opt.mouse = "a"           -- Enable mouse support for all modes

-- --- Split Windows ---
opt.splitright = true     -- Split vertical windows to the right
opt.splitbelow = true     -- Split horizontal windows below the current window
