vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Example configuration for built-in diagnostics
vim.diagnostic.config({
  virtual_text = false, -- Set to true if you also want the message inline
  signs = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    source = 'always', -- Show the source of the message in the popup
    border = 'rounded',
  },
})

-- Define what the signs look like (the symbols in the left column)
local signs = { Error = "", Warn = "", Hint = "", Info = "" }
for type, icon in pairs(signs) do
  local name = "DiagnosticSign" .. type
  vim.fn.sign_define(name, { text = icon, texthl = name, numhl = "" })
end
