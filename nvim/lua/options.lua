-- options
vim.o.signcolumn = "yes"
vim.o.laststatus = 0
vim.opt.shortmess:remove('F') -- Show filename when switching buffers

vim.o.shiftwidth = 2
vim.o.tabstop = 2
vim.o.expandtab = true 
vim.o.textwidth = 88
vim.o.breakindent = true -- Indent wrapped lines
vim.o.scrolloff = 4
vim.o.mousescroll = 'ver:1,hor:1' --for smoother scrolling
vim.o.smoothscroll = true -- Scroll wrapped lines, line by line

vim.o.clipboard = 'unnamedplus' -- Use the system clipboard for pasting
vim.o.winborder = 'rounded'


vim.o.completeopt = 'fuzzy,menuone,noinsert,popup'

vim.api.nvim_create_autocmd('FileType', {
  callback = function()
    vim.opt_local.formatoptions:remove('o')
  end, 
})


