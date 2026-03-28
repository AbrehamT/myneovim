# Neovim Setup — Beginner Guide

This guide gets you from zero to a working Neovim setup with no prior Vim knowledge required.

---

## What even is Neovim?

Neovim is a text editor that lives entirely inside your terminal. No mouse, no menus — just your keyboard. It sounds scary at first but once it clicks, most people never go back to anything else.

---

## Step 1: Install Neovim

You need Neovim **0.9 or higher**.

```bash
# Ubuntu / Debian
sudo apt install neovim

# macOS (Homebrew)
brew install neovim

# Arch Linux
sudo pacman -S neovim

# Or grab the latest AppImage
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux64.tar.gz
tar xzf nvim-linux64.tar.gz
sudo mv nvim-linux64/bin/nvim /usr/local/bin/nvim
```

Verify it works:
```bash
nvim --version
# Should say NVIM v0.9.x or higher
```

---

## Step 2: Understand the Vim modes

Neovim is a *modal* editor — what your keys do depends on which mode you are in.

| Mode   | How to enter       | What it does                     |
|--------|--------------------|----------------------------------|
| Normal | `Esc`              | Navigate, run commands. Default. |
| Insert | `i`                | Type text like a normal editor.  |
| Visual | `v`                | Select text.                     |

**The golden rule:** Press `Esc` whenever you feel lost. It always brings you back to Normal mode.

---

## Step 3: Install the config

```bash
# Back up any existing config first
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null

# Copy this setup into the right place
cp -r /path/to/this/nvim ~/.config/nvim
```

Now open Neovim:
```bash
nvim
```

The **first time** you open it, lazy.nvim (the plugin manager) will automatically download and install every plugin. You will see a progress window. Wait for it to finish, then close and reopen Neovim.

---

## Step 4: Survive Neovim (basic commands)

### Opening and closing files

```
nvim myfile.lua        # open a file from terminal
:q                     # quit
:w                     # save
:wq                    # save and quit
:q!                    # quit WITHOUT saving (force)
```

### Moving around (Normal mode)

Do not touch the arrow keys. Use these instead — your fingers never leave the home row.

```
h   ← left
j   ↓ down
k   ↑ up
l   → right
```

### Getting into Insert mode

```
i     Insert before cursor
a     Insert after cursor (append)
o     Open new line below and insert
O     Open new line above and insert
```

Always press `Esc` to get back to Normal mode.

---

## Step 5: Your Leader key

The **leader key** is `Space`. You press it first, then another key to trigger a command.

The most important ones to start with:

| Keys            | What it does                     |
|-----------------|----------------------------------|
| `Space pv`      | Open file explorer (netrw)       |
| `Space pf`      | Find any file in the project     |
| `Space u`       | Open undo history (time machine) |
| `Space gs`      | Open Git status                  |

---

## Step 6: Open your first file

1. Open Neovim: `nvim`
2. Press `Space pv` — this opens netrw, a simple file tree
3. Move with `j` / `k`, press `Enter` on a file to open it
4. Press `i` to start typing
5. Press `Esc` then `:wq` to save and quit

---

## Step 7: What's in this config?

| Plugin          | What it does                                       |
|-----------------|----------------------------------------------------|
| lazy.nvim       | Downloads and manages all other plugins            |
| rose-pine       | Beautiful color theme (default)                    |
| telescope       | Fuzzy file finder — like Ctrl+P in VS Code         |
| harpoon         | Bookmark up to 4 files for instant switching       |
| treesitter      | Smart syntax highlighting for many languages       |
| LSP             | Language Server Protocol — autocomplete + errors   |
| undotree        | Visual history of every change ever made           |
| vim-fugitive    | Git integration inside Neovim                      |
| trouble         | Shows all errors/warnings in a panel               |
| conform         | Auto-formats code on save                          |

---

## Common beginner mistakes

- **Pressed the wrong key and the screen looks broken?** — Press `Esc` then `u` to undo.
- **Accidentally in ex mode (shows `:`)?** — Type `q` and press Enter.
- **Stuck and nothing works?** — Close the terminal and reopen. Nothing is permanently broken.
- **Changes not saving?** — You are probably in Normal mode. Press `:w` to save.

---

## Next step

Once you can open files, edit text, and save — read **README_INTERMEDIATE.md**.
