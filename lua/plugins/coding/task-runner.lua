return {
  "stevearc/overseer.nvim",
  cmd = { "OverseerRun", "OverseerToggle", "OverseerQuickAction" },
  opts = {},
  keys = {
    { "<leader>rt", "<cmd>OverseerToggle<cr>", desc = "Tasks (Overseer)" },
    { "<leader>rc", "<cmd>OverseerRun<cr>", desc = "Run Overseer Comand" },
  },
}
