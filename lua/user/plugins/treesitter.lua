-- Treesitter configuration for both VSCode and regular Neovim
return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  event = { "BufReadPost", "BufNewFile" },
  dependencies = {
    "nvim-treesitter/nvim-treesitter-textobjects",
  },
  config = function()
    -- Ensure treesitter loads after plugin initialization
    -- This workaround prevents module loading errors in VSCode
    vim.schedule(function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = {
          "lua",
          "vim",
          "vimdoc",
          "javascript",
          "typescript",
          "tsx",
          "json",
          "html",
          "css",
          "markdown",
          "markdown_inline",
          "python",
          "rust",
          "go",
          "c",
          "cpp",
          "yaml",
          "toml",
          "bash",
        },
        sync_install = false,
        auto_install = true,

        -- Conditional highlighting based on environment
        highlight = {
          enable = not vim.g.vscode, -- Disable in VSCode, enable in regular Neovim
          additional_vim_regex_highlighting = false,
        },

        -- Indentation (useful in both environments)
        indent = {
          enable = true,
        },

        -- Text objects (the main reason we want this in VSCode!)
        textobjects = {
          select = {
            enable = true,
            lookahead = true,
            keymaps = {
              ["af"] = "@function.outer",
              ["if"] = "@function.inner",
              ["ac"] = "@class.outer",
              ["ic"] = "@class.inner",
              ["aa"] = "@parameter.outer",
              ["ia"] = "@parameter.inner",
              ["ab"] = "@block.outer",
              ["ib"] = "@block.inner",
            },
          },
          move = {
            enable = true,
            set_jumps = true,
            goto_next_start = {
              ["]f"] = "@function.outer",
              ["]c"] = "@class.outer",
              ["]a"] = "@parameter.inner",
            },
            goto_next_end = {
              ["]F"] = "@function.outer",
              ["]C"] = "@class.outer",
              ["]A"] = "@parameter.inner",
            },
            goto_previous_start = {
              ["[f"] = "@function.outer",
              ["[c"] = "@class.outer",
              ["[a"] = "@parameter.inner",
            },
            goto_previous_end = {
              ["[F"] = "@function.outer",
              ["[C"] = "@class.outer",
              ["[A"] = "@parameter.inner",
            },
          },
        },

        -- Incremental selection (useful in both environments)
        incremental_selection = {
          enable = true,
          keymaps = {
            init_selection = "<leader>v",
            node_incremental = "<leader>v",
            scope_incremental = "<leader>V",
            node_decremental = "<bs>",
          },
        },

        -- Enable matchup integration if available
        matchup = {
          enable = true,
        },
      })
    end)
  end,
}