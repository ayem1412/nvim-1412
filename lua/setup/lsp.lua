-- Server settings live in after/lsp/<server>.lua (Neovim loads them by itself).
-- This file only turns servers on. Install them with :Mason or :MasonInstallAll.
--
-- Servers are listed by hand (instead of mason-lspconfig finding the installed ones) because
-- asking Mason what is installed costs ~15ms every time the first file is opened.
-- To add a server: add it to the list in lua/setup/mason.lua (:MasonInstallAll) and its lspconfig name here.

require 'setup.lsp_keymaps' -- set up before servers start

-- Shared settings for every server
vim.lsp.config('*', {
  capabilities = require('blink.cmp').get_lsp_capabilities(),
})

-- jdtls: started by nvim-jdtls (ftplugin/java.lua). rust_analyzer: started by rustaceanvim.
vim.lsp.enable {
  'lua_ls',
  'intelephense', -- PHP
  'phpactor', -- PHP (see after/lsp/phpactor.lua)
  'vtsls', -- TS / JS / React
  'vue_ls', -- Vue
  'html',
  'cssls',
  'tailwindcss',
  'emmet_language_server',
  'astro',
  'twiggy_language_server', -- Twig
  'biome', -- lint warnings in projects with biome.json
  'jsonls',
  'yamlls',
  'tombi', -- TOML
  'lemminx', -- XML (pom.xml)
  'dockerls', -- Dockerfile
}
