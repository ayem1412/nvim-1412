-- Java needs the JUnit runner once: run :NeotestJava setup (downloads it from Maven Central)
require('neotest').setup {
  adapters = {
    require 'neotest-java' {},
    require 'neotest-vitest',
    require 'neotest-jest' {},
    require 'rustaceanvim.neotest',
  },
  status = { virtual_text = true }, -- pass / fail text at the end of each test's line
  output = { open_on_run = false },
}

pcall(function() require('which-key').add { { '<leader>t', group = 'test' } } end)
