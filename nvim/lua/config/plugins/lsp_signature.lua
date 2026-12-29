
return {
  "ray-x/lsp_signature.nvim",
  event = "InsertEnter",
  opts = {
    debug = false,
    log_path = vim.fn.stdpath("cache") .. "/lsp_signature.log",
    verbose = false,
    bind = true,
    doc_lines = 10,
    max_height = 12,
    max_width = function()
      return math.floor(vim.api.nvim_win_get_width(0) * 0.8)
    end,
    wrap = true,
    floating_window = true,
    floating_window_above_cur_line = true,
    floating_window_off_x = 1,
    floating_window_off_y = 0,
    close_timeout = 4000,
    fix_pos = false,
    hint_enable = true,
    hint_prefix = "🐼 ",
    hint_scheme = "String",
    hi_parameter = "LspSignatureActiveParameter",
    handler_opts = {
      border = "rounded",
    },
    always_trigger = false,
    zindex = 200,
    timer_interval = 200,
    -- for convenience, set a toggle key if you like:
    toggle_key = '<M-x>',
  },
}
