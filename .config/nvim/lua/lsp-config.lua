vim.lsp.log.set_level('OFF')
vim.diagnostic.config({signs = false})

vim.lsp.config('*', {
  capabilities = {
    textDocument = {
      completion = {
        completionItem = {
          -- What a horrible, enabled-by-default feature...
          snippetSupport = false
        }
      }
    }
  }
})

vim.lsp.config('jdtls', {
  root_dir = vim.fn.getcwd()
})

vim.lsp.enable({'clangd', 'gopls', 'pyright', 'ts_ls', 'zls', 'jdtls'})

vim.api.nvim_create_autocmd('BufWritePre', {
  pattern = {"*.zig", "*.zon"},
  callback = function(ev)
    vim.lsp.buf.format()
  end,
})

vim.keymap.set('n', '<space>e', vim.diagnostic.open_float)
vim.keymap.set('n', '[d', function()
  vim.diagnostic.jump(
    {
      count = -1,
      severity = {min = vim.diagnostic.severity.INFO},
      on_jump = vim.diagnostic.open_float,
    }
  )
end)
vim.keymap.set('n', ']d', function()
  vim.diagnostic.jump(
    {
      count = 1,
      severity = {min = vim.diagnostic.severity.INFO},
      on_jump = vim.diagnostic.open_float,
    }
  )
end)
vim.keymap.set('n', '<space>q', vim.diagnostic.setqflist)

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspConfig', {}),
  callback = function(ev)
    local opts = {buffer = ev.buf}
    vim.keymap.set('n', 'gd',       vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'gD',       vim.lsp.buf.type_definition, opts)
    vim.keymap.set('n', 'gi',       vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', 'gr',       vim.lsp.buf.references, {buffer = ev.buf, nowait = true})
    vim.keymap.set('n', '<c-s>',    vim.lsp.buf.signature_help, opts)
    vim.keymap.set('n', '<space>D', vim.lsp.buf.declaration, opts)
    vim.keymap.set({'n', 'v'}, '<space>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set({'n', 'v'}, '<space>ca', vim.lsp.buf.code_action, opts)
    vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, opts)
    vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, opts)
    vim.keymap.set('n', '<space>wl', function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, opts)
    vim.keymap.set('n', '<space>f',  function()
      vim.lsp.buf.format({async = true})
    end, opts)
    vim.keymap.set({'n', 'v'}, '<c-n>', function()
      vim.lsp.buf.selection_range(1)
    end, opts)
    vim.keymap.set({'n', 'v'}, '<c-p>', function()
      vim.lsp.buf.selection_range(-1)
    end, opts)
  end,
})
