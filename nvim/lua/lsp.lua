-- LSP Config
vim.lsp.enable {'clangd'}
vim.lsp.config ['clangd'] = {
  cmd = { 'clangd' },
    filetypes = { 'c' },
    root_markers = { 'Makefile', '.git', 'compile_flags.txt' },
}

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))

    -- Enable auto-completion
    if client:supports_method('textDocument/completion') then
      local provider = assert(client.server_capabilities.completionProvider)
      local chars = provider.triggerCharacters or {}
      for c in ('ABCDEFGHIJKLMNOPQRSTUVWXYZ_abcdefghijklmnopqrstuvwxyz'):gmatch('.') do
        if not vim.list_contains(chars, c) then
          table.insert(chars, c)
        end
      end
      provider.triggerCharacters = chars
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end

     -- format on save
     if client:supports_method('textDocument/formatting') then
      vim.api.nvim_create_autocmd('BufWritePre', {
        group = vim.api.nvim_create_autogroup('my.lsp.format.' .. ev.buf, {}),
        buffer = ev.buf,
        callback = function()
          vim.lsp.buf.format({ bufnr = ev.buf })
        end,
      })
    end
  end,
})


-- Diagnostics

vim.diagnostic.config({
  signs = { text = { ERROR = 'o', WARN = 'o', INFO = 'o', HINT = 'o' } },
  jump = {
    on_jump = function(_, bufnr) -- Show diagnostic modal when jumping with ld / [d]
      vim.diagnostic.open_float({ bufnr = bufnr, scope = 'cursor', focus = false})
    end,
  },
})


