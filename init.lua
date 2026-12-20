if vim.g.vscode then
    require("vscode-config.index")
else
    require("core")
    require("config.lazy")
    require("config.lsp.lsp") -- LspAttach command and keymaps
    require("macros")
end
