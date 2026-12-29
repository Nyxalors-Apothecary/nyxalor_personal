-- Plugins for file management, synergistic configuration between oil.lua and nvim-tree.lua
-- ~/.config/nvim/lua/plugins/fileman.lua
return {
  {
    'nvim-tree/nvim-tree.lua',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
      on_attach = function(bufnr)
        local api = require('nvim-tree.api')
        local function opts(desc)
          return { desc = 'nvim-tree: ' .. desc, buffer = bufnr, nowait = true }
        end

        api.config.mappings.default_on_attach(bufnr)

        -- <CR> opens in the current window; make it a tab instead so
        -- nvim-tree stays put and Oil gets the main window
        vim.keymap.set('n', '<CR>', function()
          api.node.open.edit()
          vim.cmd('wincmd L')
        end, opts('Open in side window'))

        -- hand off the current directory to Oil
        vim.keymap.set('n', 'B', function()
          local node = api.tree.get_node_under_cursor()
          if node and node.nodes then
            vim.cmd('edit ' .. vim.fn.fnameescape(node.absolute_path))
          else
            vim.cmd('edit ' .. vim.fn.fnameescape(node.absolute_path .. '/'))
          end
        end, { buffer = bufnr, desc = 'Open dir in Oil' })
      end,

      view = { width = 32, side = 'right' },
      filesystem_watchers = { enable = true },
    },
  },

  {
    'stevearc/oil.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    lazy = false,
    opts = {
      -- Oil owns directory buffers; nvim-tree never opens a dir buffer
      default_file_explorer = true,

      delete_to_trash = true,
      skip_confirm_for_simple_edits = true,
      columns = { 'icon', 'size', 'mtime' },

      view_options = {
        show_hidden = true,
        natural_order = true,
        is_always_hidden = function(name) return name == '..' or name == '.git' end,
      },

      keymaps = {
        ['g?'] = { 'actions.show_help', mode = 'n' },
        ['<CR>'] = 'actions.select',
        ['-'] = { 'actions.parent', mode = 'n' },
        ['_'] = { 'actions.open_cwd', mode = 'n' },
        ['gs'] = { 'actions.change_sort', mode = 'n' },
        ['gx'] = 'actions.open_external',
        ['g.'] = { 'actions.toggle_hidden', mode = 'n' },
        ['q'] = { 'actions.close', mode = 'n' },
      },
    },
    keys = {
      { '-', '<CMD>Oil<CR>', desc = 'Oil: parent directory' },
      { '<leader>fd', function() require('oil').open(vim.fn.expand('%:p:h')) end, desc = 'Oil: dir of current file' },
    },
  },
}
