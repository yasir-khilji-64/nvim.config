return {
  "nvim-mini/mini.icons",
  version = "*",
  lazy = false,
  priority = 1000,
  opts = {
    -- your custom icons here if you want
    -- file = { ["devcontainer.json"] = { glyph = "ï’·", hl = "MiniIconsAzure" } },
  },
  init = function()
    package.preload["nvim-web-devicons"] = function()
      require("mini.icons").mock_nvim_web_devicons()
      return package.loaded["nvim-web-devicons"]
    end
  end,
}
