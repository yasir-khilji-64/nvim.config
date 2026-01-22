return {
  "MagicDuck/grug-far.nvim",
  cmd = { "GrugFar", "GrugFarWithin" },
  keys = {
    {
      "<leader>sr",
      function()
        require("grug-far").with_visual_selection {
          transient = true,
          prefills = {},
        }
      end,
      mode = { "n", "x" },
      { desc = "[S]earch and [R]eplace with same extensions" },
    },
  },
}
