return {
  'neovim/nvim-lspconfig',
  event = { 'BufReadPre', 'BufNewFile' },
  dependencies = {
    'mason-org/mason.nvim',
    'saghen/blink.cmp',
    'b0o/SchemaStore.nvim',
  },
  config = function() require 'setup.lsp' end,
}
