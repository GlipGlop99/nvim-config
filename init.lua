vim.loader.enable()

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.o.number = true
vim.o.relativenumber = true

vim.o.mouse = 'a'

vim.o.showmode = false

vim.o.clipboard = 'unnamedplus'
if vim.env.SSH_TTY then vim.g.clipboard = 'osc52' end

vim.o.breakindent = true

vim.o.expandtab = true
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4

vim.o.undofile = true

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.signcolumn = 'yes'

vim.o.updatetime = 250
vim.o.timeoutlen = 300

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

vim.o.inccommand = 'split'

vim.o.cursorline = true

vim.o.spell = true

vim.o.scrolloff = 10

vim.o.confirm = true

vim.o.autowriteall = true
vim.api.nvim_create_autocmd('FocusLost', {
  command = 'silent! wall',
})

vim.diagnostic.config {
  severity_sort = true,
  float = {
    border = 'rounded',
    source = true,
  },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },

  virtual_text = false,
  virtual_lines = { current_line = true },

  jump = {
    on_jump = function(_, bufnr)
      vim.diagnostic.open_float {
        bufnr = bufnr,
        scope = 'cursor',
        focus = false,
      }
    end,
  },
}

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic location list' })

vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

vim.keymap.set('n', '<A-j>', '<cmd>m .+1<CR>==', { desc = 'Move line down' })
vim.keymap.set('n', '<A-k>', '<cmd>m .-2<CR>==', { desc = 'Move line up' })
vim.keymap.set('v', '<A-j>', ":m '>+1<CR>gv=gv", { desc = 'Move selection down' })
vim.keymap.set('v', '<A-k>', ":m '<-2<CR>gv=gv", { desc = 'Move selection up' })

vim.keymap.set('n', '<leader>x', '<cmd>bd<CR>', { desc = 'Close buffer' })

vim.keymap.set('n', '<leader>T', '<cmd>split | terminal<CR>', { desc = 'Open [T]erminal below' })
vim.keymap.set('n', '<leader>V', '<cmd>vsplit | terminal<CR>', { desc = 'Open terminal [V]ertical right' })

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function() vim.hl.hl_op() end,
})

vim.api.nvim_create_autocmd('TermOpen', {
  desc = 'Disable spell in terminal',
  callback = function() vim.wo.spell = false end,
})

vim.api.nvim_create_autocmd('VimLeavePre', {
  desc = 'Kill all terminal buffers on exit',
  callback = function()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.bo[buf].buftype == 'terminal' then vim.api.nvim_buf_delete(buf, { force = true }) end
    end
  end,
})

require 'plugins.ui'
require 'plugins.editor'
require 'plugins.search'
require 'plugins.lsp'
require 'plugins.completion'
require 'plugins.format'
require 'plugins.lint'
require 'plugins.treesitter'
require 'plugins.git'
