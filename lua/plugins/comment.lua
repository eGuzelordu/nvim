return {
  'numToStr/Comment.nvim',
  keys = {
    { '<C-/>', mode = { 'n', 'v' } },
    { '<C-_>', mode = { 'n', 'v' } },
  },
  config = function()
    require('Comment').setup()
    local api = require('Comment.api')
    vim.keymap.set('n', '<C-/>', api.toggle.linewise.current)
    vim.keymap.set('n', '<C-_>', api.toggle.linewise.current)
    vim.keymap.set('v', '<C-/>', "<ESC><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>")
    vim.keymap.set('v', '<C-_>', "<ESC><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>")
  end,
}
