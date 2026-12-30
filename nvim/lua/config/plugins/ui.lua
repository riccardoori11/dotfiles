-- Icons are off because Nimbus Mono PS has no Nerd Font symbols.
return {
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = {
      options = {
        theme = "tokyonight",
        icons_enabled = false,
        section_separators = "",
        component_separators = "|",
        globalstatus = true,
      },
      sections = {
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "lsp_status", "filetype" },
      },
    },
  },
  {
    -- Press <Space> and wait to see the available shortcuts.
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      icons = {
        mappings = false,
        breadcrumb = ">",
        separator = "->",
        group = "+",
        ellipsis = "...",
        keys = {
          Up = "Up ", Down = "Down ", Left = "Left ", Right = "Right ",
          C = "Ctrl+", M = "Alt+", D = "Super+", S = "Shift+",
          CR = "Enter ", Esc = "Esc ", NL = "Enter ", BS = "Backspace ",
          Space = "Space ", Tab = "Tab ",
          ScrollWheelDown = "ScrollDown ", ScrollWheelUp = "ScrollUp ",
          F1 = "F1", F2 = "F2", F3 = "F3", F4 = "F4", F5 = "F5", F6 = "F6",
          F7 = "F7", F8 = "F8", F9 = "F9", F10 = "F10", F11 = "F11", F12 = "F12",
        },
      },
      spec = {
        { "<leader>d", group = "debug" },
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
      },
    },
  },
}
