-- Make luarocks packages (e.g. magick) available to Neovim
package.path = package.path .. ";/usr/local/share/lua/5.1/?.lua;/usr/local/share/lua/5.1/?/init.lua"
package.cpath = package.cpath .. ";/usr/local/lib/lua/5.1/?.so"

require("prime.set")
require("prime.remap")
require("prime.lazy_init")

-- Highlight yanked text briefly
vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking text",
    group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
    callback = function()
        vim.highlight.on_yank({ timeout = 40 })
    end,
})
