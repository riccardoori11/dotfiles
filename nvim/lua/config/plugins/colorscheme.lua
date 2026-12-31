-- Tokyonight (moon) with black instead of dark blue.
return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000, -- load before the plugins that use its colours
  config = function()
    local styles = require("tokyonight.colors").styles
    local moon = styles.moon
    styles.moon = vim.tbl_extend("force", moon, {
      -- Backgrounds
      bg = "#000000",
      bg_dark = "#000000",
      bg_dark1 = "#000000",
      -- Grey, because these would be invisible in black
      bg_highlight = "#2a2a2a", -- current row
      fg_gutter = "#444444", -- line numbers, folds, part of the status line
      blue7 = "#444444", -- changed text in diffs
      terminal_black = "#444444", -- inline code
    })
    require("tokyonight").setup({
      on_colors = function(colors)
        colors.bg_visual = "#3a3a3a" -- selected text
        colors.border = "#2a2a2a" -- lines between windows
      end,
    })
    vim.cmd.colorscheme("tokyonight")
  end,
}
