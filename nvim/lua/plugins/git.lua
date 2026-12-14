return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      current_line_blame = false,
      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns
        local function gmap(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
        end

        gmap("n", "]h", gs.next_hunk, "Next git hunk")
        gmap("n", "[h", gs.prev_hunk, "Previous git hunk")
        gmap("n", "<Leader>gn", gs.next_hunk, "Next git hunk")
        gmap("n", "<Leader>gp", gs.prev_hunk, "Previous git hunk")
        gmap("n", "<Leader>gs", gs.stage_hunk, "Stage hunk")
        gmap("n", "<Leader>gr", gs.reset_hunk, "Reset hunk")
        gmap("n", "<Leader>gh", gs.preview_hunk, "Preview hunk")
        gmap("n", "<Leader>gb", gs.toggle_current_line_blame, "Toggle line blame")
      end,
    },
  },
  {
    "folke/snacks.nvim",
    keys = {
      { "<Leader>gg", function() Snacks.lazygit() end, desc = "Open Lazygit (fullscreen float)" },
      { "<Leader>gl", function() Snacks.picker.git_log() end, desc = "Git log" },
      { "<Leader>gf", function() Snacks.picker.git_status() end, desc = "Git status files" },
    },
  },
}
