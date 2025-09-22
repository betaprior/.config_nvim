-- Main plugins configuration
return {
  -- Essential plugins that work in both VSCode and regular Neovim
  { "nvim-lua/plenary.nvim", lazy = true },

  -- Better default mappings
  {
    "tpope/vim-sleuth", -- Detect tabstop and shiftwidth automatically
    event = "BufReadPre",
  },

  -- Surround motions (replaced by mini.surround)
  -- {
  --   "tpope/vim-surround",
  --   event = { "BufReadPost", "BufNewFile" },
  -- },

  -- Better repeat with .
  {
    "tpope/vim-repeat",
    event = "VeryLazy",
  },

  -- Comment toggle (replaced by mini.comment)
  -- {
  --   "numToStr/Comment.nvim",
  --   event = { "BufReadPost", "BufNewFile" },
  --   config = function()
  --     require("Comment").setup({
  --       -- Add any Comment.nvim configuration here
  --       pre_hook = nil,
  --       post_hook = nil,
  --     })
  --   end,
  -- },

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

  -- Surround motions (mini version)
  {
    "echasnovski/mini.surround",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("mini.surround").setup({
        -- Configuration here, or leave empty to use defaults
        mappings = {
          add = "sa", -- Add surrounding in Normal and Visual modes
          delete = "sd", -- Delete surrounding
          find = "sf", -- Find surrounding (to the right)
          find_left = "sF", -- Find surrounding (to the left)
          highlight = "sh", -- Highlight surrounding
          replace = "sr", -- Replace surrounding
          update_n_lines = "sn", -- Update `n_lines`
        },
      })
    end,
  },

  -- Comment plugin (mini version)
  {
    "echasnovski/mini.comment",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("mini.comment").setup({
        -- Options which control module behavior
        options = {
          -- Function to compute custom 'commentstring' (optional)
          custom_commentstring = nil,
          -- Whether to ignore blank lines when adding comment
          ignore_blank_line = false,
          -- Whether to recognize as comment only lines without indent
          start_of_line = false,
          -- Whether to ensure single space pad for comment parts
          pad_comment_parts = true,
        },
        -- Module mappings. Use `''` (empty string) to disable one.
        mappings = {
          -- Toggle comment (like `gcip` - comment inner paragraph) for both
          -- Normal and Visual modes
          comment = 'gc',
          -- Toggle comment on current line
          comment_line = 'gcc',
          -- Toggle comment on visual selection
          comment_visual = 'gc',
          -- Define 'comment' textobject (like `dgc` - delete whole comment block)
          textobject = 'gc',
        },
      })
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

  -- Hop motion plugin
  {
    "smoka7/hop.nvim",
    version = "*",
    keys = {
      -- Regular hop to line (instant)
      {
        "gsj",
        "<cmd>HopLine<cr>",
        mode = "n",
        desc = "Hop to line"
      },
      -- Operator-pending mode for things like ygsj, dgsj, etc.
      {
        "gsj",
        "<cmd>HopLine<cr>",
        mode = "o",
        desc = "Hop to line (operator-pending)"
      },
      -- Visual mode
      {
        "gsj",
        "<cmd>HopLine<cr>",
        mode = "x",
        desc = "Hop to line (visual)"
      },
      -- Hop and yank line (different key to avoid timeout)
      {
        "gsy",
        function()
          -- Store current cursor position
          local original_pos = vim.api.nvim_win_get_cursor(0)

          -- Execute HopLine and wait for completion
          vim.cmd("HopLine")

          -- Schedule the yank action to happen after hop completes
          vim.schedule(function()
            local new_pos = vim.api.nvim_win_get_cursor(0)
            if new_pos[1] ~= original_pos[1] then  -- Only if we actually moved
              -- Yank the line we hopped to
              vim.cmd("normal! yy")
              -- Jump back to original position
              vim.api.nvim_win_set_cursor(0, original_pos)
              print("Yanked line " .. new_pos[1] .. " (stayed at line " .. original_pos[1] .. ")")
            end
          end)
        end,
        mode = "n",
        desc = "Hop and yank line"
      },
      -- Hop and delete line (different key to avoid timeout)
      {
        "gsd",
        function()
          -- Store current cursor position (for printing only)
          local original_pos = vim.api.nvim_win_get_cursor(0)

          -- Execute HopLine and wait for completion
          vim.cmd("HopLine")

          -- Schedule the delete action to happen after hop completes
          vim.schedule(function()
            local new_pos = vim.api.nvim_win_get_cursor(0)
            if new_pos[1] ~= original_pos[1] then  -- Only if we actually moved
              -- Delete the line we hopped to
              vim.cmd("normal! dd")
              print("Deleted line " .. new_pos[1])
              -- Note: We stay at the deletion point for delete operations
            end
          end)
        end,
        mode = "n",
        desc = "Hop and delete line"
      },
      -- Alternative gsk binding (same as gsj, replaces flash)
      {
        "gsk",
        "<cmd>HopLine<cr>",
        mode = "n",
        desc = "Hop to line (same as gsj)"
      },
      -- Local leader bindings
      {
        ",j",
        "<cmd>HopLine<cr>",
        mode = "n",
        desc = "Hop to line (local leader)"
      },
      {
        ",J",
        function()
          -- Store current cursor position
          local original_pos = vim.api.nvim_win_get_cursor(0)

          -- Execute HopLine and wait for completion
          vim.cmd("HopLine")

          -- Schedule the yank action to happen after hop completes
          vim.schedule(function()
            local new_pos = vim.api.nvim_win_get_cursor(0)
            if new_pos[1] ~= original_pos[1] then  -- Only if we actually moved
              -- Yank the line we hopped to
              vim.cmd("normal! yy")
              -- Jump back to original position
              vim.api.nvim_win_set_cursor(0, original_pos)
              print("Yanked line " .. new_pos[1] .. " (stayed at line " .. original_pos[1] .. ")")
            end
          end)
        end,
        mode = "n",
        desc = "Hop and yank line (local leader)"
      },
    },
    config = function()
      require("hop").setup({
        keys = "etovxqpdygfblzhckisuran",
        jump_on_sole_occurrence = true,
      })
    end,
  },

  -- Flash motion plugin
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    keys = {
      -- Flash integration with standard search
      {
        "<c-s>",
        mode = { "c" },
        function()
          require("flash").toggle()
        end,
        desc = "Toggle Flash Search",
      },
      -- Flash search and replace
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
      { "S", mode = { "n" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
      { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
      { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
    },
    config = function()
      require("flash").setup({
        modes = {
          search = {
            enabled = true,
            highlight = { backdrop = false },
            jump = { history = true, register = true, nohlsearch = true },
          },
          char = {
            enabled = true,
            jump_labels = true,
          },
          treesitter = {
            labels = "abcdefghijklmnopqrstuvwxyz",
            jump = { pos = "range" },
          },
        },
        -- Customize label appearance
        label = {
          uppercase = true,
          -- Custom highlight colors
          style = "overlay", -- overlay, eob, right_align, inline
        },
        -- Custom highlight groups
        highlight = {
          -- Label colors (the jump hints)
          groups = {
            label = "FlashLabel",
            match = "FlashMatch",
            current = "FlashCurrent",
            backdrop = "FlashBackdrop",
          },
        },
      })

      -- Define custom highlight colors
      vim.api.nvim_set_hl(0, "FlashLabel", {
        bg = "#ff9e64", -- Orange background
        fg = "#ffffff", -- White text for better contrast
        bold = true,
      })

      vim.api.nvim_set_hl(0, "FlashMatch", {
        bg = "#7aa2f7", -- Blue background
        fg = "#ffffff", -- White text
        bold = true,
      })

      vim.api.nvim_set_hl(0, "FlashCurrent", {
        bg = "#9ece6a", -- Green background
        fg = "#000000", -- Black works better on green
        bold = true,
      })

      vim.api.nvim_set_hl(0, "FlashBackdrop", {
        fg = "#545c7e", -- Dim the backdrop
      })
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

  -- Orgmode (disabled in VSCode)
  {
    "nvim-orgmode/orgmode",
    enabled = not vim.g.vscode,
    event = "VeryLazy",
    ft = { "org" },
    config = function()
      -- Setup orgmode
      require("orgmode").setup({
        org_agenda_files = "~/org/**/*",
        org_default_notes_file = "~/org/refile.org",
      })

      -- NOTE: Since we use a specific language list in treesitter.lua instead of "all",
      -- we don't need to ignore the 'org' parser
    end,
  },

  -- Treesitter (works in both VSCode and regular Neovim)
  require("user.plugins.treesitter"),

  -- Load VSCode-specific or regular Neovim plugins
  vim.g.vscode and require("user.plugins.vscode") or require("user.plugins.editor"),
}
