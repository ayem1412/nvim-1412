-- Cargo.toml: crate name / version / feature completion, latest-version hints at the end of each
-- line, and keys to upgrade crates. Runs as a small built-in language server, so completion shows
-- up in blink and hover (K) / code actions (<leader>ca) work like in any other file.
local function crates() return require 'crates' end

return {
  'saecki/crates.nvim',
  event = { 'BufRead Cargo.toml' },
  opts = {
    lsp = { enabled = true, actions = true, completion = true, hover = true },
    completion = { crates = { enabled = true } }, -- also complete crate names (searches crates.io)
  },
  config = function(_, opts)
    require('crates').setup(opts)
    vim.api.nvim_create_autocmd('BufEnter', {
      group = vim.api.nvim_create_augroup('cfg_crates', { clear = true }),
      pattern = 'Cargo.toml',
      callback = function(ev)
        if vim.b[ev.buf].crates_keys then return end
        vim.b[ev.buf].crates_keys = true
        local function map(lhs, rhs, desc, mode) vim.keymap.set(mode or 'n', lhs, rhs, { buf = ev.buf, desc = desc }) end
        map('<leader>rv', function() crates().show_versions_popup() end, 'Crate versions')
        map('<leader>rF', function() crates().show_features_popup() end, 'Crate features')
        map('<leader>rd', function() crates().show_dependencies_popup() end, 'Crate dependencies')
        map('<leader>ru', function() crates().upgrade_crate() end, 'Upgrade crate', { 'n', 'v' })
        map('<leader>rU', function() crates().upgrade_all_crates() end, 'Upgrade all crates')
        map('<leader>ro', function() crates().open_documentation() end, 'Open docs.rs')
        map('<leader>rh', function() crates().open_homepage() end, 'Open homepage')
        map('<leader>rc', function() crates().open_crates_io() end, 'Open crates.io')
        pcall(function() require('which-key').add { { '<leader>r', group = 'crates', buffer = ev.buf } } end)
      end,
    })
    vim.api.nvim_exec_autocmds('BufEnter', { group = 'cfg_crates', pattern = 'Cargo.toml' })
  end,
}
