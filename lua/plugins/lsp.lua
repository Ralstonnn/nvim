return {
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
      "WhoIsSethDaniel/mason-tool-installer.nvim",
    },
    opts = {
      ensure_installed = {},
    },
    config = function()
      local is_nixos = vim.uv.fs_stat("/etc/NIXOS") ~= nil
      local is_nix_darwin = vim.fn.has("mac") == 1 and vim.fn.executable("darwin-rebuild") == 1

      local lsps = {
        "vue_ls", -- NOTE: Last working version was 3.0.1 with next major update vue 2 support will be dropped
        "vtsls",
        "lua_ls",
        "eslint",
        "clangd",
        "cssls",
        "bashls",
        "emmet_ls",
        "tailwindcss",
        -- "typos_lsp", -- Spell checker, didn't like because it missed a lot of misspells
        "codebook", -- Spell checker
        "docker_compose_language_service",
        "dockerls",
      }


      if is_nixos or is_nix_darwin then
        vim.lsp.enable(lsps)
        vim.lsp.enable("nixd")
      else
        -- Install LSPs
        require("mason-lspconfig").setup({
          ensure_installed = lsps,
        })

        -- Install formatters, linters, etc..
        require("mason-tool-installer").setup({
          ensure_installed = {
            "buf",
            "stylua", -- Used to format Lua code
            "prettierd",
            "clang-format",
            "beautysh",
            "cpptools", -- C, CPP, RUST DAP
            "eslint_d",
          },
        })
      end
    end,
  },
  {
    -- `lazydev` configures Lua LSP for your Neovim config, runtime and plugins
    -- used for completion, annotations and signatures of Neovim apis
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        -- Load luvit types when the `vim.uv` word is found
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
}
