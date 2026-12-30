return {
  "lewis6991/gitsigns.nvim",
  tag = "v2.1.0", -- the main branch needs Neovim 0.12
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    on_attach = function(buffer)
      local gs = require("gitsigns")
      local function map(keys, action, desc)
        vim.keymap.set("n", keys, action, { buffer = buffer, desc = desc })
      end
      map("]h", function() gs.nav_hunk("next") end, "Next Git change")
      map("[h", function() gs.nav_hunk("prev") end, "Previous Git change")
      map("<leader>gp", gs.preview_hunk, "Preview change")
      map("<leader>gs", gs.stage_hunk, "Stage / unstage change")
      map("<leader>gr", gs.reset_hunk, "Discard change")
      map("<leader>gb", function() gs.blame_line({ full = true }) end, "Blame line")
      map("<leader>gd", gs.diffthis, "Diff file")
    end,
  },
}
