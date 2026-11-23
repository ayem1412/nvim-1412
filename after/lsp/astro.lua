-- Astro. The server needs TypeScript: it uses the project's own (node_modules/typescript),
-- or, if the project has none, the copy that comes with vtsls (installed by Mason).
return {
  before_init = function(_, config)
    local tsdk = require('lspconfig.util').get_typescript_server_path(config.root_dir)
    if tsdk == '' then tsdk = vim.fn.expand '$MASON/packages/vtsls/node_modules/typescript/lib' end
    config.init_options = config.init_options or {}
    config.init_options.typescript = config.init_options.typescript or {}
    config.init_options.typescript.tsdk = tsdk
  end,
}
