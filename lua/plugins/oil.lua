-- Edit a folder like a text file: rename = edit the name, delete = delete the line,
-- move = cut and paste the line. Then :w to apply. `-` opens the folder of the current file.
return {
  'stevearc/oil.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  cmd = 'Oil',
  keys = {
    { '-', '<cmd>Oil<cr>', desc = 'Open folder (oil)' },
  },
  opts = {
    default_file_explorer = false, -- keep the snacks explorer for `nvim .`
    delete_to_trash = true, -- deleted files go to the trash / recycle bin
    view_options = { show_hidden = true },
  },
}
