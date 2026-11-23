-- Tools that are not language servers (those are listed in setup/lsp.lua).
-- Anything listed here gets installed; installed language servers start by themselves.
local tools = {
  -- formatters
  'stylua',
  'prettierd',
  'shfmt',
  'biome',
  -- linters
  'eslint_d',
  'hadolint',
  -- language servers that are not in setup/lsp.lua
  'tailwindcss-language-server',
  'phpactor',
  -- debuggers / test runners
  'codelldb',
  'php-debug-adapter',
  'js-debug-adapter',
  'java-debug-adapter',
  'java-test',
  'vscode-spring-boot-tools', -- Spring Boot server (application.yml / .properties)
}

require('mason').setup { ui = { border = 'rounded' } }

local registry = require 'mason-registry'
registry.refresh(function()
  for _, name in ipairs(tools) do
    local ok, pkg = pcall(registry.get_package, name)
    if ok and not pkg:is_installed() then pkg:install() end
  end
end)
