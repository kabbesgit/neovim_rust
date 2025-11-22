# Keymap Cheatsheet

Leader is `<Space>` (LazyVim default). This list covers the extra keymaps defined in this config in addition to the stock LazyVim mappings.

## Global
- Normal `<leader>pv`: Open netrw (`:Ex`).

## Visual Mode
- `J`: Move selected block down one line and reselect.
- `K`: Move selected block up one line and reselect.

## Tabs (bufferline.nvim)
- Normal `<Tab>`: Cycle to the next tab.
- Normal `<S-Tab>`: Cycle to the previous tab.

## Rust Buffers (rustaceanvim)
- Normal `<leader>rr`: Rust runnables picker (`RustLsp runnables`).
- Normal `<leader>rd`: Rust debuggables picker (`RustLsp debuggables`).
- Normal `<leader>rt`: Rust testables picker (`RustLsp testables`).
- Normal `<leader>rm`: Expand macro under cursor (`RustLsp expandMacro`).
- Normal `<leader>rD`: Render and explain diagnostic (`RustLsp renderDiagnostic`).
- Normal `<leader>ro`: Open Rust docs for symbol (`RustLsp openDocs`).
- Normal `<leader>rc`: Open `Cargo.toml` (`RustLsp openCargo`).
- Normal `<leader>rb`: Build with Cargo (`cargo build` → results in quickfix window).
- Normal `<leader>rR`: Run with Cargo (`cargo run` → output to quickfix window).
- Normal `<leader>rB`: Release build with Cargo (`cargo build --release` → output to quickfix window).

> Note: `lua/plugins/example.lua` is disabled via `if true then return {} end`, so its sample TypeScript keymaps do not load.
