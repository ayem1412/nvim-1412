local map = vim.keymap.set

-- Better up/down on wrapped lines
map({ 'n', 'x' }, 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ 'n', 'x' }, 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- Window navigation
map('n', '<C-h>', '<C-w>h', { desc = 'Go to left window' })
map('n', '<C-j>', '<C-w>j', { desc = 'Go to lower window' })
map('n', '<C-k>', '<C-w>k', { desc = 'Go to upper window' })
map('n', '<C-l>', '<C-w>l', { desc = 'Go to right window' })

-- Resize with arrows
map('n', '<C-Up>', '<cmd>resize +2<cr>', { desc = 'Increase height' })
map('n', '<C-Down>', '<cmd>resize -2<cr>', { desc = 'Decrease height' })
map('n', '<C-Left>', '<cmd>vertical resize -2<cr>', { desc = 'Decrease width' })
map('n', '<C-Right>', '<cmd>vertical resize +2<cr>', { desc = 'Increase width' })

-- Move lines
map('n', '<A-j>', '<cmd>m .+1<cr>==', { desc = 'Move line down' })
map('n', '<A-k>', '<cmd>m .-2<cr>==', { desc = 'Move line up' })
map('v', '<A-j>', ":m '>+1<cr>gv=gv", { desc = 'Move selection down' })
map('v', '<A-k>', ":m '<-2<cr>gv=gv", { desc = 'Move selection up' })

-- Visual mode: J / K move the selected lines (j / k still grow the selection)
map(
  'x',
  'J',
  function() return ":m '>+" .. vim.v.count1 .. '<cr>gv=gv' end,
  { expr = true, silent = true, desc = 'Move selection down' }
)
map(
  'x',
  'K',
  function() return ":m '<-" .. (vim.v.count1 + 1) .. '<cr>gv=gv' end,
  { expr = true, silent = true, desc = 'Move selection up' }
)

-- Buffers
-- (<S-h> / <S-l> and the Alt tab keys are in lua/plugins/bufferline.lua)
map('n', '<leader>bb', '<cmd>e #<cr>', { desc = 'Switch to other buffer' })

-- Clear search with <esc>
map({ 'i', 'n' }, '<esc>', '<cmd>noh<cr><esc>', { desc = 'Escape and clear hlsearch' })

-- Keep cursor centered
map('n', 'n', 'nzzzv')
map('n', 'N', 'Nzzzv')
map('n', '<C-d>', '<C-d>zz')
map('n', '<C-u>', '<C-u>zz')

-- Save
map({ 'i', 'x', 'n', 's' }, '<C-s>', '<cmd>w<cr><esc>', { desc = 'Save file' })

-- Select all (replaces Vim's "increment number" in normal mode; visual <C-a> still increments)
map('n', '<C-a>', 'ggVG', { desc = 'Select all' })
map('i', '<C-a>', '<esc>ggVG', { desc = 'Select all' })

-- Copy to the system clipboard (plain y only copies inside Neovim)
--   <leader>y + motion (e.g. <leader>yiw), <leader>yy = line, visual <leader>y = selection
map({ 'n', 'x' }, '<leader>y', '"+y', { desc = 'Copy to clipboard' })

-- Better indenting
map('v', '<', '<gv')
map('v', '>', '>gv')

-- Paste over selection without losing the register
map('x', 'p', '"_dP')

-- Diagnostics (jumping wraps around: after the last one it goes back to the first)
local function show_float(_, buf) vim.diagnostic.open_float { bufnr = buf, scope = 'cursor', focus = false } end
local function jump(count, severity)
  return function() vim.diagnostic.jump { count = count, severity = severity, on_jump = show_float } end
end
local E, W = vim.diagnostic.severity.ERROR, vim.diagnostic.severity.WARN
map('n', '<leader>dm', function() vim.diagnostic.open_float { scope = 'line' } end, { desc = 'Line diagnostics' })
map('n', '<leader>dM', function() vim.diagnostic.open_float { scope = 'cursor' } end, { desc = 'Cursor diagnostics' })
map('n', ']d', jump(1), { desc = 'Next diagnostic' })
map('n', '[d', jump(-1), { desc = 'Prev diagnostic' })
map('n', ']e', jump(1, E), { desc = 'Next error' })
map('n', '[e', jump(-1, E), { desc = 'Prev error' })
map('n', ']w', jump(1, W), { desc = 'Next warning' })
map('n', '[w', jump(-1, W), { desc = 'Prev warning' })

-- Quickfix / location list
map('n', '<leader>xq', '<cmd>copen<cr>', { desc = 'Quickfix list' })
map('n', '<leader>xl', '<cmd>lopen<cr>', { desc = 'Location list' })
map('n', ']q', '<cmd>cnext<cr>', { desc = 'Next quickfix' })
map('n', '[q', '<cmd>cprev<cr>', { desc = 'Prev quickfix' })

-- Windows / tabs
map('n', '<leader>w-', '<C-w>s', { desc = 'Split below' })
map('n', '<leader>w|', '<C-w>v', { desc = 'Split right' })
map('n', '<leader>wd', '<C-w>c', { desc = 'Close window' })
map('n', '<leader><tab><tab>', '<cmd>tabnew<cr>', { desc = 'New tab' })
map('n', '<leader><tab>d', '<cmd>tabclose<cr>', { desc = 'Close tab' })
map('n', '<leader><tab>]', '<cmd>tabnext<cr>', { desc = 'Next tab' })
map('n', '<leader><tab>[', '<cmd>tabprevious<cr>', { desc = 'Prev tab' })

-- Misc
map('n', '<leader>l', '<cmd>Lazy<cr>', { desc = 'Lazy' })
map('n', '<leader>qq', '<cmd>qa<cr>', { desc = 'Quit all' })
map('n', '<leader>ui', vim.show_pos, { desc = 'Inspect position' })
