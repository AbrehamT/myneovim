-- Disable the default block cursor (use a thin line instead)
vim.opt.guicursor = ""

-- Absolute + relative line numbers
vim.opt.nu = true
vim.opt.relativenumber = true

-- 4-space indentation
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- No line wrapping
vim.opt.wrap = false

-- Disable swap and backup files; use persistent undo instead
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

-- Search settings
vim.opt.hlsearch = false    -- don't keep highlight after search
vim.opt.incsearch = true    -- incremental search highlight while typing

-- True color support
vim.opt.termguicolors = true

-- Keep 8 lines of context around the cursor when scrolling
vim.opt.scrolloff = 8

-- Always show sign column (prevents layout jumping)
vim.opt.signcolumn = "yes"

-- Allow '@' in filenames (useful for some file patterns)
vim.opt.isfname:append("@-@")

-- Faster update time for CursorHold events (improves LSP responsiveness)
vim.opt.updatetime = 50

-- Visual column guide at 80 characters
vim.opt.colorcolumn = "80"
