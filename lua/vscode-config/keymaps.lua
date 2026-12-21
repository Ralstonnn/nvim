local vscode = require("vscode")

local map = vim.keymap.set
local opts = { silent = true, remap = false }

-- Helper for executing VS Code commands
local function bind(keys, ...)
    local commands = { ... }

    map("n", keys, function()
        if #commands == 1 then
            vscode.action(commands[1])
        else
            for _, command in ipairs(commands) do
                vscode.call(command)
            end
        end
    end, opts)
end

-- General
bind("<leader>/", "actions.find")
bind("<leader><leader>", "workbench.action.showAllEditors")
bind("<leader>bt", "workbench.action.terminal.focus")
bind("<leader>ca", "editor.action.quickFix")
bind("<leader>f", "editor.action.formatDocument")
bind("<leader>T", "workbench.action.tasks.runTask")
bind("<leader>z", "workbench.action.toggleZenMode")

-- Git
bind("<leader>gbb", "gitlens.toggleFileBlame")
bind("<leader>gbd", "git.deleteBranch")
bind("<leader>gbs", "git.checkout")
bind("<leader>gdd", "git.openChange")
bind("<leader>gwc", "git-templater.commitPreformattedMessage")
bind("<leader>gi", "workbench.view.scm")
bind("<leader>gp", "git.push")
bind("<leader>gP", "git.pushForce")
bind("<leader>gt", "workbench.view.extension.git-worktree-manager")
bind("<leader>gu", "git.fetch", "git.pull")

-- Diagnostics
bind("<leader>len", "editor.action.marker.next")
bind("<leader>lep", "editor.action.marker.prev")
bind("]d", "editor.action.marker.next")
bind("[d", "editor.action.marker.prev")

-- Explorer
bind("<leader>nf", "workbench.files.action.showActiveFileInExplorer")
bind("<leader>nt", "workbench.view.explorer")

-- Refactoring
bind("<leader>rn", "editor.action.rename")

-- Search
bind("<leader>sf", "workbench.action.quickOpen")
bind("<leader>sg", "workbench.view.search")
bind("<leader>ss", "workbench.action.gotoSymbol")

-- Tabs
bind("<leader>tci", "workbench.action.closeActiveEditor")
bind("<leader>tco", "workbench.action.closeOtherEditors")
bind("<leader>tmn", "workbench.action.moveEditorRightInGroup")
bind("<leader>tmp", "workbench.action.moveEditorLeftInGroup")
bind("<leader>tn", "workbench.action.nextEditor")
bind("<leader>tp", "workbench.action.previousEditor")

-- Navigation
bind("<C-o>", "workbench.action.navigateBack")
bind("<C-i>", "workbench.action.navigateForward")

bind("<C-6>",
    "workbench.action.quickOpenPreviousRecentlyUsedEditorInGroup",
    "quickInput.accept"
)

-- References and definitions
bind("gr", "editor.action.goToReferences")
bind("gR", "references-view.findReferences")
bind("K", "editor.action.showDefinitionPreviewHover")

-- Center cursor after scrolling
map("n", "<c-d>", "<c-d>zz")
map("n", "<c-u>", "<c-u>zz")

-- Clear search highlighting
map("n", "<C-n>", "<cmd>nohlsearch<CR>")
map("n", "<Esc>", "<cmd>nohlsearch<CR><Esc>")
