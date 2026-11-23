-- Run tests from the editor: JUnit (Java), Vitest / Jest (TS, Vue), cargo (Rust). See lua/setup/neotest.lua
local function nt() return require 'neotest' end

return {
  'nvim-neotest/neotest',
  dependencies = {
    'nvim-neotest/nvim-nio',
    'nvim-lua/plenary.nvim',
    'nvim-treesitter/nvim-treesitter',
    'rcasia/neotest-java',
    'marilari88/neotest-vitest',
    'nvim-neotest/neotest-jest',
    'mfussenegger/nvim-jdtls',
    'mfussenegger/nvim-dap',
  },
  config = function() require 'setup.neotest' end,
  keys = {
    { '<leader>tt', function() nt().run.run() end, desc = 'Run nearest test' },
    { '<leader>tf', function() nt().run.run(vim.fn.expand '%') end, desc = 'Run tests in file' },
    { '<leader>ta', function() nt().run.run(vim.uv.cwd()) end, desc = 'Run all tests' },
    { '<leader>tl', function() nt().run.run_last() end, desc = 'Run last test again' },
    { '<leader>td', function() nt().run.run { strategy = 'dap' } end, desc = 'Debug nearest test' },
    { '<leader>tS', function() nt().run.stop() end, desc = 'Stop tests' },
    { '<leader>ts', function() nt().summary.toggle() end, desc = 'Test list (toggle)' },
    { '<leader>to', function() nt().output.open { enter = true, auto_close = true } end, desc = 'Test output' },
    { '<leader>tO', function() nt().output_panel.toggle() end, desc = 'Test output panel (toggle)' },
    { ']T', function() nt().jump.next { status = 'failed' } end, desc = 'Next failed test' },
    { '[T', function() nt().jump.prev { status = 'failed' } end, desc = 'Prev failed test' },
  },
}
