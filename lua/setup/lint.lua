-- Runs linters and shows their warnings like normal errors. Each one only runs when it makes sense:
--   ESLint      JS/TS/Vue files, only in projects with an ESLint config
--               (projects with biome.json already get Biome's warnings from its language server)
--   Hadolint    Dockerfiles
--   phpcs       PHP files, with the PHPCompatibility rules: flags code that breaks on newer PHP.
--               Only runs if phpcs and PHPCompatibility are installed (see README).
local lint = require 'lint'

-- Which PHP versions the code must work on: "8.0-" means 8.0 and everything after
local PHP_TARGET = '8.0-'

local eslint_configs = {
  'eslint.config.js',
  'eslint.config.mjs',
  'eslint.config.cjs',
  'eslint.config.ts',
  '.eslintrc',
  '.eslintrc.js',
  '.eslintrc.cjs',
  '.eslintrc.json',
  '.eslintrc.yml',
  '.eslintrc.yaml',
}

local function find_up(names, buf)
  local file = vim.api.nvim_buf_get_name(buf)
  if file == '' then return nil end
  return vim.fs.find(names, { upward = true, path = vim.fs.dirname(file) })[1]
end

-- phpcs from composer's global folder (where `composer global require` puts it), or from PATH
local function phpcs_path()
  local home = vim.fn.has 'win32' == 1 and vim.env.APPDATA .. '/Composer' or vim.fn.expand '~/.config/composer'
  local global = home .. '/vendor/bin/phpcs' .. (vim.fn.has 'win32' == 1 and '.bat' or '')
  if vim.uv.fs_stat(global) then return global end
  if vim.fn.executable 'phpcs' == 1 then return 'phpcs' end
end

local phpcs = phpcs_path()
if phpcs then
  lint.linters.phpcs.cmd = phpcs
  lint.linters.phpcs.args = {
    '-q',
    '--report=json',
    '--standard=PHPCompatibility',
    '--runtime-set',
    'testVersion',
    PHP_TARGET,
    function() return '--stdin-path=' .. vim.fn.expand '%:p' end,
    '-',
  }
end

local js = { javascript = true, typescript = true, javascriptreact = true, typescriptreact = true, vue = true }

local function linters_for(buf)
  local ft = vim.bo[buf].filetype
  if js[ft] then return find_up(eslint_configs, buf) and { 'eslint_d' } or {} end
  if ft == 'dockerfile' then return { 'hadolint' } end
  if ft == 'php' and phpcs then return { 'phpcs' } end
  return {}
end

local M = {}

function M.run()
  local buf = vim.api.nvim_get_current_buf()
  local names = vim.tbl_filter(function(name)
    local cmd = lint.linters[name].cmd
    if type(cmd) == 'function' then return true end
    return vim.fn.executable(cmd) == 1
  end, linters_for(buf))
  if #names > 0 then lint.try_lint(names) end
end

vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufWritePost', 'InsertLeave' }, {
  group = vim.api.nvim_create_augroup('cfg_lint', { clear = true }),
  callback = M.run,
})

-- First check: wait until the file that triggered the load has its file type set
vim.schedule(M.run)
return M
