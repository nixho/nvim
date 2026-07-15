# Nixho's Neovim Shortcuts

> `<leader>` = <kbd>Space</kbd>

---

## General

| Key | Action |
|-----|--------|
| `<leader> w` | Save file |
| `<leader> q` | Quit |
| `<leader> x` | Save and quit |
| `<leader> nh` | Clear search highlights |

## Window Navigation

| Key | Action |
|-----|--------|
| `<C-h>` | Go to left window |
| `<C-j>` | Go to lower window |
| `<C-k>` | Go to upper window |
| `<C-l>` | Go to right window |
| `<C-Up>` | Increase window height |
| `<C-Down>` | Decrease window height |
| `<C-Left>` | Decrease window width |
| `<C-Right>` | Increase window width |

## Buffers

| Key | Action |
|-----|--------|
| `<A-h>` | Previous buffer |
| `<A-l>` | Next buffer |
| `<leader> bd` | Delete buffer |

## Moving Lines

| Key | Mode | Action |
|-----|------|--------|
| `<A-j>` | Normal | Move line down |
| `<A-k>` | Normal | Move line up |
| `J` | Visual | Move selection down |
| `K` | Visual | Move selection up |

## Indentation

| Key | Action |
|-----|--------|
| `<leader> si` | Cycle indent: 2sp → 4sp → tabs |
| `<` (visual) | Indent left (stays selected) |
| `>` (visual) | Indent right (stays selected) |

---

## File Explorer

| Key | Action |
|-----|--------|
| `<leader> e` | Toggle NvimTree |

## Telescope (Fuzzy Finder)

| Key | Action |
|-----|--------|
| `<leader> ff` | Find files |
| `<leader> fg` | Live grep (search in files) |
| `<leader> fb` | Find buffers |
| `<leader> fw` | Grep word under cursor |
| `<leader> fh` | Help tags |
| `<leader> ft` | Find TODO/FIXME comments |

---

## LSP

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gi` | Go to implementation |
| `gr` | Find references |
| `K` | Hover (show docs) |
| `<C-k>` | Signature help |
| `<leader> D` | Type definition |
| `<leader> ca` | Code action |
| `<leader> rn` | Rename symbol |
| `<leader> f` | Format buffer |
| `<leader> wa` | Add workspace folder |
| `<leader> wr` | Remove workspace folder |
| `<leader> wl` | List workspace folders |

## Diagnostics / Trouble

| Key | Action |
|-----|--------|
| `<leader> xx` | Toggle diagnostics list |
| `<leader> xw` | Diagnostics for current buffer |
| `<leader> xs` | Document symbols |
| `<leader> xq` | Quickfix list |

---

## Completion (nvim-cmp)

| Key | Action |
|-----|--------|
| `<C-Space>` | Trigger completion |
| `<Tab>` | Next item / expand snippet |
| `<S-Tab>` | Previous item / jump snippet |
| `<CR>` | Confirm selection |
| `<C-e>` | Abort completion |
| `<C-b>` | Scroll docs up |
| `<C-f>` | Scroll docs down |

## Tree-sitter (Incremental Selection)

| Key | Action |
|-----|--------|
| `gnn` | Start selection at node |
| `grn` | Expand selection to next node |
| `grc` | Expand selection to scope |
| `grm` | Shrink selection |

## GitHub Copilot

| Key | Mode | Action |
|-----|------|--------|
| `<M-Tab>` | Insert | Accept suggestion |
| `<M-]>` | Insert | Next suggestion |
| `<M-[>` | Insert | Previous suggestion |
| `<C-ñ>` | Insert | Dismiss suggestion |

---

## Nvim-surround

| Key | Action |
|-----|--------|
| `cs"'` | Change `"text"` → `'text'` |
| `ds"` | Delete surrounding `"` → `text` |
| `ysiw]` | Wrap word with `[text]` |
| `yss)` | Wrap whole line with `(text)` |

## Comment.nvim

| Key | Mode | Action |
|-----|------|--------|
| `gcc` | Normal | Toggle comment on current line |
| `gc` | Visual | Toggle comment on selection |

## LazyGit

| Key | Action |
|-----|--------|
| `<leader> lg` | Open LazyGit |

---

## Filetype & Syntax

| Key | Action |
|-----|--------|
| `<leader> st` | Switch filetype (Telescope picker) |
| `:set ft=javascript` | Set filetype manually |

## Dashboard (Alpha)

| Key | Action |
|-----|--------|
| `f` | Find file |
| `r` | Recent files |
| `e` | New file |
| `s` | Open config |
| `q` | Quit |
