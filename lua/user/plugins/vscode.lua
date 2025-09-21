-- VSCode-specific plugins
return {
  -- VSCode Neovim integration
  {
    "vscode-neovim/vscode-multi-cursor.nvim",
    event = "VeryLazy",
    cond = vim.g.vscode,
    config = function()
      require("vscode-multi-cursor").setup({
        default_mappings = true,
        -- You can add custom cursor mappings here if needed
      })
    end,
  },

  -- Additional text objects that work well in VSCode
  {
    "chrisgrieser/nvim-various-textobjs",
    event = "VeryLazy",
    config = function()
      require("various-textobjs").setup({
        useDefaultKeymaps = true,
      })
    end,
  },

  -- Better increment/decrement
  {
    "monaqa/dial.nvim",
    keys = {
      { "<C-a>", mode = { "n", "v" } },
      { "<C-x>", mode = { "n", "v" } },
    },
    config = function()
      local augend = require("dial.augend")
      require("dial.config").augends:register_group({
        default = {
          augend.integer.alias.decimal,
          augend.integer.alias.hex,
          augend.date.alias["%Y/%m/%d"],
          augend.constant.alias.bool,
          augend.semver.alias.semver,
          augend.constant.new({
            elements = { "let", "const" },
            word = true,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "&&", "||" },
            word = false,
            cyclic = true,
          }),
        },
      })

      vim.keymap.set("n", "<C-a>", require("dial.map").inc_normal(), { noremap = true })
      vim.keymap.set("n", "<C-x>", require("dial.map").dec_normal(), { noremap = true })
      vim.keymap.set("v", "<C-a>", require("dial.map").inc_visual(), { noremap = true })
      vim.keymap.set("v", "<C-x>", require("dial.map").dec_visual(), { noremap = true })
    end,
  },


  -- Exchange operator (cx)
  {
    "tommcdo/vim-exchange",
    keys = {
      { "cx", mode = { "n", "v" } },
      { "cxx", mode = "n" },
      { "X", mode = "v" },
      { "cxc", mode = "n" },
    },
  },

  -- Replace with register
  {
    "vim-scripts/ReplaceWithRegister",
    keys = {
      { "gr", mode = { "n", "v" } },
      { "grr", mode = "n" },
    },
  },

  -- Better % matching
  {
    "andymass/vim-matchup",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      vim.g.matchup_matchparen_offscreen = { method = "popup" }
      vim.g.matchup_matchparen_deferred = 1
    end,
  },


  -- Text case conversion
  {
    "johmsalas/text-case.nvim",
    keys = {
      { "ga", mode = { "n", "v" }, desc = "Text case" },
    },
    config = function()
      require("textcase").setup({})
    end,
  },
}