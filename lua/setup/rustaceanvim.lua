-- Rust: rust-analyzer comes from rustup (`rustup component add rust-analyzer rustfmt clippy`),
-- debugging uses Mason's codelldb (found by rustaceanvim on its own).

-- Keymaps only in Rust buffers. They run after the shared LSP keymaps (lua/setup/lsp_keymaps.lua),
-- so K and <leader>ca here replace the plain versions with rust-analyzer's richer ones.
local function on_attach(_, buf)
  local function map(lhs, cmd, desc, mode)
    vim.keymap.set(mode or 'n', lhs, function() vim.cmd.RustLsp(cmd) end, { buf = buf, desc = desc })
  end
  map('K', { 'hover', 'actions' }, 'Hover (with actions)')
  map('<leader>ca', 'codeAction', 'Code action', { 'n', 'v' })
  map('<leader>rr', 'runnables', 'Run…')
  map('<leader>rR', { 'runnables', bang = true }, 'Run last again')
  map('<leader>rt', 'testables', 'Test…')
  map('<leader>rT', { 'testables', bang = true }, 'Test last again')
  map('<leader>rd', 'debuggables', 'Debug…')
  map('<leader>rD', { 'debuggables', bang = true }, 'Debug last again')
  map('<leader>re', { 'explainError', 'current' }, 'Explain error (rustc --explain)')
  map('<leader>rE', { 'renderDiagnostic', 'current' }, 'Show full compiler error')
  map('<leader>rm', 'expandMacro', 'Expand macro')
  map('<leader>rc', 'openCargo', 'Open Cargo.toml')
  map('<leader>rp', 'parentModule', 'Go to parent module')
  map('<leader>ro', 'openDocs', 'Open docs.rs for item')
  map('<leader>rj', 'joinLines', 'Join lines (Rust-aware)', { 'n', 'v' })
  map('<leader>rk', { 'moveItem', 'up' }, 'Move item up')
  map('<leader>rJ', { 'moveItem', 'down' }, 'Move item down')
  map('<leader>rs', 'ssr', 'Structural search & replace', { 'n', 'v' })
  map('<leader>rf', 'flyCheck', 'Run clippy now')
  map('<leader>rw', 'reloadWorkspace', 'Reload Cargo workspace')
  map('<leader>rP', 'rebuildProcMacros', 'Rebuild proc macros')
  pcall(function() require('which-key').add { { '<leader>r', group = 'rust', buffer = buf } } end)
end

vim.g.rustaceanvim = {
  server = {
    on_attach = on_attach,
    default_settings = {
      ['rust-analyzer'] = {
        cargo = {
          allFeatures = true,
          -- Own target folder (target/rust-analyzer), so `cargo build` / `cargo run` in a terminal
          -- doesn't wait on "Blocking waiting for file lock" while rust-analyzer is checking.
          targetDir = true,
        },
        check = { command = 'clippy' },
        inlayHints = { lifetimeElisionHints = { enable = 'always' } },
      },
    },
  },
}
