# Neovim Setup — Pro Guide

At this level you stop learning keybindings and start thinking about *how the editor works* — so you can extend, debug, and bend it to your exact workflow.

---

## How this config is structured

```
~/.config/nvim/
├── init.lua                    ← entry point; just: require("prime")
└── lua/
    └── prime/
        ├── init.lua            ← load order: set → remap → lazy_init, autocmds
        ├── set.lua             ← vim.opt settings
        ├── remap.lua           ← global keymaps (no plugin deps)
        ├── lazy_init.lua       ← bootstrap + configure lazy.nvim
        └── plugins/
            ├── init.lua        ← catch-all for small/inline plugins
            ├── colors.lua
            ├── telescope.lua
            ├── treesitter.lua
            ├── harpoon.lua
            ├── undotree.lua
            ├── fugitive.lua
            ├── lsp.lua         ← mason + lspconfig + cmp + fidget
            ├── conform.lua
            └── trouble.lua
```

**Why `init.lua` at root just calls `require("prime")`:** Keeps the entry point clean. Everything real lives under `lua/prime/`. This is a convention that prevents root-level clutter as configs grow.

**Why plugin-specific remaps live inside each plugin's config function:** Keeps keymap definitions next to the plugin they depend on. A keymap that calls `require("telescope.builtin")` belongs in `telescope.lua`, not `remap.lua`. `remap.lua` only holds maps that have zero plugin dependencies.

---

## lazy.nvim internals worth knowing

lazy.nvim only loads plugins when they are actually needed. This is called *lazy loading* and it is why startup is fast.

Key lazy loading triggers:
```lua
event = "BufWritePre"   -- load on first buffer write
cmd = "ConformInfo"     -- load when this command is run
keys = { "<leader>x" }  -- load when this keymap is triggered
ft = "go"               -- load for a specific filetype only
```

`conform.lua` uses `event = "BufWritePre"` — it is not loaded at startup; it is loaded the first time you save a buffer. This saves ~10ms of startup time per lazy plugin.

To inspect what lazy has loaded and why:
```
:Lazy
```

To profile startup time:
```bash
nvim --startuptime /tmp/nvim-startup.txt
cat /tmp/nvim-startup.txt | sort -k2 -n | tail -20
```

---

## The Lua runtime in Neovim

Neovim embeds LuaJIT. Everything in `vim.*` is provided by Neovim's Lua API.

Key namespaces:

| Namespace          | What it holds                                         |
|--------------------|-------------------------------------------------------|
| `vim.opt`          | Scoped option objects (like `:set` but Lua-native)    |
| `vim.g`            | Global variables (like `vim.g.mapleader`)             |
| `vim.fn`           | Call any Vimscript function                           |
| `vim.api`          | Raw Neovim API (buffer/window/autocmd manipulation)   |
| `vim.keymap.set`   | Define keymaps                                        |
| `vim.lsp`          | LSP client API                                        |
| `vim.diagnostic`   | Diagnostic API (errors/warnings)                      |
| `vim.treesitter`   | Treesitter query/parser API                           |

`vim.opt.foo = value` is equivalent to `:set foo=value` but returns an Option object you can modify with `:append`, `:prepend`, `:remove`.

---

## How LSP actually works

```
Your editor (Neovim)  ←→  LSP client (built into Neovim)  ←→  Language server process
```

1. You open a `.go` file
2. Neovim's LSP client starts `gopls` in the background
3. The client sends the file contents to `gopls` using the LSP protocol (JSON-RPC over stdio)
4. `gopls` responds with diagnostics, completions, definitions, etc.
5. Neovim renders those responses

**mason-lspconfig bridges mason and nvim-lspconfig.** Without it you would need to manually configure each server's path. The `handlers` table in `lsp.lua` lets you provide custom setup for specific servers while everything else gets sensible defaults.

**nvim-cmp is separate from LSP.** The autocompletion engine (cmp) can pull from multiple sources: LSP, buffer words, file paths, snippets. They are all listed in `cmp.setup({ sources = ... })`. You can add or remove sources freely.

### Diagnosing LSP issues

```
:LspInfo            -- what servers are attached to this buffer, and their status
:LspLog             -- full log of LSP communication (verbose)
:Mason              -- open the mason installer UI
:checkhealth lsp    -- neovim's built-in LSP health checker
```

If a server is not attaching, it usually means:
1. It is not installed (`Mason` → find it → `i` to install)
2. The root directory was not detected (LSP uses `rootdir` patterns like `package.json`, `go.mod`)
3. The filetype is not recognized (`:set ft?` to check)

---

## How treesitter queries work

Treesitter uses a query language (S-expression syntax) to match AST nodes. This powers highlights, indents, and injections.

To inspect the AST of your current file:
```
:InspectTree
```

To see which highlight groups are applied to the token under cursor:
```
:Inspect
```

Custom treesitter highlights go in `after/queries/<lang>/highlights.scm`. You can also inject grammars (e.g., inject Lua inside a Vimscript heredoc).

---

## Registers in depth

Vim has named registers `"a` through `"z`, plus special ones:

| Register  | Contents                                         |
|-----------|--------------------------------------------------|
| `""`      | Default (unnamed) register — last yank/delete    |
| `"+`      | System clipboard                                 |
| `"0`      | Last *yank only* (not polluted by deletes)       |
| `"_`      | Void / black hole register                       |
| `"%`      | Current filename                                 |
| `":`      | Last ex command                                  |
| `"/`      | Last search pattern                              |

The remaps `<leader>d` (`"_d`) and `<leader>p` (`"_dP`) exploit the void register and unnamed register distinction. `"_dP` means: delete selection into void, then paste from unnamed — so the clipboard survives.

View all registers:
```
:reg
```

---

## Autocommands

The `LspAttach` autocommand in `lsp.lua` is the right pattern for LSP keymaps. Instead of blindly setting `gd` globally, it only sets `gd` on buffers that actually have an LSP server attached.

```lua
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("my-lsp-attach", { clear = true }),
    callback = function(event)
        -- event.buf = buffer number with LSP attached
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = event.buf })
    end,
})
```

`clear = true` on the augroup means the group's autocmds are cleared and re-registered every time the file is sourced. Without this, reloading your config stacks duplicate autocmds.

Common useful events:
```
BufWritePre     just before saving
BufEnter        entering a buffer
LspAttach       LSP server connected to a buffer
TextYankPost    after a yank
FileType        after filetype detection
VimResized      terminal was resized
```

---

## Extending the config

### Adding a new plugin

Create `lua/prime/plugins/myplugin.lua`:
```lua
return {
    {
        "author/plugin-name",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            require("plugin-name").setup({
                -- options
            })
            vim.keymap.set("n", "<leader>mp", ...)
        end,
    },
}
```

lazy.nvim picks it up automatically because of `spec = "prime.plugins"` in `lazy_init.lua`. No need to register it anywhere else.

### Overriding a language server config

In `lsp.lua`, inside the `handlers` table:
```lua
["pyright"] = function()
    require("lspconfig").pyright.setup({
        settings = {
            python = {
                analysis = {
                    typeCheckingMode = "strict",
                },
            },
        },
    })
end,
```

### Adding a formatter

In `conform.lua`:
```lua
formatters_by_ft = {
    zig = { "zigfmt" },
    elixir = { "mix" },
}
```

### Per-project config

Neovim loads `.nvim.lua` from the project root if `exrc` is enabled:
```lua
vim.opt.exrc = true  -- add to set.lua
```

Then create `my-project/.nvim.lua`:
```lua
-- Override LSP settings for this project only
vim.lsp.buf_request(0, "workspace/executeCommand", ...)
```

---

## Debugging Lua config issues

```
:messages           -- see all recent errors
:checkhealth        -- run Neovim's health checks
:lua print(vim.inspect(vim.lsp.get_clients()))   -- inspect live LSP clients
:lua =require("lazy").stats()                    -- lazy loading stats
```

For runtime errors in your config:
```bash
nvim --clean       # start with no config to isolate issues
nvim -u NONE       # start with no config AND no plugins
```

Bisect which plugin is causing a problem: comment out half of `lazy_init.lua`'s spec, reload, repeat.

---

## Performance

- `vim.opt.updatetime = 50` — faster diagnostics but more CursorHold events. Tune if CPU usage is high.
- `vim.opt.lazyredraw = true` — (not in this config) reduces screen redraws during macros. Off by default because it causes issues with some plugins.
- Treesitter's `disable` function in `treesitter.lua` skips parsing files over 100 KB. Increase/decrease based on your hardware.
- `fidget.nvim` shows LSP progress — pure cosmetic, remove if you want to shave startup.

---

## The philosophy behind this setup (from ThePrimeagen)

1. **No distroboxes** (LazyVim, NvChad, AstroNvim). Build it yourself so you understand every line.
2. **Keyboard speed is not the bottleneck** — your *thinking* is. But reducing friction matters.
3. Harpoon over fuzzy finding for files you are actively working on. The 4 files you touch most should be one keypress away, not a search.
4. Centered scrolling (`zz`) after every jump — your brain always knows where to look on screen.
5. Never let yanks be overwritten by deletes — protect the clipboard religiously.
6. The colorcolumn at 80 is not a rule, it is a signal. If your line is longer, ask why.

---

## Going further

- `:help lua-guide` — official Neovim Lua guide, well written
- `:help lsp` — full LSP client documentation
- `:help treesitter` — treesitter API
- `https://github.com/ThePrimeagen/init.lua` — the original repo this config is based on
- `https://github.com/nanotee/nvim-lua-guide` — community Lua guide
- `https://neovim.io/doc/user/` — full reference manual
