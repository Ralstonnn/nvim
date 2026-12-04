return {
  sources = {
    smart = {
      multi = { "buffers", "files" },
    },
  },
  actions = {
    trouble_open = function(picker)
      require("trouble.sources.snacks").open(picker)
    end,
  },
  win = {
    -- input window
    input = {
      keys = {
        ["<c-q>"] = { "trouble_open", mode = { "i", "n" } },
        ["<c-a-s-h>"] = { "toggle_hidden", mode = { "i", "n" } },
      },
    },
    -- result list window
    list = {
      keys = {
        ["<c-q>"] = { "trouble_open", mode = { "i", "n" } },
        ["<c-a-s-h>"] = { "toggle_hidden", mode = { "i", "n" } },
      },
    },
  },
}
