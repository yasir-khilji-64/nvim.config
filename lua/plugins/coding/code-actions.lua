return {
  {
    "windwp/nvim-ts-autotag",
    event = "InsertEnter",
    opts = {},
  },
  {
    "CKolkey/ts-node-action",
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
    keys = {
      {
        "gA",
        function()
          require("ts-node-action").node_action()
        end,
        desc = "TS node action",
        mode = { "n", "x" },
      },
    },
  },
  {
    "ThePrimeagen/refactoring.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    opts = {},
    keys = {
      { "<leader>r", "", desc = "+refactor", mode = { "n", "x" } },
      {
        "<leader>re",
        function()
          return require("refactoring").refactor "Extract Function"
        end,
        mode = "x",
        desc = "Extract function",
        expr = true,
      },
      {
        "<leader>rv",
        function()
          return require("refactoring").refactor "Extract Variable"
        end,
        mode = "x",
        desc = "Extract variable",
        expr = true,
      },
      {
        "<leader>ri",
        function()
          return require("refactoring").refactor "Inline Variable"
        end,
        mode = { "n", "x" },
        desc = "Inline variable",
        expr = true,
      },
    },
  },
}
