-- Basic keymaps due to muscle memory
vim.keymap.set('n', '<C-s>', '<cmd>w<CR>', { desc = 'Save current buffer' })
vim.keymap.set('n', '<C-w>', '<cmd>q<CR>', { desc = 'Quit current buffer' })
vim.keymap.set(
  'n',
  '<leader>q',
  vim.diagnostic.setloclist,
  { desc = 'Open diagnostic [Q]uickfix list' }
)

-- Goto Line
vim.keymap.set("n", "<leader>gl", function()
  vim.ui.input({ prompt = "Goto Line: "}, function(input)
    local line = tonumber(input)
    if line then
      local last = vim.api.nvim_buf_line_count(0)
      if line < 1 then
        line = 1
      elseif line > last then
        line = last
      end

      vim.api.nvim_win_set_cursor(0, { line, 0 })
    end
  end)
end, { desc = "[G]oto [L]ine"})

-- Clear highlights
vim.keymap.set(
  'n',
  '<Esc>',
  '<cmd>nohlsearch<CR>',
  { desc = 'Clear highlights' }
)

-- Close buffers and windows
vim.keymap.set(
  'n',
  '<leader>bd',
  '<cmd>bd<CR>',
  { desc = 'Close current buffer' }
)
vim.keymap.set(
  'n',
  '<leader>bq',
  '<cmd>qa!<cr>',
  { desc = 'Close all buffers and exit' }
)

-- Window and Tab management
vim.keymap.set(
  'n',
  '<leader>sv',
  '<C-w>v',
  { desc = 'Split window vertically' }
)
vim.keymap.set(
  'n',
  '<leader>sh',
  '<C-w>s',
  { desc = 'Split window horizontally' }
)
vim.keymap.set('n', '<leader>se', '<C-w>=', { desc = 'Make splits equal size' })
vim.keymap.set(
  'n',
  '<leader>sx',
  '<cmd>close<CR>',
  { desc = 'Close current split' }
)

vim.keymap.set(
  'n',
  '<C-left>',
  '<C-w><C-h>',
  { desc = 'Move focus to left window' }
)
vim.keymap.set(
  'n',
  '<C-right>',
  '<C-w><C-l>',
  { desc = 'Move focus to right window' }
)
vim.keymap.set(
  'n',
  '<C-down>',
  '<C-w><C-j>',
  { desc = 'Move focus to lower window' }
)
vim.keymap.set(
  'n',
  '<C-up>',
  '<C-w><C-k>',
  { desc = 'Move focus to upper window' }
)

vim.keymap.set('n', '<leader>to', '<cmd>tabnew<CR>', { desc = 'Open new tab' })
vim.keymap.set(
  'n',
  '<leader>tx',
  '<cmd>tabclose<CR>',
  { desc = 'Close current tab' }
)
vim.keymap.set('n', '<Tab>', '<cmd>tabn<CR>', { desc = 'Go to next tab' })
vim.keymap.set('n', '<S-Tab>', '<cmd>tabp<CR>', { desc = 'Go to previous tab' })
vim.keymap.set(
  'n',
  '<leader>tf',
  '<cmd>tabnew %<CR>',
  { desc = 'Open current buffer in new tab' }
)

-- Highlight on copying
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when copying text',
  group = vim.api.nvim_create_augroup('user-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})
