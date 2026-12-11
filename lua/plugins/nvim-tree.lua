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
      -- NOTE: If you set view.width.min and nothing else the nvim-tree will auto-expand
      -- view = {
      --   width = {
      --     min = 30,
      --   },
      -- },
    },
  },
}
