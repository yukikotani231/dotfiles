-- Customize snacks.nvim (picker)

---@type LazySpec
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      -- search dotfiles by default (`.git` is always excluded by snacks itself)
      -- NOTE: gitignored files are still skipped; toggle with <A-i> in the picker
      --       (dotfiles can be toggled back off with <A-h>)
      sources = {
        files = { hidden = true },
        grep = { hidden = true },
        grep_word = { hidden = true },
        smart = { hidden = true },
      },
    },
  },
}
