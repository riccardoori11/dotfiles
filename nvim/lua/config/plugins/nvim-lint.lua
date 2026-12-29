return {
  "mfussenegger/nvim-lint",
  event = { "BufNewFile", "BufReadPre" },
  config = function()
    local lint = require("lint")
    lint.linters_by_ft = {
      fish = { "fish" },
      go = { "golangcilint" },
      bash = { "bash" },
      sh = { "bash" },
    }

    -- Only run linters that are installed.
    local function run()
      local names = vim.tbl_filter(function(name)
        local linter = lint.linters[name]
        if type(linter) == "function" then linter = linter() end
        local cmd = linter and linter.cmd
        if type(cmd) == "function" then cmd = cmd() end
        return cmd ~= nil and vim.fn.executable(cmd) == 1
      end, lint.linters_by_ft[vim.bo.filetype] or {})
      if #names > 0 then lint.try_lint(names) end
    end

    vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
      group = vim.api.nvim_create_augroup("nvim-lint", { clear = true }),
      callback = run,
    })
  end,
}
