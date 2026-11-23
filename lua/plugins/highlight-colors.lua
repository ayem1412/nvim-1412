-- Shows a colored square next to colors: #ff0000, rgb(...), red, and Tailwind classes like bg-red-500
return {
  'brenoprata10/nvim-highlight-colors',
  event = { 'BufReadPost', 'BufNewFile' },
  opts = {
    render = 'virtual',
    virtual_symbol = '■',
    enable_tailwind = true,
  },
  keys = {
    { '<leader>uc', function() require('nvim-highlight-colors').toggle() end, desc = 'Toggle color preview' },
  },
}
