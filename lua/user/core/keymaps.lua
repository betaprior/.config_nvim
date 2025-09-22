local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- ═══════════════════════════════════════════════════════════════════════
-- COMMON KEYMAPS (Both VSCode and Regular Neovim)
-- ═══════════════════════════════════════════════════════════════════════

-- Clear search highlights
keymap("n", "<Esc>", "<cmd>nohlsearch<CR>", { noremap = true, silent = true, desc = "Clear search highlights" })

-- Stay in indent mode
keymap("v", "<", "<gv", { noremap = true, silent = true, desc = "Indent left" })
keymap("v", ">", ">gv", { noremap = true, silent = true, desc = "Indent right" })

-- Move text up and down (more universal versions)
keymap("v", "J", ":m '>+1<CR>gv=gv", { noremap = true, silent = true, desc = "Move selection down" })
keymap("v", "K", ":m '<-2<CR>gv=gv", { noremap = true, silent = true, desc = "Move selection up" })
keymap("x", "J", ":move '>+1<CR>gv-gv", { noremap = true, silent = true, desc = "Move selection down" })
keymap("x", "K", ":move '<-2<CR>gv-gv", { noremap = true, silent = true, desc = "Move selection up" })

-- Maintain cursor position when joining lines
keymap("n", "J", "mzJ`z", { noremap = true, silent = true, desc = "Join lines" })

-- Center cursor when navigating
keymap("n", "<C-d>", "<C-d>zz", { noremap = true, silent = true, desc = "Scroll down and center" })
keymap("n", "<C-u>", "<C-u>zz", { noremap = true, silent = true, desc = "Scroll up and center" })
keymap("n", "n", "nzzzv", { noremap = true, silent = true, desc = "Next search result" })
keymap("n", "N", "Nzzzv", { noremap = true, silent = true, desc = "Previous search result" })

-- Paste without overwriting register
keymap("v", "p", '"_dP', { noremap = true, silent = true, desc = "Paste without overwriting register" })

-- Delete without yanking
keymap({ "n", "v" }, "<leader>d", '"_d', { noremap = true, silent = true, desc = "Delete without yanking" })

-- System clipboard operations (complementary to VSCode-specific ones)
keymap("n", "<leader>Y", '"+Y', { noremap = true, silent = true, desc = "Yank line to system clipboard" })
keymap({ "n", "v" }, "<leader>P", '"+P', { noremap = true, silent = true, desc = "Paste before from system clipboard" })
keymap({ "n", "v" }, "<leader>yy", '"+yy', { noremap = true, silent = true, desc = "Yank line to system clipboard" })

-- Replace word under cursor
keymap("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { noremap = true, silent = true, desc = "Replace word under cursor" })

-- Quick save and quit
keymap("n", "<leader>w", "<cmd>w<CR>", { noremap = true, silent = true, desc = "Save file" })
keymap("n", "<leader>q", "<cmd>q<CR>", { noremap = true, silent = true, desc = "Quit" })
keymap("n", "<leader>Q", "<cmd>qa!<CR>", { noremap = true, silent = true, desc = "Force quit all" })

-- Alternative comment binding - Alt+; acts as gcc (normal mode only)
keymap("n", "<M-;>", function()
  require("mini.comment").toggle_lines(vim.fn.line("."), vim.fn.line("."))
end, { noremap = true, silent = true, desc = "Toggle comment on current line (Alt+;)" })

-- Helper function to clean remote paths
local function clean_remote_path(filepath)
  if filepath:match("^vscode%-remote://") then
    -- Strip everything up to and including the rightmost slash after vscode-remote://
    return filepath:match("vscode%-remote://[^/]*(/.*)") or filepath
  end
  return filepath
end

-- Copy current file path (only in regular Neovim, VSCode handles this natively)
if not vim.g.vscode then
  keymap("n", "<C-c>n", function()
    local filepath = vim.api.nvim_buf_get_name(0)
    if filepath and filepath ~= '' then
      local cleaned_path = clean_remote_path(filepath)
      vim.fn.setreg('+', cleaned_path)
      print('Copied: ' .. vim.fs.basename(cleaned_path))
    else
      print('No file to copy')
    end
  end, { noremap = true, silent = true, desc = "Copy current file path to clipboard" })
end

-- Copy full path (absolute)
keymap('n', '<leader>cp', function()
  local filepath = vim.fn.expand("%:p")
  local cleaned_path = clean_remote_path(filepath)
  vim.fn.setreg('+', cleaned_path)
  print('Copied full path: ' .. cleaned_path)
end, { desc = "Copy full file path" })

keymap('n', '<leader>cP', function()
  local filepath = vim.fn.expand("%:p")
  local cleaned_path = clean_remote_path(filepath)
  vim.fn.setreg('+', cleaned_path)
  print('Copied full path: ' .. cleaned_path)
end, { desc = "Copy full file path" })

-- Copy relative path
keymap('n', '<leader>cr', function()
  local filepath = vim.fn.expand("%")
  local cleaned_path = clean_remote_path(filepath)
  vim.fn.setreg('+', cleaned_path)
  print('Copied relative path: ' .. cleaned_path)
end, { desc = "Copy relative file path" })


-- Center current line (Emacs-style C-l)
keymap("n", "<C-l>", "zz", { noremap = true, silent = true, desc = "Center current line" })

-- ═══════════════════════════════════════════════════════════════════════
-- ENVIRONMENT-SPECIFIC KEYMAPS
-- ═══════════════════════════════════════════════════════════════════════

if vim.g.vscode then
  -- VSCode Neovim
  require("user.vscode.keymaps")
else
  -- Regular Neovim specific keymaps

  -- Window navigation
  keymap("n", "<C-h>", "<C-w>h", opts)
  keymap("n", "<C-j>", "<C-w>j", opts)
  keymap("n", "<C-k>", "<C-w>k", opts)
  -- Note: <C-l> is mapped to center line in common keymaps section

  -- Resize windows with arrows
  keymap("n", "<C-Up>", ":resize -2<CR>", opts)
  keymap("n", "<C-Down>", ":resize +2<CR>", opts)
  keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts)
  keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts)

  -- Buffer navigation
  keymap("n", "<S-l>", ":bnext<CR>", opts)
  keymap("n", "<S-h>", ":bprevious<CR>", opts)
  keymap("n", "<leader>bd", ":bdelete<CR>", opts)

  -- Quick fix navigation
  keymap("n", "<leader>cn", "<cmd>cnext<CR>zz", opts)
  keymap("n", "<leader>cp", "<cmd>cprev<CR>zz", opts)
  keymap("n", "<leader>co", "<cmd>copen<CR>", opts)
  keymap("n", "<leader>cc", "<cmd>cclose<CR>", opts)

  -- Location list navigation
  keymap("n", "<leader>ln", "<cmd>lnext<CR>zz", opts)
  keymap("n", "<leader>lp", "<cmd>lprev<CR>zz", opts)
  keymap("n", "<leader>lo", "<cmd>lopen<CR>", opts)
  keymap("n", "<leader>lc", "<cmd>lclose<CR>", opts)

  -- Make file executable
  keymap("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

  -- Split windows
  keymap("n", "<leader>sv", "<C-w>v", opts) -- split vertically
  keymap("n", "<leader>sh", "<C-w>s", opts) -- split horizontally
  keymap("n", "<leader>se", "<C-w>=", opts) -- make splits equal width
  keymap("n", "<leader>sx", "<cmd>close<CR>", opts) -- close current split

  -- Tab management
  keymap("n", "<leader>to", "<cmd>tabnew<CR>", opts) -- open new tab
  keymap("n", "<leader>tx", "<cmd>tabclose<CR>", opts) -- close current tab
  keymap("n", "<leader>tn", "<cmd>tabn<CR>", opts) -- next tab
  keymap("n", "<leader>tp", "<cmd>tabp<CR>", opts) -- previous tab
end
