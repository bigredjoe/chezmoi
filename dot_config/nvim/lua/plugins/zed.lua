-- Make LazyVim look and behave more like Zed.

-- One Dark / One Light following the system appearance, like Zed's
-- `"theme": { "mode": "system" }`. Neovim reads the terminal's background
-- on startup and sets 'background'; we pick the matching variant.
local function one_theme()
  vim.cmd.colorscheme(vim.o.background == "light" and "onelight" or "onedark")
end

return {
  {
    "olimorris/onedarkpro.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
    config = function(_, opts)
      require("onedarkpro").setup(opts)
      vim.api.nvim_create_autocmd("OptionSet", {
        pattern = "background",
        callback = function()
          vim.schedule(one_theme)
        end,
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = one_theme },
  },

  -- Inline git blame on the current line, as Zed shows it.
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true,
      current_line_blame_opts = { delay = 600 },
    },
  },

  -- Project panel: show dotfiles and gitignored files (dimmed), like Zed's.
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = { hidden = true, ignored = true },
        },
      },
    },
  },

  -- Multiple cursors with Zed's vim-mode keys:
  --   gl  add cursor at next match     gL  at previous match
  --   ga  cursors at all matches       <Esc> clear cursors
  {
    "jake-stewart/multicursor.nvim",
    branch = "1.0",
    event = "VeryLazy",
    config = function()
      local mc = require("multicursor-nvim")
      mc.setup()
      local map = vim.keymap.set
      map({ "n", "x" }, "gl", function() mc.matchAddCursor(1) end, { desc = "Add cursor at next match" })
      map({ "n", "x" }, "gL", function() mc.matchAddCursor(-1) end, { desc = "Add cursor at previous match" })
      map({ "n", "x" }, "ga", mc.matchAllAddCursors, { desc = "Add cursors at all matches" })
      mc.addKeymapLayer(function(layer)
        layer("n", "<Esc>", function()
          if not mc.cursorsEnabled() then
            mc.enableCursors()
          else
            mc.clearCursors()
          end
        end)
      end)
    end,
  },
}
