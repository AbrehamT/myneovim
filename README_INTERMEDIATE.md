# Neovim Setup — Intermediate Guide

You know the basics. Now let's make you fast.

---

## The remaps you will use every single day

### Leader key = `Space`

Everything flows from here. Train your brain to think "Space, then something" for every editor action.

### File navigation

| Keymap         | Action                                                      |
|----------------|-------------------------------------------------------------|
| `Space pv`     | Open netrw file explorer                                    |
| `Space pf`     | Telescope: find files by name (fuzzy)                       |
| `Ctrl+p`       | Telescope: find files tracked by git only                   |
| `Space ps`     | Telescope: grep — search for text across all files          |
| `Space pws`    | Telescope: grep the word currently under the cursor         |
| `Space vh`     | Telescope: browse Vim help                                  |

### Harpoon — instant file switching

Harpoon lets you "pin" up to 4 files and jump between them instantly.

```
Space a         Add current file to the list
Ctrl+e          Open the harpoon quick menu (edit the list)
Ctrl+h          Jump to file 1
Ctrl+t          Jump to file 2
Ctrl+n          Jump to file 3
Ctrl+s          Jump to file 4
```

**The workflow:** Open your 3-4 most used files in a project, add them with `Space a`, then teleport between them with `Ctrl+h/t/n/s` — no fuzzy search needed.

### Editing movements

| Keymap              | What it does                                                    |
|---------------------|-----------------------------------------------------------------|
| `J` / `K` (visual)  | Move selected lines up or down (stays selected, re-indents)     |
| `J` (normal)        | Join line below to current line, cursor stays put               |
| `Ctrl+d`            | Scroll half-page down, cursor centered on screen                |
| `Ctrl+u`            | Scroll half-page up, cursor centered on screen                  |
| `n` / `N`           | Jump to next/prev search match, always centered                 |

The centering on `Ctrl+d/u` and `n/N` is intentional — your eyes always know where to look.

### Clipboard and registers

Vim has multiple clipboards called "registers." These remaps fix common frustrations:

| Keymap           | What it does                                                    |
|------------------|-----------------------------------------------------------------|
| `Space y`        | Yank (copy) to the **system** clipboard — paste anywhere        |
| `Space Y`        | Yank current line to system clipboard                           |
| `Space d`        | Delete to the **void** register — doesn't overwrite clipboard   |
| `Space p` (visual)| Paste over selection without losing what you copied             |

**Why this matters:** In vanilla Vim, if you copy `foo`, go to a word `bar`, delete it, then try to paste `foo` — you have lost `foo` because the delete overwrote it. `Space d` and `Space p` prevent this.

### Undo tree

```
Space u         Toggle undotree panel
```

Neovim tracks every single change, including changes you undid. Undotree makes this history visual. You can go back to any point in time, even after saving.

### Git with vim-fugitive

```
Space gs        Open git status panel
```

Inside the fugitive panel:
```
s               Stage file under cursor
u               Unstage file
cc              Commit (opens a buffer to write the message)
Space p         Push to remote
Space P         Pull --rebase
gh              Accept "ours" in a merge conflict
gu              Accept "theirs" in a merge conflict
```

### Useful misc remaps

| Keymap       | What it does                                                   |
|--------------|----------------------------------------------------------------|
| `Space s`    | Replace every occurrence of the word under cursor (project-wide)|
| `Space x`    | Make current file executable (`chmod +x`)                      |
| `Q`          | Disabled — Q accidentally entering ex-mode is a trap           |
| `Space <>`   | Re-source the current Lua config file                          |

---

## Understanding the editor settings

These are set in `lua/prime/set.lua`. Here is why each one exists:

```lua
vim.opt.relativenumber = true
```
Shows line numbers relative to the cursor. Instead of knowing a line is "line 247" you know it is "8 lines up." This makes motions like `8k` (go up 8 lines) or `8dd` (delete 8 lines) trivial.

```lua
vim.opt.scrolloff = 8
```
Always keeps 8 lines of context above/below the cursor. You never work at the very edge of the screen.

```lua
vim.opt.colorcolumn = "80"
```
A vertical line at column 80. It is a soft reminder that long lines hurt readability.

```lua
vim.opt.undofile = true
vim.opt.swapfile = false
vim.opt.backup = false
```
Persistent undo (survives closing Neovim) but no swap/backup files (those are annoying and redundant with git).

```lua
vim.opt.updatetime = 50
```
How quickly Neovim triggers `CursorHold` events. Set to 50ms instead of the default 4000ms — makes LSP diagnostics appear almost instantly.

---

## Treesitter — why syntax highlighting actually matters

Regular Vim syntax highlighting uses regex. Treesitter parses your code into a real AST (abstract syntax tree) and highlights based on actual code structure. The difference is dramatic for nested code.

Treesitter also powers:
- **Correct indentation** when you press `=` to auto-indent
- **Incremental selection** (`:TSPlayground`)
- The **treesitter-context** plugin, which pins the current function/class name at the top of the window so you never lose track of where you are in deep code

---

## LSP — Language Server Protocol

LSP makes Neovim behave like an IDE. A "language server" is a separate process that understands your code (for a specific language) and communicates with your editor.

**Mason** automatically installs and manages language servers for you.

### LSP keybindings (active when your cursor is on code with an LSP)

| Keymap        | Action                                          |
|---------------|-------------------------------------------------|
| `gd`          | Go to definition                                |
| `gD`          | Go to declaration                               |
| `gi`          | Go to implementation                            |
| `gr`          | Show all references (in Telescope)              |
| `K`           | Show hover documentation                        |
| `Ctrl+k`      | Show function signature help                    |
| `Space vca`   | Code actions (fix, import, extract function...) |
| `Space vrn`   | Rename symbol everywhere                        |
| `Space vd`    | Show diagnostic float for current line          |
| `[d` / `]d`   | Jump to previous / next diagnostic              |

### Autocompletion

The completion menu appears automatically. Navigate it:
```
Ctrl+n      Next item
Ctrl+p      Previous item
Ctrl+y      Confirm / accept the selection
Ctrl+Space  Manually trigger completion
```

---

## Trouble — project-wide diagnostics

```
Space tt        Toggle trouble panel
[t / ]t         Navigate through trouble items
```

Shows all LSP errors and warnings in a panel at the bottom. Much better than jumping file-to-file when you have 30 type errors.

---

## Auto-formatting with Conform

`lua/prime/plugins/conform.lua` configures formatters per language and runs them on save. You need the formatters installed on your system:

```bash
# Some common ones
npm install -g prettier          # JS/TS/HTML/CSS/JSON
cargo install stylua             # Lua
go install golang.org/x/tools/cmd/gofmt@latest  # Go (ships with Go)
pip install black isort          # Python
```

Manual format: `Space f`

---

## Next step

Once you are flying around files, using the LSP, and not thinking about keybindings — read **README_PRO.md**.
