# ⚙️ VIM MOTIONS — MASTER REFERENCE

Use this list like a quick lookup — not for memorizing, but for when you notice:  
> “This edit feels slow… maybe Vim has a faster way.”

---

## 🧭 Basic Movement (line + word)

| Motion | Action |
|---------|--------|
| `h` / `l` | left / right |
| `j` / `k` | down / up |
| `w` | next word |
| `b` | previous word |
| `e` | end of word |
| `0` | start of line |
| `^` | first non-blank char |
| `$` | end of line |
| `gg` | top of file |
| `G` | bottom of file |
| `ngg` / `nG` | jump to line n |
| `%` | match brackets `()[]{}` |

---

## 📜 Screen Navigation

| Motion | Action |
|---------|--------|
| `Ctrl + u` | half-page up |
| `Ctrl + d` | half-page down |
| `Ctrl + b` | full page up |
| `Ctrl + f` | full page down |
| `zz` | center cursor line |
| `zt` / `zb` | move cursor to top/bottom |

---

## 🔍 Searching & Finding

| Motion | Action |
|---------|--------|
| `/text` | search forward |
| `?text` | search backward |
| `n` / `N` | next / previous match |
| `*` / `#` | search word under cursor |
| `f<char>` / `F<char>` | find char fwd / back |
| `t<char>` / `T<char>` | till before char fwd / back |
| `;` / `,` | repeat last f/t/T motion |

---

## ✂️ Editing (operators + motions)

| Operator | Meaning |
|-----------|----------|
| `d` | delete |
| `c` | change |
| `y` | yank (copy) |
| `>` / `<` | indent / unindent |
| `=` | auto-indent |
| `g~`, `gu`, `gU` | toggle / lower / upper case |

Examples:  
- `dw` → delete word  
- `d$` → delete to end of line  
- `y2j` → copy current + 2 lines below  
- `caw` → change around word  

---

## 🧱 Text Objects

| Object | Meaning |
|---------|----------|
| `w` | word |
| `p` | paragraph |
| `'` / `"` | quotes |
| `(` `)` `{` `}` `[` `]` | pairs |
| `<` `>` | angle brackets |
| `t` | HTML/XML tag |

Examples:  
- `di"` → delete inside quotes  
- `ci{` → change inside braces  
- `da(` → delete around parentheses  

---

## 🪶 Visual Modes

| Mode | Key | Description |
|------|-----|--------------|
| Character | `v` | select characters |
| Line | `V` | select lines |
| Block | `Ctrl + v` | column/block select |

Actions:  
- `V` → select line, `>` → indent  
- `Ctrl + v` + `j` → select lines vertically  
- `$p` → paste end of lines (multi-line insert)

---

## 📋 Copy / Paste / Undo

| Command | Action |
|----------|--------|
| `yy` | yank (copy) line |
| `p` / `P` | paste after / before |
| `dd` | delete line |
| `u` | undo |
| `Ctrl + r` | redo |
| `.` | repeat last change |

---

## 🧩 Marks & Jumps

| Command | Action |
|----------|--------|
| `m[a-z]` | set mark |
| `'a` / `` `a`` | jump to mark |
| `Ctrl + o` / `Ctrl + i` | jump backward / forward |
| `''` | jump to previous line |

---

## 🧰 Buffers, Windows, Tabs

| Command | Action |
|----------|--------|
| `:bn` / `:bp` | next / prev buffer |
| `:bd` | close buffer |
| `Ctrl + w w` | cycle windows |
| `Ctrl + w h/j/k/l` | move between splits |
| `:tabnew` | new tab |
| `gt` / `gT` | next / prev tab |

---

## 🔥 Power Motions

| Motion | Action |
|---------|--------|
| `}` / `{` | next / prev block or paragraph |
| `]]` / `[[` | next / prev function |
| `:%s/old/new/g` | replace everywhere |
| `:g/pattern/normal command` | run cmd on matching lines |

Example:  
`:%s/foo/bar/g` → replace “foo” with “bar”  
`:g/print/normal dd` → delete all lines with “print”

---

## 🧠 Registers & Clipboard

| Command | Action |
|----------|--------|
| `"a` | use register a |
| `"ayw` | yank word to register a |
| `"ap` | paste register a |
| `"+y` / `"+p` | system clipboard yank / paste |

---

## 🪄 Macros (automate actions)

| Command | Action |
|----------|--------|
| `qa` | start recording macro a |
| *(do edits)* |
| `q` | stop recording |
| `@a` | run macro |
| `@@` | repeat last macro |
| `10@a` | run macro 10 times |

---

## ⚙️ Code Editing Tricks

| Command | Action |
|----------|--------|
| `==` | auto-indent line |
| `=%` | re-indent matching braces |
| `gf` | open file under cursor |
| `K` | show help for word |
| `gq` | reflow paragraph |

---

## 🧩 Common Combos (cheat)

| Command | Effect |
|----------|--------|
| `y}` | yank until next paragraph |
| `d}` | delete until next block |
| `c}` | change until next block |
| `y/def<CR>` | yank until next “def” |
| `dt)` | delete until `)` |
| `gUw` | uppercase word |
| `:%y+` | copy whole file to system clipboard |

---

## 🧘 Daily Use Tips
- `.` repeats the last change (use this *everywhere*).  
- `Ctrl + v` is for column editing — try it for aligning imports.  
- Use `/` and `n` to jump to variables quickly.  
- Record macros for repetitive refactors.  
- Remember the formula: **verb + motion** (e.g., `daw`, `ci{`, `y}`).

---

⭐ *Speed comes naturally when your fingers trust the motions.  
You don’t need to memorize — you just need this file handy.*

