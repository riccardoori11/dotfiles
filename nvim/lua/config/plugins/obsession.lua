-- Keep Session.vim up to date inside mtxsave panes, so that after a reboot
-- tmux-resurrect (editor_sessions = true) restarts Neovim with `nvim -S`
-- and reopens the same files, splits, tabs and cursor positions.

-- Commit messages and temporary files opened by git, gh, Claude Code, etc.
local function is_temporary_edit()
  local cwd = vim.fn.getcwd() .. "/"
  for _, arg in ipairs(vim.fn.argv()) do
    local path = vim.fn.fnamemodify(arg, ":p")
    if path:find("/.git/", 1, true) then return true end
    if vim.startswith(path, "/tmp/") and not vim.startswith(path, cwd) then return true end
  end
  return false
end

return {
  "tpope/vim-obsession",
  lazy = false,
  init = function()
    -- Don't save empty or :terminal windows; they can't be restored usefully.
    vim.opt.sessionoptions:remove({ "blank", "terminal" })
  end,
  config = function()
    vim.api.nvim_create_autocmd("VimEnter", {
      nested = true,
      callback = function()
        -- Only in panes started by mtxsave; elsewhere Neovim behaves as before.
        if (vim.env.MTXSAVE_PROJECT or "") == "" then return end
        -- Not for scripts, or when another program opened Neovim as its editor.
        if #vim.api.nvim_list_uis() == 0 or is_temporary_edit() then return end
        -- A session restored with `nvim -S` already resumes tracking itself.
        if vim.g.this_obsession then return end
        local target = vim.v.this_session ~= "" and vim.v.this_session or "Session.vim"
        vim.cmd("Obsession " .. vim.fn.fnameescape(target))
      end,
    })
  end,
}
