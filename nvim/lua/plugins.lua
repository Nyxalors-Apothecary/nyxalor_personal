-- Plugins
vim.pack.add {
  'https://github.com/nvim-treesitter/nvim-treesitter',
	'https://github.com/stevearc/oil.nvim',
	'https://github.com/folke/tokyonight.nvim',
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/nvim-lua/plenary.nvim', -- Required for Telescope
}

-- Oil setup  
require('oil').setup({
	delete_to_trash = true,
	skip_confirm_for_simple_edits = true,
	keymaps = { ['<C-s>'] = false },
})
vim.keymap.set('n', '-', '<cmd>Oil<CR>', { desc = 'Open parent directory' })

-- make tokyonight theme required
require("tokyonight").setup({
  style = 'night',
  transparent = true,
  styles = { floats = 'transparent' },
})
vim.cmd.colorscheme('tokyonight')

-- Telescope Config
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = 'Search buffers' })
vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch with [G]rep' })
vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
vim.keymap.set('n', '<leader>sm', function()
  builtin.man_pages({
    sections = { 'ALL' },
    -- Faster than default settings
    man_cmd = {
      'sh',
      '-c',
      [[s=123; manpath -q | while read -r d; do ls -f "$d"/man[$a] 2 > /dev/null; done | sed -n "s/\.\([$s]\)\$/(\1) - /p" | sort -u]],
    },
  })
end, { desc = '[S]earch [M]an pages' })
