return {
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            -- Mason: install and manage LSP servers, linters, formatters
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",

            -- Autocompletion engine + sources
            "hrsh7th/nvim-cmp",
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",

            -- Snippets
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
            "rafamadriz/friendly-snippets",

            -- LSP progress notifications
            "j-hui/fidget.nvim",
        },
        config = function()
            -- ─── Mason setup ─────────────────────────────────────────────
            require("mason").setup()
            require("mason-lspconfig").setup({
                ensure_installed = {
                    "lua_ls",
                    "rust_analyzer",
                    "gopls",
                    "ts_ls",        -- TypeScript / JavaScript
                    "pyright",      -- Python
                    "clangd",       -- C / C++
                },
                handlers = {
                    -- Default handler: use sensible defaults
                    function(server_name)
                        require("lspconfig")[server_name].setup({})
                    end,

                    -- Lua LSP: aware of neovim globals
                    ["lua_ls"] = function()
                        require("lspconfig").lua_ls.setup({
                            settings = {
                                Lua = {
                                    runtime = { version = "LuaJIT" },
                                    diagnostics = { globals = { "vim" } },
                                    workspace = {
                                        library = vim.api.nvim_get_runtime_file("", true),
                                        checkThirdParty = false,
                                    },
                                    telemetry = { enable = false },
                                },
                            },
                        })
                    end,
                },
            })

            -- ─── Completion setup ─────────────────────────────────────────
            require("luasnip.loaders.from_vscode").lazy_load()
            local cmp = require("cmp")
            local luasnip = require("luasnip")

            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                mapping = cmp.mapping.preset.insert({
                    -- Navigate completion menu
                    ["<C-p>"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Select }),
                    ["<C-n>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Select }),

                    -- Scroll documentation float
                    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-f>"] = cmp.mapping.scroll_docs(4),

                    -- Confirm selection
                    ["<C-y>"] = cmp.mapping.confirm({ select = true }),

                    -- Trigger completion manually
                    ["<C-Space>"] = cmp.mapping.complete(),
                }),
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                }, {
                    { name = "buffer" },
                    { name = "path" },
                }),
            })

            -- ─── LSP keybindings (attached on each buffer with an LSP) ────
            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("prime-lsp-attach", { clear = true }),
                callback = function(event)
                    local map = function(keys, func, desc)
                        vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
                    end

                    -- Navigation
                    map("gd", vim.lsp.buf.definition, "Go to definition")
                    map("gD", vim.lsp.buf.declaration, "Go to declaration")
                    map("gi", vim.lsp.buf.implementation, "Go to implementation")
                    map("gr", require("telescope.builtin").lsp_references, "Go to references")

                    -- Documentation
                    map("K", vim.lsp.buf.hover, "Hover documentation")
                    map("<C-k>", vim.lsp.buf.signature_help, "Signature help")

                    -- Workspace
                    map("<leader>vws", vim.lsp.buf.workspace_symbol, "Workspace symbols")

                    -- Diagnostics
                    map("<leader>vd", vim.diagnostic.open_float, "Show diagnostic")
                    map("[d", vim.diagnostic.goto_prev, "Previous diagnostic")
                    map("]d", vim.diagnostic.goto_next, "Next diagnostic")

                    -- Actions
                    map("<leader>vca", vim.lsp.buf.code_action, "Code action")
                    map("<leader>vrr", vim.lsp.buf.references, "References")
                    map("<leader>vrn", vim.lsp.buf.rename, "Rename symbol")
                end,
            })

            -- ─── Fidget (LSP progress UI) ─────────────────────────────────
            require("fidget").setup({})
        end,
    },
}
