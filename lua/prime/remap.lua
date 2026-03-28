-- Space as leader key (must be set before any plugins)
vim.g.mapleader = " "

-- Open netrw file explorer
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- Move selected lines up/down in visual mode and re-indent
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Join lines but keep cursor at its position (not end-of-line)
vim.keymap.set("n", "J", "mzJ`z")

-- Scroll half-page and keep cursor centered
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

-- Keep search terms centered in the window
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Paste over selection without losing what's in the clipboard
-- (sends replaced text to the void register "_" instead)
vim.keymap.set("x", "<leader>p", [["_dP]])

-- Yank into system clipboard (+ register)
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])

-- Delete to void register (don't pollute clipboard)
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]])

-- Disable Q (ex mode is almost never useful)
vim.keymap.set("n", "Q", "<nop>")

-- Switch tmux sessions with ctrl-f
vim.keymap.set("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")

-- Format buffer via LSP
vim.keymap.set("n", "<leader>f", vim.lsp.buf.format)

-- Navigate quickfix list
vim.keymap.set("n", "<C-k>", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "<C-j>", "<cmd>cprev<CR>zz")
vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz")
vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz")

-- Project-wide find & replace for word under cursor
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

-- Make current file executable
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

-- Quickly re-source this config
vim.keymap.set("n", "<leader><leader>", function()
    vim.cmd("so")
end)
