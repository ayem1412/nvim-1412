-- HTTP client: write requests in a .hurl file and run them from Neovim.
-- Needs the `hurl` program: Arch `sudo pacman -S hurl`, Windows `winget install Orange-OpenSource.Hurl`
return {
  'jellydn/hurl.nvim',
  ft = 'hurl',
  dependencies = { 'MunifTanjim/nui.nvim', 'nvim-treesitter/nvim-treesitter' },
  opts = {
    mode = 'split', -- response opens in a split on the right
    show_notification = false,
  },
  config = function(_, opts)
    require('hurl').setup(opts)
    require('nvim-treesitter').install { 'hurl' } -- colors for .hurl files (does nothing if already there)
    pcall(function() require('which-key').add { { '<leader>R', group = 'http' } } end)
  end,
  keys = {
    { '<leader>Ra', '<cmd>HurlRunnerAt<cr>', ft = 'hurl', desc = 'Run request under cursor' },
    { '<leader>RA', '<cmd>HurlRunner<cr>', ft = 'hurl', desc = 'Run all requests in file' },
    { '<leader>Re', '<cmd>HurlRunnerToEntry<cr>', ft = 'hurl', desc = 'Run requests up to here' },
    { '<leader>Rv', '<cmd>HurlVerbose<cr>', ft = 'hurl', desc = 'Run request (verbose)' },
    { '<leader>Rl', '<cmd>HurlShowLastResponse<cr>', ft = 'hurl', desc = 'Show last response' },
    { '<leader>Rm', '<cmd>HurlToggleMode<cr>', ft = 'hurl', desc = 'Response in split / popup' },
    { '<leader>R', ':HurlRunner<cr>', mode = 'x', ft = 'hurl', desc = 'Run selected requests' },
  },
}
