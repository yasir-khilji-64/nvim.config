return {
  "folke/todo-comments.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  event = "BufReadPost",
  opts = {
    highlight = {
      max_line_len = 400,
    },
  },
  keys = {
    {
      "]t",
      function()
        require("todo-comments").jump_next()
      end,
      { desc = "Jump to next [t]odo" },
    },
    {
      "[t",
      function()
        require("todo-comments").jump_prev()
      end,
      { desc = "Jump to previous [t]odo" },
    },
    {
      "<leader>fT",
      "<cmd>TodoTelescope<cr>",
      { desc = "[F]ind Todos [T]elescope" },
    },
  },
}
