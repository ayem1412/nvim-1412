-- Tools this config uses (Mason package names). Install the missing ones with :MasonInstallAll.
-- Language servers also need their lspconfig name in lua/setup/lsp.lua to start.
local tools = {
  -- language servers
  'lua-language-server',
  'intelephense',
  'phpactor',
  'vtsls',
  'vue-language-server',
  'html-lsp',
  'css-lsp',
  'tailwindcss-language-server',
  'emmet-language-server',
  'astro-language-server',
  'twiggy-language-server',
  'json-lsp',
  'yaml-language-server',
  'tombi',
  'lemminx',
  'dockerfile-language-server',
  'jdtls', -- started by nvim-jdtls (ftplugin/java.lua)
  -- formatters
  'stylua',
  'prettierd',
  'shfmt',
  'biome', -- formatter + language server
  -- linters
  'eslint_d',
  'hadolint',
  -- debuggers / test runners
  'codelldb',
  'php-debug-adapter',
  'js-debug-adapter',
  'java-debug-adapter',
  'java-test',
  'vscode-spring-boot-tools', -- Spring Boot server (application.yml / .properties)
}

require('mason').setup { ui = { border = 'rounded' } }

-- Nothing is installed automatically. Run :MasonInstallAll to install whatever from the list is missing.
vim.api.nvim_create_user_command('MasonInstallAll', function()
  local registry = require 'mason-registry'
  registry.refresh(function()
    local started = {}
    for _, name in ipairs(tools) do
      local ok, pkg = pcall(registry.get_package, name)
      if ok and not pkg:is_installed() then
        pkg:install()
        table.insert(started, name)
      end
    end
    vim.notify(
      #started == 0 and 'Mason: everything is installed' or ('Mason: installing ' .. table.concat(started, ', '))
    )
  end)
end, { desc = 'Install the missing tools listed in lua/setup/mason.lua' })
