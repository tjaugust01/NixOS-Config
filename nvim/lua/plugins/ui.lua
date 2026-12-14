return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      bigfile = { enabled = true },
      dashboard = {
        enabled = true,
        preset = {
          keys = {
            { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.picker.smart()" },
            { icon = " ", key = "p", desc = "Projects", action = ":lua Snacks.picker.projects()" },
            { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.picker.grep()" },
            { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.picker.recent()" },
            { icon = "󰚩 ", key = "a", desc = "Antigravity (agy)", action = ":lua require('config.antigravity').toggle()" },
            { icon = " ", key = "q", desc = "Quit", action = ":qa" },
          },
        },
        sections = {
          { section = "header" },
          { icon = " ", title = "Quick Actions", section = "keys", indent = 2, padding = 1 },
          { icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1, limit = 5 },
          { icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1, limit = 5 },
          { section = "startup" },
        },
      },
      input = { enabled = true },
      notifier = { enabled = true, timeout = 2500 },
      picker = {
        enabled = true,
        ui_select = true,
      },
      quickfile = { enabled = true },
      terminal = { enabled = true },
      words = { enabled = true },
    },
    keys = {
      -- JetBrains Shift+Shift (Search Everywhere)
      { "<Space><Space>", function() Snacks.picker.smart() end, desc = "Search Everywhere (Files/Buffers)" },
      -- VSCode Command Palette
      { "<Leader>p", function() Snacks.picker.commands() end, desc = "Command Palette" },
      { "<F1>", function() Snacks.picker.commands() end, desc = "Command Palette" },
      { "<Leader>fk", function() Snacks.picker.keymaps() end, desc = "Search Keymaps" },
      -- Project navigation
      { "<Leader>fp", function() Snacks.picker.projects() end, desc = "Switch project" },
      { "<Leader>ff", function() Snacks.picker.files() end, desc = "Find files" },
      { "<Leader>fg", function() Snacks.picker.grep() end, desc = "Live grep" },
      { "<Leader>fw", function() Snacks.picker.grep_word() end, mode = { "n", "x" }, desc = "Grep word/selection" },
      { "<Leader>fr", function() Snacks.picker.recent() end, desc = "Recent files" },
      { "<Leader>fb", function() Snacks.picker.buffers() end, desc = "Open buffers" },
      { "<Leader>,", function() Snacks.picker.buffers() end, desc = "Switch buffer" },
      { "<Leader>fs", function() Snacks.picker.lsp_symbols() end, desc = "Document symbols" },
      { "<Leader>fS", function() Snacks.picker.lsp_workspace_symbols() end, desc = "Workspace symbols" },
      { "<Leader>fd", function() Snacks.picker.diagnostics() end, desc = "Search diagnostics" },
      { "<Leader>fh", function() Snacks.picker.help() end, desc = "Help tags" },
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = function()
      local function active_lsp()
        local clients = vim.lsp.get_clients({ bufnr = 0 })
        if #clients == 0 then
          return ""
        end
        local names = {}
        for _, client in ipairs(clients) do
          table.insert(names, client.name)
        end
        return " " .. table.concat(names, ",")
      end

      return {
        options = {
          theme = "catppuccin",
          globalstatus = true,
          component_separators = { left = "│", right = "│" },
          section_separators = { left = "", right = "" },
          disabled_filetypes = { statusline = { "snacks_dashboard" } },
        },
        sections = {
          lualine_a = { { "mode", fmt = function(str) return str:sub(1, 1) end } },
          lualine_b = { "branch", "diff" },
          lualine_c = {
            { "filename", path = 1 },
            { "diagnostics" },
          },
          lualine_x = { active_lsp, "filetype" },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
      }
    end,
  },
  {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<S-Tab>", "<cmd>BufferLineCycleNext<CR>", desc = "Next tab/buffer (Shift+Tab)" },
      { "<S-h>", "<cmd>BufferLineCyclePrev<CR>", desc = "Previous tab/buffer" },
      { "<S-l>", "<cmd>BufferLineCycleNext<CR>", desc = "Next tab/buffer" },
      { "<S-Left>", "<cmd>BufferLineCyclePrev<CR>", desc = "Previous tab/buffer" },
      { "<S-Right>", "<cmd>BufferLineCycleNext<CR>", desc = "Next tab/buffer" },
      { "<Leader>bp", "<cmd>BufferLineTogglePin<CR>", desc = "Pin/unpin tab" },
      { "<Leader>bo", "<cmd>BufferLineCloseOthers<CR>", desc = "Close other tabs" },
      { "<Leader>bl", "<cmd>BufferLineCloseRight<CR>", desc = "Close tabs to the right" },
      { "<Leader>bh", "<cmd>BufferLineCloseLeft<CR>", desc = "Close tabs to the left" },
    },
    opts = {
      options = {
        mode = "buffers",
        diagnostics = "nvim_lsp",
        always_show_bufferline = true,
        show_buffer_close_icons = true,
        show_close_icon = false,
        separator_style = "thin",
        name_formatter = function(buf)
          if buf.bufnr and vim.api.nvim_buf_is_valid(buf.bufnr) and vim.b[buf.bufnr].is_antigravity then
            return "󰚩 Antigravity"
          end
          return buf.name
        end,
        offsets = {
          {
            filetype = "neo-tree",
            text = "Explorer",
            text_align = "left",
            separator = true,
          },
        },
      },
    },
  },
  {
    -- Automatically loads project flake.nix / direnv environment inside Neovim
    "NotAShelf/direnv.nvim",
    lazy = false,
    opts = {
      autoload_direnv = true,
      notifications = {
        silent_autoload = true,
      },
    },
  },
}
