return {
    "HakonHarnes/img-clip.nvim",
    ft = { "markdown", "md" },
    opts = {
        default = {
            dir_path = "assets",       -- saves images to ./assets/ relative to the md file
            file_name = "%Y-%m-%d_%H-%M-%S", -- timestamp filename
            use_absolute_path = false,
            relative_to_current_file = true,
        },
    },
    keys = {
        { "<leader>p", "<cmd>PasteImage<cr>", desc = "Paste image from clipboard" },
    },
}
