-- Linters: ESLint (JS/TS/Vue), Hadolint (Dockerfile), PHPCompatibility (PHP 8 migration). See lua/setup/lint.lua
return {
  'mfussenegger/nvim-lint',
  event = { 'BufReadPost', 'BufNewFile', 'BufWritePost' },
  config = function() require 'setup.lint' end,
  keys = {
    { '<leader>cL', function() require('setup.lint').run() end, desc = 'Lint now' },
  },
}
