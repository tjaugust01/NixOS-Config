return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      delay = 250,
      preset = "helix",
      spec = {
        { "<Leader>a", group = "Antigravity" },
        { "<Leader>b", group = "Buffer" },
        { "<Leader>c", group = "Code / LSP" },
        { "<Leader>d", group = "Debug / Diagnostics" },
        { "<Leader>f", group = "Find / Fuzzy" },
        { "<Leader>g", group = "Git" },
        { "<Leader>r", group = "Refactor" },
        { "<Leader>s", group = "Splits" },
        { "<Leader>t", group = "Terminal" },
        { "<Leader>u", group = "UI Toggles" },
      },
    },
  },
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
      check_ts = true,
    },
  },
  {
    "kylechui/nvim-surround",
    event = "VeryLazy",
    opts = {},
  },
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash jump" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash treesitter select" },
    },
  },
}
