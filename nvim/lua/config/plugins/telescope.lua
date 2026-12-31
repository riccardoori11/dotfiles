return {
  "nvim-telescope/telescope.nvim",
  tag = "v0.2.2",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    require("telescope").setup({
      pickers = { find_files = { theme = "ivy" } },
    })
    vim.keymap.set({ "n", "v" }, "<leader>ff", require("telescope.builtin").find_files, { desc = "Find files" })
    vim.keymap.set("n", "<leader>fg", require("telescope.builtin").live_grep, { desc = "Search text in project" })
    vim.keymap.set("n", "<leader>fb", require("telescope.builtin").buffers, { desc = "Open buffers" })
    vim.keymap.set("n", "<leader>fr", require("telescope.builtin").oldfiles, { desc = "Recent files" })
    vim.keymap.set("n", "<leader>fs", require("telescope.builtin").lsp_document_symbols, { desc = "Symbols in file" })
    vim.keymap.set("n", "<leader>fh", require("telescope.builtin").help_tags, { desc = "Help" })
  end,
}
