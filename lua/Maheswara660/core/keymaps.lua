-- keymaps.lua
-- Custom keybindings for Maheswara660's Neovim configuration.

vim.g.mapleader = " "

local keymap = vim.keymap -- For conciseness

-- --- General Operations ---
keymap.set("i", "jf", "<ESC>:w<CR>", { desc = "Exit insert mode and save file" })
keymap.set("n", "cc", ":nohl<CR>", { desc = "Clear search highlights" })
keymap.set({ "i", "n" }, "<C-x>", "<ESC>:wq<CR>", { desc = "Save and exit" })
keymap.set("n", "qq", ":wq<CR>", { desc = "Save and exit" })

-- --- VS Code-Style Hotkeys ---
keymap.set({ "i", "n" }, "<C-s>", "<ESC>:w<CR>", { desc = "Save file" })
keymap.set({ "i", "n" }, "<C-z>", "<ESC>u", { desc = "Undo action" })
keymap.set({ "i", "n" }, "<C-y>", "<C-r>", { desc = "Redo action" })

-- --- Text Deletion ---
keymap.set("n", "dw", 'vb"_di', { desc = "Delete word backwards" })
keymap.set("n", "<C-d>", 'vb"_d', { desc = "Delete word backwards without yanking" })
keymap.set("n", "df", "d$", { desc = "Delete line content after cursor" })
keymap.set("n", "db", "v0d", { desc = "Delete line content before cursor" })

-- --- Selection & Clipboard ---
keymap.set("n", "<C-a>", "gg<S-v>G", { desc = "Select all text" })
keymap.set("x", "p", [["_dP]], { desc = "Paste over selection without losing register contents" })

-- --- Window Management (Splits) ---
keymap.set("n", "<leader>v", "<C-w>v", { desc = "Split window vertically" })
keymap.set("n", "<leader>h", "<C-w>s", { desc = "Split window horizontally" })
keymap.set("n", "<leader>ee", "<C-w>=", { desc = "Make splits equal size" })
keymap.set("n", "<leader>ex", "<cmd>close<CR>", { desc = "Close current split window" })

-- --- Tab Navigation ---
keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" })
keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" })
keymap.set("n", "<C-n>", "<cmd>tabn<CR>", { desc = "Go to next tab" })
keymap.set("n", "<C-p>", "<cmd>tabp<CR>", { desc = "Go to previous tab" })
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" })
