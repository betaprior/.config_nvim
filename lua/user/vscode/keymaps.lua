-- VSCode-specific keymaps
local keymap = vim.keymap.set

-- VSCode command integration using the vscode-neovim extension
local function vscode_action(action)
  return function()
    require('vscode').action(action)
  end
end

-- ═══════════════════════════════════════════════════════════════════════
-- VSCode-specific system clipboard operations (complement the common ones)
-- ═══════════════════════════════════════════════════════════════════════
keymap({"n", "v"}, "<leader>y", '"+y', { silent = true, desc = "Yank to system clipboard" })
keymap({"n", "v"}, "<leader>p", '"+p', { silent = true, desc = "Paste from system clipboard" })

-- VSCode-specific override for C-l (since VSCode might intercept it)
keymap("n", "<C-l>", "zz", { silent = false, desc = "Center current line" })


-- ═══════════════════════════════════════════════════════════════════════
-- VSCode Actions
-- ═══════════════════════════════════════════════════════════════════════

-- Override common keymaps for VSCode-specific functionality
keymap("n", "<leader><leader>", "", {
  callback = vscode_action('workbench.action.quickOpen'),
  silent = true,
  desc = "VSCode omni-search (Cmd+P)"
})

-- Duplicate binding for <leader><leader> using local leader (,b)
keymap("n", "<localleader>b", "", {
  callback = vscode_action('workbench.action.quickOpen'),
  silent = true,
  desc = "VSCode omni-search (alternative binding)"
})

-- Additional duplicate bindings for ergonomic testing
keymap("n", "<leader>,", "", {
  callback = vscode_action('workbench.action.quickOpen'),
  silent = true,
  desc = "VSCode omni-search (space-comma)"
})

keymap("n", "<localleader><leader>", "", {
  callback = vscode_action('workbench.action.quickOpen'),
  silent = true,
  desc = "VSCode omni-search (comma-space)"
})

keymap({"n", "v"}, "<leader>/", "", {
  callback = vscode_action('workbench.action.findInFiles'),
  silent = true,
  desc = "Find in files"
})

-- General VSCode commands
keymap({"n", "v"}, "<leader>ot", "", {
  callback = vscode_action('workbench.action.terminal.toggleTerminal'),
  silent = true,
  desc = "Toggle terminal"
})
keymap({"n", "v"}, "<leader>b", "", {
  callback = vscode_action('editor.debug.action.toggleBreakpoint'),
  silent = true,
  desc = "Toggle breakpoint"
})
-- Note: <leader>d is used for "delete without yanking" in common keymaps
-- For VSCode hover, we use a different key
keymap({"n", "v"}, "<leader>k", "", {
  callback = vscode_action('editor.action.showHover'),
  silent = true,
  desc = "Show hover information"
})
keymap({"n", "v"}, "<leader>a", "", {
  callback = vscode_action('editor.action.quickFix'),
  silent = true,
  desc = "Quick fix"
})
keymap({"n", "v"}, "<leader>sp", "", {
  callback = vscode_action('workbench.actions.view.problems'),
  silent = true,
  desc = "Show problems"
})
keymap({"n", "v"}, "<leader>cn", "", {
  callback = vscode_action('notifications.clearAll'),
  silent = true,
  desc = "Clear notifications"
})
keymap({"n", "v"}, "<leader>ff", "", {
  callback = vscode_action('workbench.action.quickOpen'),
  silent = true,
  desc = "Quick open files"
})
keymap({"n", "v"}, "<leader>cp", "", {
  callback = vscode_action('workbench.action.showCommands'),
  silent = true,
  desc = "Command palette"
})

-- ═══════════════════════════════════════════════════════════════════════
-- Development Tools & Extensions
-- ═══════════════════════════════════════════════════════════════════════

-- DevMate (code-compose) bindings
keymap({"n", "v"}, "<leader>oi", "", {
  callback = vscode_action('code-compose.show-inline-chat'),
  silent = true,
  desc = "Open devmate inline"
})
keymap({"n", "v"}, "<leader>od", "", {
  callback = vscode_action('code-compose.chat.toggle'),
  silent = true,
  desc = "Toggle devmate"
})

-- Additional command palette binding
keymap({"n", "v"}, "<leader>oc", "", {
  callback = vscode_action('workbench.action.showCommands'),
  silent = true,
  desc = "Open command palette"
})

-- Yazi file manager toggle
keymap({"n", "v"}, "<leader>.", "", {
  callback = vscode_action('yazi-vscode.toggle'),
  silent = true,
  desc = "Toggle Yazi file manager"
})

-- Open terminal in current file directory
keymap({"n", "v"}, "<leader>oT", "", {
  callback = function()
    require('vscode').action('workbench.action.terminal.new', {
      args = { cwd = "${fileDirname}" }
    })
  end,
  silent = true,
  desc = "Open terminal in current file directory"
})

-- BigGrep search
keymap({"n", "v"}, "<leader>os", "", {
  callback = vscode_action('nuclide-biggrep:quick-search'),
  silent = true,
  desc = "BigGrep pane"
})

-- Navigation
-- Note: g; is available natively via VSCode Neovim extension
-- keymap("n", "g;", "", {
--   callback = vscode_action('workbench.action.navigateToLastEditLocation'),
--   silent = true,
--   desc = "Go to last edit location"
-- })
keymap({"n", "v"}, "<leader>pr", "", {
  callback = vscode_action('code-runner.run'),
  silent = true,
  desc = "Run code"
})
keymap({"n", "v"}, "<leader>fd", "", {
  callback = vscode_action('editor.action.formatDocument'),
  silent = true,
  desc = "Format document"
})

-- ═══════════════════════════════════════════════════════════════════════
-- Harpoon Integration
-- ═══════════════════════════════════════════════════════════════════════

keymap({"n", "v"}, "<leader>ha", "", {
  callback = vscode_action('vscode-harpoon.addEditor'),
  silent = true,
  desc = "Harpoon add editor"
})
keymap({"n", "v"}, "<leader>ho", "", {
  callback = vscode_action('vscode-harpoon.editorQuickPick'),
  silent = true,
  desc = "Harpoon quick pick"
})
keymap({"n", "v"}, "<leader>he", "", {
  callback = vscode_action('vscode-harpoon.editEditors'),
  silent = true,
  desc = "Harpoon edit editors"
})

-- Harpoon navigation (1-9)
for i = 1, 9 do
  keymap({"n", "v"}, "<leader>h" .. i, "", {
    callback = vscode_action('vscode-harpoon.gotoEditor' .. i),
    silent = true,
    desc = "Harpoon goto editor " .. i
  })
end

-- ═══════════════════════════════════════════════════════════════════════
-- Project Manager Integration
-- ═══════════════════════════════════════════════════════════════════════

keymap({"n", "v"}, "<leader>pa", "", {
  callback = vscode_action('projectManager.saveProject'),
  silent = true,
  desc = "Project save"
})
keymap({"n", "v"}, "<leader>po", "", {
  callback = vscode_action('projectManager.listProjectsNewWindow'),
  silent = true,
  desc = "Project open"
})
keymap({"n", "v"}, "<leader>pe", "", {
  callback = vscode_action('projectManager.editProjects'),
  silent = true,
  desc = "Project edit"
})

-- ═══════════════════════════════════════════════════════════════════════
-- Additional VSCode Features
-- ═══════════════════════════════════════════════════════════════════════

-- UI toggles
keymap({"n", "v"}, "<leader>ts", "", {
  callback = vscode_action('workbench.action.toggleSidebarVisibility'),
  silent = true,
  desc = "Toggle sidebar"
})
keymap({"n", "v"}, "<leader>z", "", {
  callback = vscode_action('editor.action.toggleZenMode'),
  silent = true,
  desc = "Toggle zen mode"
})

-- Search and replace
keymap({"n", "v"}, "<leader>fs", "", {
  callback = vscode_action('workbench.action.files.save'),
  silent = true,
  desc = "Quick save file"
})
keymap({"n", "v"}, "<leader>fr", "", {
  callback = vscode_action('editor.action.startFindReplaceAction'),
  silent = true,
  desc = "Find and replace"
})

-- Code actions
keymap({"n", "v"}, "<leader>fc", "", {
  callback = vscode_action('editor.action.commentLine'),
  silent = true,
  desc = "Toggle comment"
})
keymap({"n", "v"}, "<leader>rn", "", {
  callback = vscode_action('editor.action.rename'),
  silent = true,
  desc = "Rename symbol"
})

-- Navigation
keymap({"n", "v"}, "<leader>gd", "", {
  callback = vscode_action('editor.action.revealDefinition'),
  silent = true,
  desc = "Go to definition"
})
keymap({"n", "v"}, "<leader>gt", "", {
  callback = vscode_action('editor.action.goToTypeDefinition'),
  silent = true,
  desc = "Go to type definition"
})
keymap({"n", "v"}, "<leader>gr", "", {
  callback = vscode_action('references-view.findReferences'),
  silent = true,
  desc = "Find references"
})

-- Version control
keymap({"n", "v"}, "<leader>g", "", {
  callback = vscode_action('fb-hg.toggle-interactive-smartlog'),
  silent = true,
  desc = "Toggle interactive smartlog"
})

-- ═══════════════════════════════════════════════════════════════════════
-- Buffer/Editor Management
-- ═══════════════════════════════════════════════════════════════════════

-- Switch to last buffer (Alt-Tab style toggle) - same as Ctrl+Tab
keymap({"n", "v"}, "<leader><tab>", "", {
  callback = vscode_action('workbench.action.quickOpenPreviousRecentlyUsedEditorInGroup'),
  silent = true,
  desc = "Switch to previous editor (Ctrl+Tab behavior)"
})

-- Alternative: Try tab switching if the above doesn't work well
-- keymap({"n", "v"}, "<leader><tab>", "", {
--   callback = vscode_action('workbench.action.previousEditor'),
--   silent = true,
--   desc = "Switch to previous editor (tab-like)"
-- })

-- Keep native Vim alternate buffer behavior
-- Note: <C-^> should work natively in VSCode Neovim for true buffer toggle

-- ═══════════════════════════════════════════════════════════════════════
-- Emacs-style Window Splitting
-- ═══════════════════════════════════════════════════════════════════════

-- Emacs-style horizontal split (C-x 2)
keymap({"n", "v"}, "<C-x>2", "", {
  callback = vscode_action('workbench.action.splitEditorDown'),
  silent = true,
  desc = "Split window horizontally"
})

-- Emacs-style vertical split (C-x 3)
keymap({"n", "v"}, "<C-x>3", "", {
  callback = vscode_action('workbench.action.splitEditorRight'),
  silent = true,
  desc = "Split window vertically"
})
