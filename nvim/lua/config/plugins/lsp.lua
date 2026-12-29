-- Language servers. Install missing ones with :Mason, then restart Neovim.
-- server name -> executable it needs
local servers = {
  lua_ls = "lua-language-server",
  gopls = "gopls",
  bashls = "bash-language-server",
  jdtls = "jdtls",
  ruff = "ruff",
  clangd = "clangd",
}

return {
  "neovim/nvim-lspconfig",
  -- mason.nvim puts its bin directory on PATH, so it has to load first
  dependencies = { "mason-org/mason.nvim", "hrsh7th/cmp-nvim-lsp" },
  config = function()
    vim.lsp.config("*", {
      capabilities = require("cmp_nvim_lsp").default_capabilities(),
    })

    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          runtime = { version = "LuaJIT" },
          workspace = { checkThirdParty = false, library = vim.api.nvim_get_runtime_file("", true) },
          telemetry = { enable = false },
          diagnostics = { globals = { "vim" } },
        },
      },
    })

    for server, executable in pairs(servers) do
      if vim.fn.executable(executable) == 1 then
        vim.lsp.enable(server)
      end
    end
  end,
}
