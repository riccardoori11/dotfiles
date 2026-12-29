return {
  "nvim-telescope/telescope.nvim",
  tag = "0.1.8",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    require("telescope").setup({
      pickers = { find_files = { theme = "ivy" } },
    })
    vim.keymap.set({ "n", "v" }, "<leader>ff", require("telescope.builtin").find_files, { desc = "Find files" })
  end,
}
