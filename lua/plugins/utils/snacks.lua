return {
  "folke/snacks.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    bigfile = { enabled = true },
    dashboard = {
      enabled = true,
      sections = {
        { section = "header" },
        {
          icon = " ",
          title = "Keymaps",
          section = "keys",
          indent = 2,
          padding = 1,
        },
        {
          icon = " ",
          title = "Recent Files",
          section = "recent_files",
          indent = 2,
          padding = 1,
        },
        {
          icon = " ",
          title = "Projects",
          section = "projects",
          indent = 2,
          padding = 1,
        },
        { section = "startup" },
      },
    },
    indent = { enabled = true },
    input = { enabled = true },
    notifier = {
      enabled = true,
      timeout = 3000,
    },
    picker = { enabled = true },
    quickfile = { enabled = true },
    scope = { enabled = true },
    scroll = { enabled = true },
    statuscolumn = { enabled = true },
    words = { enabled = true },
  },
  keys = {
    -- Find
    {
      "<leader>:",
      function()
        Snacks.picker.command_history()
      end,
      desc = "Open Command History",
    },
    {
      "<leader>f:",
      function()
        Snacks.picker.commands()
      end,
      desc = "[F]ind Commands",
    },
    {
      "<leader>n",
      function()
        Snacks.picker.notifications()
      end,
      desc = "Open Notifications",
    },
    {
      '<leader>f"',
      function()
        Snacks.picker.registers()
      end,
      desc = "Find Registers",
    },
    {
      "<leader>fa",
      function()
        Snacks.picker.autocmds()
      end,
      desc = "[F]ind [A]utocmds",
    },
    {
      "<leader>fH",
      function()
        Snacks.picker.highlights()
      end,
      desc = "[F]ind [H]ighlights",
    },
    {
      "<leader>fi",
      function()
        Snacks.picker.icons()
      end,
      desc = "[F]ind [I]cons",
    },
    {
      "<leader>fq",
      function()
        Snacks.picker.qflist()
      end,
      desc = "[F]ind [Q]uckfix list",
    },
    {
      "<leader>fc",
      function()
        Snacks.picker.colorschemes()
      end,
      desc = "[F]ind [C]olorschemes",
    },
    -- General
    {
      "<leader>N",
      function()
        Snacks.scratch()
      end,
      desc = "Toggle Scratchpad",
    },
    {
      "<leader>fN",
      function()
        Snacks.scratch.select()
      end,
      desc = "Select Scratchpad",
    },
    {
      "<leader>z",
      function()
        Snacks.zen()
      end,
      desc = "Toggole [Z]en Mode",
    },
    {
      "<leader>nh",
      function()
        Snacks.notifier.show_history()
      end,
      desc = "[N]otification [H]istory",
    },
    {
      "<leader>gg",
      function()
        Snacks.lazygit()
      end,
      desc = "Lazygit",
    },
  },
}
