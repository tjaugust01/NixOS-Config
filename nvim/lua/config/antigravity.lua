local M = {}

local function resolve_agy_bin()
  if vim.fn.executable("agy") == 1 then
    return "agy"
  end
  return vim.fn.expand("~/.gemini/bin/agy")
end

--- Toggle the Antigravity CLI (`agy`) in a fullscreen floating Neovim overlay.
function M.toggle(extra_args)
  local cmd = resolve_agy_bin()
  if extra_args and extra_args ~= "" then
    cmd = cmd .. " " .. extra_args
  end

  Snacks.terminal.toggle(cmd, {
    id = "antigravity_fullscreen",
    cwd = vim.uv.cwd(),
    win = {
      position = "float",
      width = 0.96,
      height = 0.94,
      border = "rounded",
      title = " Antigravity (agy) ",
      title_pos = "center",
    },
  })
end

--- Copy the current file path (and visual selection range if active) and open Antigravity.
function M.send_context()
  local file = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":.")
  local mode = vim.fn.mode()
  local ref = file

  if mode == "v" or mode == "V" or mode == "\22" then
    local start_line = vim.fn.line("v")
    local end_line = vim.fn.line(".")
    if start_line > end_line then
      start_line, end_line = end_line, start_line
    end
    ref = string.format("@%s#L%d-%d", file, start_line, end_line)
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", false)
  else
    ref = string.format("@%s#L%d", file, vim.fn.line("."))
  end

  vim.fn.setreg("+", ref)
  vim.notify("Copied context for Antigravity: " .. ref, vim.log.levels.INFO)
  M.toggle()
end

return M
