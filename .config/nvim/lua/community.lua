-- AstroCommunity: import any community modules here
-- We import this file in `lazy_setup.lua` before the `plugins/` folder.
-- This guarantees that the specs are processed before any user plugins.

-- Helper: check if executable exists
local function has(cmd) return vim.fn.executable(cmd) == 1 end

---@type LazySpec
return {
  "AstroNvim/astrocommunity",

  -- Lua
  { import = "astrocommunity.pack.lua" },

  -- C/C++ (clangd + treesitter)
  { import = "astrocommunity.pack.cpp" },

  -- TypeScript/JavaScript
  { import = "astrocommunity.pack.typescript" },

  -- Python (only if python3 is installed)
  { import = "astrocommunity.pack.python", cond = has "python3" },

  -- Rust (only if cargo is installed)
  { import = "astrocommunity.pack.rust", cond = has "cargo" },

  -- Go (only if go is installed)
  { import = "astrocommunity.pack.go", cond = has "go" },

  -- Markdown rendering
  { import = "astrocommunity.markdown-and-latex.render-markdown-nvim" },

  -- Git diff & history viewer (complements gitsigns)
  { import = "astrocommunity.git.diffview-nvim" },
}
