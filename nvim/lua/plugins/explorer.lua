return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    cmd = "Neotree",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    keys = {
      { "<Leader>e", "<cmd>Neotree toggle left<CR>", desc = "Toggle file tree" },
      { "<Leader>E", "<cmd>Neotree reveal left<CR>", desc = "Reveal current file in tree" },
    },
    opts = {
      close_if_last_window = true,
      filesystem = {
        follow_current_file = { enabled = true },
        hijack_netrw_behavior = "open_default",
        use_libuv_file_watcher = true,
        filtered_items = {
          hide_dotfiles = false,
          hide_gitignored = false,
          never_show = { ".git" },
        },
      },
      window = {
        position = "left",
        width = 30,
        mappings = {
          ["<space>"] = "none", -- Keep Space free as <Leader>
          ["ga"] = {
            function(state)
              require("config.context_menu").neotree_action("git_stage", state)
            end,
            desc = "Git: Stage file/folder",
          },
          ["gu"] = {
            function(state)
              require("config.context_menu").neotree_action("git_unstage", state)
            end,
            desc = "Git: Unstage file/folder",
          },
          ["gd"] = {
            function(state)
              require("config.context_menu").neotree_action("git_diff", state)
            end,
            desc = "Git: Show diff",
          },
          ["gr"] = {
            function(state)
              require("config.context_menu").neotree_action("git_revert", state)
            end,
            desc = "Git: Revert changes",
          },
        },
      },
      default_component_configs = {
        indent = { padding = 0 },
        git_status = {
          symbols = {
            added = "+",
            modified = "~",
            deleted = "✖",
            renamed = "➜",
            untracked = "?",
            ignored = "◌",
            unstaged = "○",
            staged = "●",
            conflict = "!",
          },
        },
      },
    },
  },
}
