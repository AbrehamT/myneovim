return {
    {
        "tpope/vim-fugitive",
        config = function()
            -- Open git status panel
            vim.keymap.set("n", "<leader>gs", vim.cmd.Git)

            -- Push / pull shortcuts (set inside fugitive buffer via autocmd)
            local prime_fugitive = vim.api.nvim_create_augroup("prime_fugitive", {})
            local autocmd = vim.api.nvim_create_autocmd

            autocmd("BufWinEnter", {
                group = prime_fugitive,
                pattern = "*",
                callback = function()
                    if vim.bo.ft ~= "fugitive" then return end
                    local bufnr = vim.api.nvim_get_current_buf()
                    local opts = { buffer = bufnr, remap = false }

                    -- Push
                    vim.keymap.set("n", "<leader>p", function()
                        vim.cmd.Git("push")
                    end, opts)

                    -- Pull with rebase
                    vim.keymap.set("n", "<leader>P", function()
                        vim.cmd.Git({ "pull", "--rebase" })
                    end, opts)

                    -- Push to remote and set upstream tracking
                    vim.keymap.set("n", "<leader>t", ":Git push -u origin ", opts)
                end,
            })

            -- Merge-conflict helpers (ours = left, theirs = right)
            vim.keymap.set("n", "gh", "<cmd>diffget //2<CR>")
            vim.keymap.set("n", "gu", "<cmd>diffget //3<CR>")
        end,
    },
}
