# Keymap Rusty Cheat Sheet

Leader is `<Space>` (LazyVim default). Below are the keymaps set in this config (many replace LazyVim defaults).

## Files, Buffers & Windows
- `<leader>e`: Toggle Neo-tree file explorer in the current working directory.
- `<leader>pv`: Open netrw (`:Ex`).
- `<leader>bd`: Delete current buffer; `<leader>bo`: Delete all other buffers (Snacks).
- `<leader>cR`: Rename current file (Snacks).
- `<Tab>` / `<S-Tab>`: Cycle next/previous tab (bufferline).
- `<leader>u`: Toggle undo tree.
- `<leader>z` / `<leader>Z`: Toggle Snacks zen mode / zoomed window.
- `<leader>.` / `<leader>S`: Open / pick Snacks scratch buffer.

## Formatting, Linting & Diagnostics
- `<leader>f`: Format current buffer (Conform).
- `<leader>tf`: Toggle autoformat for the current buffer.
- `<leader>l`: Run linters on the current file.
- `<leader>xx`: Trouble diagnostics; `<leader>xX`: Buffer-only diagnostics.
- `<leader>xL` / `<leader>xQ`: Trouble location list / quickfix list.
- `<leader>cs`: Trouble symbols; `<leader>cl`: Trouble LSP definitions/refs sidebar.

## Search & Pickers
- Telescope: `<leader>sf` files (project root), `<leader>sF` files (LSP/package root), `<leader>sh` help, `<leader>sw` word under cursor, `<leader>sg` live grep (root), `<leader>sG` live grep (package root), `<leader>sd` diagnostics.
- Snacks pickers: `<leader>ff` files, `<leader>fg` git files, `<leader>fr` recent files, `<leader>gc` git log, `<leader>gs` git status, `<leader>sb` buffer lines, `<leader>sB` grep open buffers, `<leader>sg` project grep, `<leader>sw` word/visual selection.
- Notifications (Snacks): `<leader>n` history; `<leader>un` dismiss all.

## Navigation & Motion
- Visual `J` / `K`: Move selected block down/up and keep selection.
- Flash: `s` jump, `S` Treesitter jump, `r` operator-pending remote jump, `R` Treesitter search, `<C-s>` toggle in command-line.
- Harpoon: `<leader>a` add file, `<C-e>` quick menu, `<C-1>`–`<C-4>` go to slots 1–4, `<leader>1`–`<leader>8` go to slots 1–8, `<leader>fa` previous mark, `<leader>af` next mark, `<leader>ch` clear marks.
- Sticky notes (fusen): `me` add/edit mark, `mc` clear mark on line, `mC` clear buffer marks, `mD` clear all marks, `mn`/`mp` next/previous mark, `ml` list marks in quickfix; Telescope mark picker delete with `<C-d>` (insert/normal).
- Word references: `]]` / `[[` jump to next/previous reference (normal/terminal).
- Terminal: `<C-/>` (or `<C-_>`) toggle Snacks terminal.

## Git & Hunks
- Gitsigns navigation: `]c` / `[c` next/previous hunk.
- Stage/reset: `<leader>hs` / `<leader>hr` (visual variants too), `<leader>hS` stage buffer, `<leader>hu` undo stage, `<leader>hR` reset buffer.
- Inspect: `<leader>hp` preview hunk, `<leader>hb` blame line (full), `<leader>tb` toggle blame column.
- Diff: `<leader>hd` diff this buffer, `<leader>hD` diff against last commit, `<leader>td` toggle deleted lines.
- Text object: `ih` (operator/visual) select current hunk.
- Snacks git helpers: `<leader>gB` open in browser, `<leader>gb` blame line popup, `<leader>gf` Lazygit file history, `<leader>gg` Lazygit, `<leader>gl` Lazygit log, `<leader>gs` status picker, `<leader>gc` git log picker.

## Comments, Surround, AI
- Comment.nvim: `gc` toggle comment (visual/normal), `gcc` line comment, `gb` block comment (visual/normal), `gbc` block comment line.
- Mini.surround: `gsa` add, `gsd` delete, `gsf`/`gsF` find right/left, `gsh` highlight, `gsr` replace, `gsn` update n_lines (suffixes `l`/`n` for last/next).
- Copilot: insert `<S-Tab>` accept suggestion (with newline), `<C-n>` dismiss suggestion.

## LSP & Symbols (Snacks-driven)
- `gd`: Definitions picker; `gr`: References; `gI`: Implementations; `gy`: Type definitions.
- `<leader>ss`: Workspace symbols picker.

## Debugging (DAP)
- Breakpoints: `<leader>db` toggle, `<leader>dB` conditional.
- Execution: `<leader>dc` continue, `<leader>dC` run to cursor, `<leader>ds` step over, `<leader>di` step into, `<leader>do` step out, `<leader>dr` restart, `<leader>dt` terminate.
- UI: `<leader>du` toggle DAP UI, `<leader>de` eval (visual supports selection), `<leader>dv` toggle virtual text.
- Function keys: `<F5>` continue/start, `<S-F5>` restart, `<C-F5>` stop, `<F9>` toggle breakpoint, `<F10>` step over, `<F11>` step into, `<S-F11>` step out.
- Go buffers: `<leader>td` debug test, `<leader>tD` debug last test.

## Language Tooling
- Rust buffers: `<leader>rr` runnables, `<leader>rd` debuggables, `<leader>rt` tests, `<leader>rm` expand macro, `<leader>rD` explain diagnostic, `<leader>ro` open docs, `<leader>rc` open Cargo.toml, `<leader>rb` cargo build, `<leader>rR` cargo run, `<leader>rB` cargo build --release (Cargo output → quickfix).

## Treesitter Selection & Movement
- Incremental selection: `<C-space>` start/expand, `<bs>` shrink.
- Textobject selects: assignments `a=` / `i=` / `l=` / `r=`, parameters `aa`/`ia`, conditionals `ai`/`ii`, loops `al`/`il`, calls `af`/`if`, functions `am`/`im`, classes `ac`/`ic`.
- Motions (start/end): next `]f`/`[f` call, `]m`/`[m` function def, `]c`/`[c` class, `]i`/`[i` conditional, `]l`/`[l` loop; ends `]F`/`[F`, `]M`/`[M`, `]C`/`[C`, `]I`/`[I`, `]L`/`[L`; scopes `]s`, folds `]z`.

## Options Toggles (Snacks)
- `<leader>us` spelling, `<leader>uw` wrap, `<leader>uL` relative number, `<leader>ul` absolute number, `<leader>ud` diagnostics, `<leader>uc` conceal level, `<leader>uT` Treesitter, `<leader>ub` background (light/dark), `<leader>uh` inlay hints.

> Note: `lua/plugins/example.lua` is disabled, so its sample TypeScript keymaps do not load.
