return {
    {
        "stevearc/conform.nvim",
        event = { "BufWritePre" },
        cmd = { "ConformInfo" },
        config = function()
            require("conform").setup({
                formatters_by_ft = {
                    lua        = { "stylua" },
                    go         = { "gofmt" },
                    rust       = { "rustfmt" },
                    javascript = { "prettier" },
                    typescript = { "prettier" },
                    jsx        = { "prettier" },
                    tsx        = { "prettier" },
                    json       = { "prettier" },
                    html       = { "prettier" },
                    css        = { "prettier" },
                    markdown   = { "prettier" },
                    c          = { "clang_format" },
                    cpp        = { "clang_format" },
                    python     = { "isort", "black" },
                },
                format_on_save = {
                    timeout_ms = 5000,
                    lsp_fallback = true,
                },
            })

            -- Manual format
            vim.keymap.set({ "n", "v" }, "<leader>f", function()
                require("conform").format({ async = true, lsp_fallback = true })
            end, { desc = "Format buffer" })
        end,
    },
}
