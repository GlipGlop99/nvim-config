vim.pack.add {
  'https://github.com/NMAC427/guess-indent.nvim',
  'https://github.com/stevearc/oil.nvim',
  'https://github.com/lukas-reineke/indent-blankline.nvim',
}

require('guess-indent').setup {}

require('oil').setup {}
vim.keymap.set('n', '-', '<CMD>Oil<CR>', { desc = 'Open parent directory' })

require('mini.ai').setup {
  mappings = {
    around_next = 'aa',
    inside_next = 'ii',
  },
  n_lines = 500,
}

require('mini.surround').setup()

require('mini.pairs').setup()

for key, info in pairs(MiniPairs.config.mappings) do
  if info and info.action ~= 'close' then
    info = vim.tbl_extend('force', info, { neigh_pattern = info.neigh_pattern .. '[^%w]' })
    MiniPairs.map('i', key, info)
  end
end

require('mini.hipatterns').setup {
  highlighters = {
    fixme = { pattern = '%f[%w]()FIXME()%f[%W]', group = 'MiniHipatternsFixme' },
    hack = { pattern = '%f[%w]()HACK()%f[%W]', group = 'MiniHipatternsHack' },
    todo = { pattern = '%f[%w]()TODO()%f[%W]', group = 'MiniHipatternsTodo' },
    note = { pattern = '%f[%w]()NOTE()%f[%W]', group = 'MiniHipatternsNote' },
  },
}

require('ibl').setup {}
