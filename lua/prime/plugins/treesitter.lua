return {
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()
            local ok, configs = pcall(require, "nvim-treesitter.configs")
            if not ok then return end
            configs.setup({
                -- Parsers to install automatically
                ensure_installed = {
                    "vimdoc", "javascript", "typescript", "c", "lua",
                    "rust", "jsdoc", "bash", "go", "python",
                    "markdown", "markdown_inline",
                },

                -- Install parsers synchronously on first run
                sync_install = false,

                -- Auto-install missing parsers when opening a file
                auto_install = true,

                -- Enable syntax highlighting powered by tree-sitter
                highlight = {
                    enable = true,
                    -- Disable for files larger than 100 KB (performance)
                    disable = function(_, buf)
                        local max_filesize = 100 * 1024
                        local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
                        if ok and stats and stats.size > max_filesize then
                            return true
                        end
                    end,
                    -- Use tree-sitter highlight instead of Vim's legacy regex
                    additional_vim_regex_highlighting = { "markdown" },
                },

                -- Auto-indent using tree-sitter
                indent = { enable = true },
            })
        end,
    },

    -- Show the current function/class context at the top of the window
    {
        "nvim-treesitter/nvim-treesitter-context",
        config = function()
            require("treesitter-context").setup({
                enable = true,
                max_lines = 3,
            })
        end,
    },
}
