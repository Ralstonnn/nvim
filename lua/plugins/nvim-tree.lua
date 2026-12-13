return {
  -- TODO: Before removing nvim-tree remove netrw disabling in lua/core/options.lua
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    lazy = false,
    keys = {
      { "<leader>nt", "<cmd>NvimTreeToggle<cr>", desc = "NvimTree Toggle" },
      { "<leader>nf", "<cmd>NvimTreeFindFile<cr>", desc = "NvimTree Reveal" },
    },
    opts = {
      on_attach = function(bufnr)
        require("nvim-tree.api").map.on_attach.default(bufnr)
        -- Let the global tab mappings handle Shift+H and Shift+L.
        vim.keymap.del("n", "H", { buffer = bufnr })
        vim.keymap.del("n", "L", { buffer = bufnr })
      end,
      view = {
        number = true,
        relativenumber = true,
        -- Set only width.min to let nvim-tree auto-expand.
        -- width = { min = 30 },
      },
    },
  },
}
