-- Phpactor: only for rename and refactoring code actions (free; intelephense charges for these).
-- Everything else (completion, hover, go to definition, errors) stays with intelephense, so
-- nothing shows up twice. Needs PHP 8.1+ on your PATH; if it isn't there, Phpactor just doesn't start.

local php_ok -- checked once per Neovim session

local function has_php81()
  if php_ok == nil then
    php_ok = false
    if vim.fn.executable 'php' == 1 then
      local out = vim.system({ 'php', '-r', 'echo PHP_VERSION_ID;' }, { text = true }):wait()
      php_ok = out.code == 0 and (tonumber(out.stdout) or 0) >= 80100
    end
  end
  return php_ok
end

return {
  root_dir = function(bufnr, on_dir)
    if not has_php81() then return end
    local root = vim.fs.root(bufnr, { '.php-version', 'composer.json', '.git', '.phpactor.json' })
    on_dir(root or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
  end,
  init_options = {
    ['language_server.diagnostics_on_update'] = false,
    ['language_server.diagnostics_on_save'] = false,
    ['language_server.diagnostics_on_open'] = false,
    ['language_server.enable_trust_check'] = false,
    ['language_server_phpstan.enabled'] = false,
    ['language_server_worse_reflection.inlay_hints.enable'] = false,
  },
  on_init = function(client)
    local caps = client.server_capabilities
    caps.completionProvider = nil
    caps.signatureHelpProvider = nil
    caps.hoverProvider = false
    caps.definitionProvider = false
    caps.declarationProvider = false
    caps.typeDefinitionProvider = false
    caps.implementationProvider = false
    caps.referencesProvider = false
    caps.documentSymbolProvider = false
    caps.workspaceSymbolProvider = false
    caps.documentHighlightProvider = false
    caps.documentFormattingProvider = false
    caps.documentRangeFormattingProvider = false
    caps.inlayHintProvider = false
    caps.semanticTokensProvider = nil
  end,
}
