return {
  "hrsh7th/nvim-cmp",
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "hrsh7th/cmp-cmdline",
    "hrsh7th/cmp-vsnip",
    "hrsh7th/vim-vsnip",
  },
  config = function()
    local cmp = require("cmp")

    cmp.setup({
      preselect = cmp.PreselectMode.None, -- so the first Tab always takes the first suggestion
      snippet = {
        expand = function(args) vim.fn["vsnip#anonymous"](args.body) end,
      },
      mapping = cmp.mapping.preset.insert({
        -- Not <C-i>: terminals send the same key for it and Tab.
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
        -- Go down / up the list. Without a list, they work as normal keys.
        ["<Tab>"] = function(fallback)
          if cmp.visible() then cmp.select_next_item() else fallback() end
        end,
        ["<S-Tab>"] = function(fallback)
          if cmp.visible() then cmp.select_prev_item() else fallback() end
        end,
      }),
      -- The second group is only used when the first has no matches.
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "vsnip" },
      }, {
        { name = "buffer" },
      }),
    })

    cmp.setup.cmdline({ "/", "?" }, {
      mapping = cmp.mapping.preset.cmdline(),
      sources = { { name = "buffer" } },
    })

    cmp.setup.cmdline(":", {
      mapping = cmp.mapping.preset.cmdline(),
      sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
      matching = { disallow_symbol_nonprefix_matching = false },
    })
  end,
}
