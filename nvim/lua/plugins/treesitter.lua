local parsers = {
  "bash",
  "css",
  "dockerfile",
  "go",
  "gomod",
  "gowork",
  "html",
  "javascript",
  "json",
  "lua",
  "markdown",
  "markdown_inline",
  "nix",
  "php",
  "phpdoc",
  "python",
  "rust",
  "sql",
  "toml",
  "tsx",
  "twig",
  "typescript",
  "xml",
  "yaml",
}

-- JetBrains Ctrl+W style AST Extend/Shrink Selection using Neovim's built-in Treesitter API
local node_stack = {}

local function select_ts_node(node)
  local sr, sc, er, ec = node:range()
  -- Convert 0-indexed exclusive end to 1-indexed inclusive visual range
  if ec == 0 then
    er = er - 1
    local line = vim.api.nvim_buf_get_lines(0, er, er + 1, false)[1] or ""
    ec = math.max(#line - 1, 0)
  else
    ec = ec - 1
  end
  vim.api.nvim_win_set_cursor(0, { sr + 1, sc })
  vim.cmd("normal! v")
  vim.api.nvim_win_set_cursor(0, { er + 1, ec })
end

local function extend_selection()
  local ok, node = pcall(vim.treesitter.get_node)
  if not ok or not node then
    return
  end

  local mode = vim.fn.mode()
  if mode ~= "v" and mode ~= "V" then
    node_stack = { node }
    select_ts_node(node)
    return
  end

  local top = node_stack[#node_stack] or node
  local parent = top:parent()
  -- Walk past parents that have the exact same byte range
  while parent and parent:range() == top:range() do
    local sr1, sc1, er1, ec1 = top:range()
    local sr2, sc2, er2, ec2 = parent:range()
    if sr1 == sr2 and sc1 == sc2 and er1 == er2 and ec1 == ec2 then
      parent = parent:parent()
    else
      break
    end
  end

  if parent then
    table.insert(node_stack, parent)
    select_ts_node(parent)
  end
end

local function shrink_selection()
  if #node_stack > 1 then
    table.remove(node_stack)
    select_ts_node(node_stack[#node_stack])
  end
end

return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      -- Support both nvim-treesitter v1+ (main) and legacy master configs module
      local has_legacy, legacy = pcall(require, "nvim-treesitter.configs")
      if has_legacy then
        legacy.setup({
          ensure_installed = parsers,
          auto_install = false,
          highlight = { enable = true },
          indent = { enable = true },
        })
      else
        local ts = require("nvim-treesitter")
        ts.setup({})
        ts.install(parsers)
        vim.api.nvim_create_autocmd("FileType", {
          group = vim.api.nvim_create_augroup("ts_highlight_enable", { clear = true }),
          callback = function(ev)
            pcall(vim.treesitter.start, ev.buf)
          end,
        })
      end
    end,
    keys = {
      { "<C-Space>", extend_selection, mode = { "n", "x" }, desc = "Extend semantic selection (JetBrains Ctrl+W)" },
      { "<C-@>", extend_selection, mode = { "n", "x" }, desc = "Extend semantic selection (alias)" },
      { "<BS>", shrink_selection, mode = "x", desc = "Shrink semantic selection" },
    },
  },
}
