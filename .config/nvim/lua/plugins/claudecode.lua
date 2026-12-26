-- Claude Code integration (same IDE protocol as the official VS Code extension)
-- Claude Code from an external terminal can also connect via `/ide`

---@type LazySpec
return {
  "coder/claudecode.nvim",
  dependencies = { "folke/snacks.nvim" },
  cmd = { "ClaudeCode", "ClaudeCodeFocus", "ClaudeCodeSend", "ClaudeCodeAdd", "ClaudeCodeTreeAdd" },
  opts = {
    terminal = { split_side = "right", split_width_percentage = 0.4 },
  },
  keys = {
    { "<Leader>a", nil, desc = "AI/Claude Code" },
    { "<Leader>ac", "<Cmd>ClaudeCode<CR>", desc = "Toggle Claude" },
    -- read-only mode for code reading (no file edits)
    { "<Leader>ap", "<Cmd>ClaudeCode --permission-mode plan<CR>", desc = "Claude (plan mode, read-only)" },
    { "<Leader>af", "<Cmd>ClaudeCodeFocus<CR>", desc = "Focus Claude" },
    { "<Leader>ar", "<Cmd>ClaudeCode --resume<CR>", desc = "Resume Claude" },
    { "<Leader>aC", "<Cmd>ClaudeCode --continue<CR>", desc = "Continue Claude" },
    { "<Leader>ab", "<Cmd>ClaudeCodeAdd %<CR>", desc = "Add current buffer" },
    { "<Leader>as", "<Cmd>ClaudeCodeSend<CR>", mode = "v", desc = "Send selection to Claude" },
    { "<Leader>as", "<Cmd>ClaudeCodeTreeAdd<CR>", desc = "Add file", ft = { "neo-tree" } },
    { "<Leader>aa", "<Cmd>ClaudeCodeDiffAccept<CR>", desc = "Accept diff" },
    { "<Leader>ad", "<Cmd>ClaudeCodeDiffDeny<CR>", desc = "Deny diff" },
  },
}
