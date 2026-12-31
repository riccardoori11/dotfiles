require("config.options")
require("config.keymap")
require("config.lazy")

-- Transparent background (must run after the colorscheme is loaded)
vim.cmd([[
  highlight Normal guibg=none ctermbg=none
  highlight NonText guibg=none ctermbg=none
  highlight SignColumn guibg=none ctermbg=none
  highlight NormalNC guibg=none ctermbg=none
  highlight NvimTreeNormal guibg=none ctermbg=none
  highlight NvimTreeNormalNC guibg=none ctermbg=none
  highlight NvimTreeWinSeparator guifg=#2a2a2a guibg=none ctermbg=none
]])

-- Auto-save markdown files when idle (for live preview with glow + entr)
vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
  group = vim.api.nvim_create_augroup("markdown-autosave", { clear = true }),
  pattern = "*.md",
  command = "silent! update",
})
