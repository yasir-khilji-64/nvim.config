return {
  "akinsho/toggleterm.nvim",
  version = "*",
  opts = {
    shade_terminals = true,
    shading_factor = -50,
    shading_ratio = -5,
    start_in_insert = false,
    direction = "float",
    close_on_exit = true,
    float_opts = {
      border = "curved",
      title_pos = "center",
      zindex = 5,
      winblend = 3,
    },
    winbar = {
      enabled = true,
      name_formatter = function(term)
        return term.name
      end,
    },
  },
  keys = {
    {
      "<C-\\>",
      "<cmd>ToggleTerm<cr>",
      mode = { "n", "t" },
      desc = "Toggle terminal",
    },
    {
      "<C-b>",
      "<cmd>ToggleTerm direction=horizontal<cr>",
      mode = { "n", "t" },
      desc = "Toggle terminal bottom",
    },
  },
}
