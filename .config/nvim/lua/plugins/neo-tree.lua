-- Customize Neo-tree

---@type LazySpec
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    filesystem = {
      filtered_items = {
        -- show dotfiles (.env, .github, ...) by default
        -- NOTE: gitignored files stay hidden (AstroNvim sets hide_gitignored = true);
        --       toggle them at runtime with `H` in the tree
        hide_dotfiles = false,
      },
    },
  },
}
