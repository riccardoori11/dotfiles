-- Syntax colouring. The main branch needs Neovim 0.12+ and tree-sitter-cli.
local languages = {
  "c", "cpp", "cmake", "make", "bash", "python", "go", "java",
  "lua", "vim", "vimdoc", "query", "json", "markdown", "markdown_inline",
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  lazy = false,
  config = function()
    require("nvim-treesitter").install(languages) -- does nothing if already installed

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("treesitter-highlight", { clear = true }),
      callback = function(args)
        local language = vim.treesitter.language.get_lang(args.match)
        if vim.tbl_contains(languages, language) then
          pcall(vim.treesitter.start, args.buf, language) -- the parser may still be installing
        end
      end,
    })
  end,
}
