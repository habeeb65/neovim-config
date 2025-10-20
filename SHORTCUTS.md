
# 🧠 Neovim Shortcuts Guide (Habeeb’s Config)

Your setup is built for backend development:
Fast file navigation, minimal UI, no mouse, all keyboard-driven.

---

## ⚙️ General Editing

| Action | Shortcut |
|--------|-----------|
| Enter normal mode | `jk` |
| Save file | `<Space> w` |
| Quit file | `<Space> q` |
| Save and quit all | `<Space> Q` |
| Quit all without saving | `<Space> X` |
| Undo / Redo | `u` / `Ctrl + r` |
| Delete current line | `dd` |
| Delete 5 lines | `5dd` |
| Visual line select | `V` then move with `j/k` |
| Delete inside braces `{}` | `di{` |
| Delete around braces `{}` | `da{` |

---

## 🪟 Splits and Buffers

| Action | Shortcut |
|--------|-----------|
| Vertical split | `:vsplit filename` or `s` inside Oil |
| Horizontal split | `:split filename` or `v` inside Oil |
| Move between splits | `Ctrl + h/j/k/l` |
| Resize splits | `Alt + h/j/k/l` |
| Next / previous buffer | `Shift + l/h` |

---

## 🗂 Oil (File Explorer)

| Action | Shortcut |
|--------|-----------|
| Open file explorer | `-` |
| Open file | `<Enter>` |
| Open in vertical split | `s` |
| Open in horizontal split | `v` |
| Go up directory | `<C-h>` |
| Quit explorer | `q` |
| Filter/search files | `/` |

> Tip: Type part of a filename after `/` to filter. Press `<Esc>` to clear.

---

## 🔍 Telescope (Search & Fuzzy Find)

| Action | Shortcut | Description |
|--------|-----------|-------------|
| Find files | `<Space> f f` | Search for filenames |
| Find hidden files | `<Space> f a` | Includes hidden & ignored files |
| Search text inside files | `<Space> f g` | Grep (live text search) |
| List open buffers | `<Space> f b` | Quick switch between open files |
| Search help docs | `<Space> f h` | Search Neovim help topics |
| In Telescope results | `Ctrl + v / Ctrl + x` | Open in split (vertical/horizontal) |
| Close Telescope | `Esc` | Dismiss search window |

---

## 💻 ToggleTerm (Integrated Terminal)

| Action | Shortcut |
|--------|-----------|
| Toggle terminal | `Ctrl + \` |
| Terminal direction | Horizontal (bottom) |
| Terminal height | ~12 lines |
| Runs in same directory as current file | ✅ |
| Go back to normal mode | `Ctrl + \` then `Ctrl + n` |

---

## 🌈 Miscellaneous

| Action | Shortcut |
|--------|-----------|
| Clear search highlights | `<Space> h` |
| Toggle terminal border style | edit in `plugins.lua` (`float_opts.border`) |
| Open Neovim config | `:e ~/.config/nvim/init.lua` |
| Reload config | `:source %` |

---

## 🚀 Daily Workflow Example

1. Open your project folder:
   ```bash
   nvim ~/projects/api/
