-- This file is picked up automatically by lazy.nvim via spec = "prime.plugins".
-- You can also add one-liner plugins directly here.
return {
    -- Practice Vim motions
    "ThePrimeagen/vim-be-good",

    -- Fun: make your code rain / game of life
    "eandrju/cellular-automaton.nvim",

    -- Distraction-free writing
    {
        "folke/zen-mode.nvim",
        keys = {
            { "<leader>zz", function() require("zen-mode").setup({ window = { width = 90 } }) require("zen-mode").toggle() vim.wo.wrap = false vim.wo.number = true vim.wo.rnu = true end },
            { "<leader>zZ", function() require("zen-mode").setup({ window = { width = 80 } }) require("zen-mode").toggle() vim.wo.wrap = false vim.wo.number = false vim.wo.rnu = false end },
        },
    },
}
