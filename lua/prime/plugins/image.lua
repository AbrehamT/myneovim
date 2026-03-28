return {
    "3rd/image.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    ft = { "markdown" },
    opts = {
        backend = "kitty",
        integrations = {
            markdown = {
                enabled = true,
                clear_in_insert_mode = false,
                download_remote_images = false,
                only_render_image_at_cursor = false,
                filetypes = { "markdown" },
            },
        },
        max_width_window_percentage = 50,
        max_height_window_percentage = 40,
        tmux_show_only_in_active_window = true,
    },
}
