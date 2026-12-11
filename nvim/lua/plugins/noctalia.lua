return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "noctalia",
    },
  },
  {
    "LazyVim/LazyVim",
    opts = function(_, opts)
      local function set_transparent()
        local groups = {
          "Normal",
          "NormalNC",
          "NormalFloat",
          "FloatBorder",
          "SignColumn",
          "EndOfBuffer",
          "WinBar",
          "WinBarNC",
          "WinSeparator",
          "StatusLine",
          "StatusLineNC",
          "TabLine",
          "TabLineFill",
          "NeoTreeNormal",
          "NeoTreeNormalNC",
          "NeoTreeEndOfBuffer",
          "NeoTreeWinSeparator",
          "SnacksNormal",
          "SnacksDashboardNormal",
          "SnacksPickerNormal",
          "SnacksPickerBorder",
          "WhichKeyFloat",
          "WhichKeyBorder",
          "TelescopeNormal",
          "TelescopeBorder",
        }
        for _, group in ipairs(groups) do
          vim.api.nvim_set_hl(0, group, { bg = "NONE" })
        end
      end

      -- Apply on startup and re-apply whenever Noctalia reloads via SIGUSR1
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "noctalia",
        callback = set_transparent,
      })

      if vim.g.colors_name == "noctalia" then
        set_transparent()
      end

      return opts
    end,
  },
}

