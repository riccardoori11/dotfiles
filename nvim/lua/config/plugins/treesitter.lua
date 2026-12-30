return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master", -- the main branch needs Neovim 0.12
  build = ":TSUpdate",
  lazy = false,
  main = "nvim-treesitter.configs",
  opts = {
    ensure_installed = {
      "c", "cpp", "cmake", "make", "bash", "python", "go", "java",
      "lua", "vim", "vimdoc", "query", "json", "markdown", "markdown_inline",
    },
    highlight = { enable = true },
  },
}
