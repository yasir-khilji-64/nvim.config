return {
  'folke/ts-comments.nvim',
  event = { 'BufReadPost', 'BufNewFile' },
  enabled = vim.fn.has 'nvim-0.10.0' == 1,
  opts = {},
  config = function(_, opts)
    require('ts-comments').setup(opts)
    local map = vim.keymap.set
    map(
      'n',
      '<C-_>',
      'gcc',
      { remap = true, desc = 'Toggle comments for current line' }
    )
    map(
      'v',
      '<C-_>',
      'gc',
      { remap = true, desc = 'Toggle comment for current selection' }
    )
  end,
}
