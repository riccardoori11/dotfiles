vim.g.mapleader = " "
local keymap = vim.keymap.set

vim.api.nvim_create_user_command("First", function(opts)
	local text = opts.args
	local quote = text:sub(1, 1)
	if (quote == '"' or quote == "'") and text:sub(-1) == quote then
		text = text:sub(2, -2)
	end
	if text == "" then
		vim.notify("Enter text to search for", vim.log.levels.WARN)
		return
	end
	local pattern = "\\V" .. vim.fn.escape(text, "\\")
	local cursor = vim.api.nvim_win_get_cursor(0)
	vim.api.nvim_win_set_cursor(0, { 1, 0 })
	local ok, match = pcall(vim.fn.search, pattern, "cW")
	if not ok or match == 0 then
		vim.api.nvim_win_set_cursor(0, cursor)
		vim.notify(ok and ("Text not found: " .. text) or match, vim.log.levels.WARN)
		return
	end
	vim.fn.setreg("/", pattern)
	vim.fn.histadd("/", pattern)
	vim.v.searchforward = 1
	vim.v.hlsearch = 1
end, { nargs = 1, desc = "Find the first occurrence of text in the file", force = true })

-- User commands must start with a capital letter; allow typing :first as well.
vim.cmd([[cnoreabbrev <expr> first getcmdtype() == ':' && getcmdline() ==# 'first' && getcmdpos() == 6 ? 'First' : 'first']])

-- :W saves like :w (otherwise it is short for :WhichKey and opens the menu)
vim.cmd("command! -bang -nargs=* -complete=file W w<bang> <args>")

-- Editing
keymap({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })
keymap({ "n", "v" }, "<leader>k", "g_", { desc = "End of line" })
keymap({ "n", "v" }, "<leader>q", "^", { desc = "Start of line" })
keymap({ "n", "v" }, "<leader>s", ":source<CR>", { desc = "Source file or selection" })
keymap({ "n", "v" }, "<leader>o", "o<Esc>", { desc = "Open line below" })
keymap({ "i", "n", "v" }, "<leader><CR>", "<del>", { desc = "Delete character" })
keymap({ "n", "v" }, "<leader>u", "i/**/", { desc = "Insert block comment" })
keymap("n", "<leader>r", "<cmd>e!<CR>", { desc = "Reload file, discarding changes" })

-- Diagnostics
keymap("n", "gK", function()
	vim.diagnostic.config({ virtual_lines = not vim.diagnostic.config().virtual_lines })
end, { desc = "Toggle diagnostic virtual lines" })

keymap("n", "grq", function()
	vim.diagnostic.setqflist({ open = false })
	pcall(vim.cmd.cc)
end, { desc = "Send diagnostics to quickfix" })

-- Quickfix
keymap("n", "<leader>p", function()
	vim.cmd(vim.fn.getqflist({ winid = 0 }).winid ~= 0 and "cclose" or "copen")
end, { desc = "Toggle quickfix" })
keymap("n", "<leader>n", function() pcall(vim.cmd.cnext) end, { desc = "Next quickfix item" })
keymap("n", "<leader>b", function() pcall(vim.cmd.cprev) end, { desc = "Previous quickfix item" })

-- File tree
keymap("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file tree" })
