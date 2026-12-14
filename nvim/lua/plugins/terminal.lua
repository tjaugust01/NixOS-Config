local function toggle_bottom_terminal()
  Snacks.terminal.toggle(nil, { win = { position = "bottom", height = 0.30 } })
end

return {
  {
    "christoomey/vim-tmux-navigator",
    lazy = false,
    init = function()
      -- Disable plugin's built-in Vim-8 `<C-w>:` terminal mappings, which leak literal
      -- `TmuxNavigate*` text into Neovim terminal buffers when running inside TMUX.
      vim.g.tmux_navigator_no_mappings = 1
    end,
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
    },
    keys = {
      { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", mode = "n", desc = "Navigate left (Vim/TMUX)" },
      { "<C-j>", "<cmd>TmuxNavigateDown<cr>", mode = "n", desc = "Navigate down (Vim/TMUX)" },
      { "<C-k>", "<cmd>TmuxNavigateUp<cr>", mode = "n", desc = "Navigate up (Vim/TMUX)" },
      { "<C-l>", "<cmd>TmuxNavigateRight<cr>", mode = "n", desc = "Navigate right (Vim/TMUX)" },
      { "<C-h>", "<C-\\><C-n><cmd>TmuxNavigateLeft<cr>", mode = "t", desc = "Navigate left from terminal (Vim/TMUX)" },
      { "<C-j>", "<C-\\><C-n><cmd>TmuxNavigateDown<cr>", mode = "t", desc = "Navigate down from terminal (Vim/TMUX)" },
      { "<C-k>", "<C-\\><C-n><cmd>TmuxNavigateUp<cr>", mode = "t", desc = "Navigate up from terminal (Vim/TMUX)" },
      { "<C-l>", "<C-\\><C-n><cmd>TmuxNavigateRight<cr>", mode = "t", desc = "Navigate right from terminal (Vim/TMUX)" },
    },
  },
  {
    "folke/snacks.nvim",
    keys = {
      -- Integrated bottom drawer terminal (JetBrains Alt+F12 equivalent)
      { "<Leader>tt", toggle_bottom_terminal, mode = { "n", "t" }, desc = "Toggle bottom terminal" },
      { "<M-t>", toggle_bottom_terminal, mode = { "n", "t" }, desc = "Toggle bottom terminal (Alt+t)" },
      { "<C-ö>", toggle_bottom_terminal, mode = { "n", "t" }, desc = "Toggle bottom terminal (Ctrl+ö)" },
      {
        "<Leader>tf",
        function()
          Snacks.terminal.toggle(nil, {
            id = "floating_terminal",
            win = { position = "float", width = 0.85, height = 0.80, border = "rounded" },
          })
        end,
        mode = { "n", "t" },
        desc = "Toggle floating terminal",
      },
      -- Antigravity (`agy`) as a native editor tab/buffer (JetBrains Air style)
      {
        "<Leader>aa",
        function()
          require("config.antigravity").toggle()
        end,
        mode = "n",
        desc = "Toggle Antigravity (editor tab)",
      },
      {
        "<M-a>",
        function()
          require("config.antigravity").toggle()
        end,
        mode = { "n", "t" },
        desc = "Toggle Antigravity (Alt+a)",
      },
      {
        "<Leader>ac",
        function()
          require("config.antigravity").toggle("--continue")
        end,
        desc = "Continue last Antigravity session",
      },
      {
        "<Leader>as",
        function()
          require("config.antigravity").send_context()
        end,
        mode = { "n", "v" },
        desc = "Copy file/line ref & open Antigravity",
      },
    },
  },
}
