local M = {}

-- Rechtsklick setzt den Cursor immer zuerst auf das angeklickte Element
vim.opt.mousemodel = "popup_setpos"

local function get_neotree_context()
  local ok, manager = pcall(require, "neo-tree.sources.manager")
  if not ok then
    return nil, nil
  end
  local source = vim.b.neo_tree_source or "filesystem"
  local state = manager.get_state(source)
  if not state or not state.tree then
    return nil, nil
  end
  return state, state.tree:get_node()
end

local function target_dir_for(path)
  if vim.fn.isdirectory(path) == 1 then
    return path
  end
  return vim.fn.fnamemodify(path, ":h")
end

local function refresh_git_ui()
  pcall(function()
    require("neo-tree.events").fire_event("git_event")
  end)
  pcall(function()
    require("neo-tree.sources.manager").refresh(vim.b.neo_tree_source or "filesystem")
  end)
  pcall(function()
    require("gitsigns").refresh()
  end)
  vim.cmd("checktime")
end

local function run_git(path, args, on_success, on_error)
  local cmd = { "git", "-C", target_dir_for(path) }
  for _, arg in ipairs(args) do
    table.insert(cmd, arg)
  end

  vim.system(
    cmd,
    { text = true },
    vim.schedule_wrap(function(res)
      if res.code == 0 then
        if on_success then
          on_success(res)
        end
      else
        if on_error then
          on_error(res)
        else
          local err = vim.trim(res.stderr or "")
          vim.notify(err ~= "" and err or "Git-Befehl fehlgeschlagen", vim.log.levels.ERROR)
        end
      end
    end)
  )
end

local function open_diff_float(title, content)
  local lines = vim.split(content, "\n", { plain = true })
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].modifiable = false
  vim.bo[buf].filetype = "diff"

  local width = math.floor(vim.o.columns * 0.80)
  local height = math.floor(vim.o.lines * 0.75)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = math.floor((vim.o.lines - height) / 2) - 1,
    col = math.floor((vim.o.columns - width) / 2),
    style = "minimal",
    border = "rounded",
    title = " " .. title .. " ",
    title_pos = "center",
  })
  vim.wo[win].wrap = false

  local close = function()
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
  end
  vim.keymap.set("n", "q", close, { buffer = buf, silent = true })
  vim.keymap.set("n", "<Esc>", close, { buffer = buf, silent = true })
end

function M.neotree_action(action, explicit_state)
  local state, node
  if explicit_state and explicit_state.tree then
    state = explicit_state
    node = state.tree:get_node()
  else
    state, node = get_neotree_context()
  end

  if action == "git_lazygit" then
    if package.loaded["snacks"] and Snacks.lazygit then
      Snacks.lazygit()
    end
    return
  end

  if not state or not node then
    return
  end

  local path = node:get_id()
  local name = node.name or vim.fn.fnamemodify(path, ":t")

  if action == "git_stage" then
    run_git(path, { "add", "--", path }, function()
      vim.notify("Git staged: " .. name, vim.log.levels.INFO)
      refresh_git_ui()
    end)
    return
  end

  if action == "git_unstage" then
    run_git(path, { "restore", "--staged", "--", path }, function()
      vim.notify("Git unstaged: " .. name, vim.log.levels.INFO)
      refresh_git_ui()
    end, function()
      -- Fallback für brandneue Repos ohne ersten Commit
      run_git(path, { "rm", "--cached", "-r", "--", path }, function()
        vim.notify("Git unstaged: " .. name, vim.log.levels.INFO)
        refresh_git_ui()
      end)
    end)
    return
  end

  if action == "git_revert" then
    local choice = vim.fn.confirm(
      "Git-Änderungen in '" .. name .. "' wirklich verwerfen?",
      "&Abbrechen\n&Verwerfen",
      1
    )
    if choice ~= 2 then
      return
    end
    run_git(path, { "checkout", "--", path }, function()
      vim.notify("Git verworfen: " .. name, vim.log.levels.WARN)
      refresh_git_ui()
    end)
    return
  end

  if action == "git_diff" then
    run_git(path, { "diff", "--", path }, function(res)
      if vim.trim(res.stdout or "") ~= "" then
        open_diff_float("Git Diff: " .. name, res.stdout)
        return
      end
      run_git(path, { "diff", "--staged", "--", path }, function(staged)
        if vim.trim(staged.stdout or "") ~= "" then
          open_diff_float("Git Diff (staged): " .. name, staged.stdout)
        else
          vim.notify("Keine Git-Diff-Änderungen für " .. name, vim.log.levels.INFO)
        end
      end)
    end)
    return
  end

  if action == "copy_relpath" then
    local rel = vim.fn.fnamemodify(path, ":.")
    vim.fn.setreg("+", rel)
    vim.notify("Kopiert: " .. rel, vim.log.levels.INFO)
    return
  end

  -- Eingebaute Neo-tree Datei-Befehle (add, add_directory, rename, delete)
  local ok_fs, fs_cmds = pcall(require, "neo-tree.sources.filesystem.commands")
  local ok_common, common_cmds = pcall(require, "neo-tree.sources.common.commands")
  local fn = (ok_fs and fs_cmds[action]) or (ok_common and common_cmds[action])
  if fn then
    fn(state)
  end
end

local function escape_menu(label)
  return label:gsub("\\", "\\\\"):gsub(" ", "\\ "):gsub("%.", "\\.")
end

local function add_item(mode_prefix, label, rhs)
  vim.cmd(mode_prefix .. "noremenu PopUp." .. escape_menu(label) .. " " .. rhs)
end

local function add_sep(id)
  vim.cmd("anoremenu PopUp.-" .. id .. "- <Nop>")
end

local function clear_popup_menu()
  for _, cmd in ipairs({ "nunmenu", "vunmenu", "sunmenu", "ounmenu", "iunmenu", "cunmenu" }) do
    pcall(vim.cmd, cmd .. " PopUp")
  end
end

local function build_popup_menu()
  clear_popup_menu()

  if vim.bo.filetype == "neo-tree" then
    add_item("a", "Git: Stage (add)", "<Cmd>lua require('config.context_menu').neotree_action('git_stage')<CR>")
    add_item("a", "Git: Unstage", "<Cmd>lua require('config.context_menu').neotree_action('git_unstage')<CR>")
    add_item("a", "Git: Diff anzeigen", "<Cmd>lua require('config.context_menu').neotree_action('git_diff')<CR>")
    add_item("a", "Git: Änderungen verwerfen", "<Cmd>lua require('config.context_menu').neotree_action('git_revert')<CR>")
    add_item("a", "Git: Lazygit öffnen", "<Cmd>lua require('config.context_menu').neotree_action('git_lazygit')<CR>")
    add_sep("sep1")
    add_item("a", "Neue Datei", "<Cmd>lua require('config.context_menu').neotree_action('add')<CR>")
    add_item("a", "Neuer Ordner", "<Cmd>lua require('config.context_menu').neotree_action('add_directory')<CR>")
    add_item("a", "Umbenennen", "<Cmd>lua require('config.context_menu').neotree_action('rename')<CR>")
    add_item("a", "Löschen", "<Cmd>lua require('config.context_menu').neotree_action('delete')<CR>")
    add_item("a", "Pfad kopieren", "<Cmd>lua require('config.context_menu').neotree_action('copy_relpath')<CR>")
    return
  end

  -- Sauberes Editor-Kontextmenü (ohne "How-to disable mouse")
  if #vim.lsp.get_clients({ bufnr = 0 }) > 0 then
    add_item("n", "Go to Definition", "<Cmd>lua vim.lsp.buf.definition()<CR>")
    add_item("n", "Find References", "<Cmd>lua vim.lsp.buf.references()<CR>")
    add_item("n", "Hover-Doku", "<Cmd>lua vim.lsp.buf.hover()<CR>")
    add_item("a", "Code Actions", "<Cmd>lua vim.lsp.buf.code_action()<CR>")
    add_item("n", "Symbol umbenennen", "<Cmd>lua vim.lsp.buf.rename()<CR>")
    add_sep("sep_lsp")
  end

  add_item("v", "Kopieren", '"+y')
  add_item("n", "Zeile kopieren", '"+yy')
  add_item("n", "Einfügen", '"+p')
  add_item("i", "Einfügen", '<C-r>+')
  add_item("n", "Alles markieren", "ggVG")
end

-- Neovims Standard-Popup-Autocmd ersetzen, damit aunmenu keine E335-Fehler auslöst
local function disable_builtin_popup_augroup()
  pcall(vim.api.nvim_clear_autocmds, { group = "nvim.popupmenu" })
end

disable_builtin_popup_augroup()

local menu_group = vim.api.nvim_create_augroup("custom_context_menu", { clear = true })

vim.api.nvim_create_autocmd("VimEnter", {
  group = menu_group,
  callback = disable_builtin_popup_augroup,
})

vim.api.nvim_create_autocmd("MenuPopup", {
  group = menu_group,
  callback = build_popup_menu,
})

return M
