return {
    {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
    },
    {
        "nvim-telescope/telescope.nvim",
        branch = "0.1.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-telescope/telescope-fzf-native.nvim",
        },
        config = function()
            local telescope = require("telescope")
            local builtin = require("telescope.builtin")

            telescope.setup({
                defaults = {
                    sorting_strategy = "ascending",
                    layout_config = {
                        prompt_position = "top",
                    },
                    -- fzf-style: space = AND, ' = exact, ^ = prefix, $ = suffix, ! = negate
                    -- e.g. "foo bar" matches files with both "foo" and "bar"
                },
                extensions = {
                    fzf = {
                        fuzzy = true,
                        override_generic_sorter = true,
                        override_file_sorter = true,
                        case_mode = "smart_case",
                    },
                },
            })

            telescope.load_extension("fzf")

            -- Patch telescope's treesitter highlighter to work with nvim-treesitter v2
            -- (ft_to_lang and configs.is_enabled were removed from the nvim-treesitter API)
            local preview_utils = require("telescope.previewers.utils")
            preview_utils.ts_highlighter = function(bufnr, ft)
                local lang = vim.treesitter.language.get_lang(ft) or ft
                local ok, parser = pcall(vim.treesitter.get_parser, bufnr, lang)
                if not ok or not parser then return false end
                vim.treesitter.highlighter.new(parser)
                return true
            end

            -- Find any file in the project
            vim.keymap.set("n", "<leader>pf", builtin.find_files, {})

            -- Find files tracked by git only
            vim.keymap.set("n", "<C-p>", builtin.git_files, {})

            -- Live grep for a specific word under cursor
            vim.keymap.set("n", "<leader>pws", function()
                local word = vim.fn.expand("<cword>")
                builtin.grep_string({ search = word })
            end)

            -- Live grep for WORD (whitespace-separated token) under cursor
            vim.keymap.set("n", "<leader>pWs", function()
                local word = vim.fn.expand("<cWORD>")
                builtin.grep_string({ search = word })
            end)

            -- Prompt for a search string, then grep
            vim.keymap.set("n", "<leader>ps", function()
                builtin.grep_string({ search = vim.fn.input("Grep > ") })
            end)

            -- Browse Vim's built-in help
            vim.keymap.set("n", "<leader>vh", builtin.help_tags, {})
        end,
    },
}
