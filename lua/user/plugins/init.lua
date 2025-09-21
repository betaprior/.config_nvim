-- Main plugins configuration
return {
  -- Essential plugins that work in both VSCode and regular Neovim
  { "nvim-lua/plenary.nvim", lazy = true },

  -- Better default mappings
  {
    "tpope/vim-sleuth", -- Detect tabstop and shiftwidth automatically
    event = "BufReadPre",
  },

  -- Surround motions
  {
    "tpope/vim-surround",
    event = { "BufReadPost", "BufNewFile" },
  },

  -- Better repeat with .
  {
    "tpope/vim-repeat",
    event = "VeryLazy",
  },

  -- Comment toggle
  {
    "numToStr/Comment.nvim",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("Comment").setup({
        -- Add any Comment.nvim configuration here
        pre_hook = nil,
        post_hook = nil,
      })
    end,
  },

  -- Better text objects
  {
    "echasnovski/mini.ai",
    event = "VeryLazy",
    config = function()
      require("mini.ai").setup()
    end,
  },

  -- Auto pairs
  {
    "echasnovski/mini.pairs",
    event = "InsertEnter",
    config = function()
      require("mini.pairs").setup()
    end,
  },

  -- Better f/F and t/T motions
  {
    "ggandor/leap.nvim",
    enabled = not vim.g.vscode, -- Disable in VSCode as it doesn't work well
    keys = {
      { "s", mode = { "n", "x", "o" }, desc = "Leap forward to" },
      { "S", mode = { "n", "x", "o" }, desc = "Leap backward to" },
      { "gs", mode = { "n", "x", "o" }, desc = "Leap from windows" },
    },
    config = function()
      require("leap").add_default_mappings()
    end,
  },

  -- Which-key (won't work in vscode but there are hacks); see
  -- https://github.com/folke/which-key.nvim/pull/962
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    config = function()
      require("which-key").setup({
        plugins = {
          spelling = true,
        },
      })
    end,
  },

  -- Treesitter (works in both VSCode and regular Neovim)
  require("user.plugins.treesitter"),

  -- Load VSCode-specific or regular Neovim plugins
  vim.g.vscode and require("user.plugins.vscode") or require("user.plugins.editor"),
}
