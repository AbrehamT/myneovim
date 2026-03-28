-- Helper that applies a colorscheme and makes the background transparent
local function ColorMyPencils(color)
    color = color or "rose-pine"
    vim.cmd.colorscheme(color)
    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

return {
    {
        "rose-pine/neovim",
        name = "rose-pine",
        config = function()
            require("rose-pine").setup({ disable_background = true })
            ColorMyPencils()
        end,
    },

    {
        "folke/tokyonight.nvim",
        config = function()
            require("tokyonight").setup({ style = "night", transparent = true })
        end,
    },

    {
        "morhetz/gruvbox",
        config = function()
            vim.g.gruvbox_transparent_bg = 1
        end,
    },
}
