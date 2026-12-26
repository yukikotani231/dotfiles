-- AstroLSP allows you to customize the features in AstroNvim's LSP configuration engine
-- Configuration documentation can be found with `:h astrolsp`

---@type LazySpec
return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = {
    -- Configuration table of features provided by AstroLSP
    features = {
      codelens = true, -- enable/disable codelens refresh on start
      inlay_hints = false, -- enable/disable inlay hints on start
      semantic_tokens = true, -- enable/disable semantic token highlighting
    },
    -- customize lsp formatting options
    formatting = {
      -- control auto formatting on save
      format_on_save = {
        enabled = false, -- enable format on save globally
      },
      disabled = { -- disable formatting capabilities for the listed language servers
        -- disable vtsls formatting (use prettier instead)
        "vtsls",
      },
      timeout_ms = 3000, -- format timeout (increased for slower formatters)
    },
    -- prevent language servers from being set up / attaching
    handlers = {
      -- Use vtsls (from astrocommunity.pack.typescript) as the only TS server.
      -- Disable ts_ls so it never attaches alongside vtsls and causes
      -- duplicate go-to-definition results.
      ts_ls = false,
    },
    -- enable servers that you already have installed without mason
    servers = {
      -- "rust_analyzer", -- if installed via rustup
    },
    -- customize language server configuration options passed to `lspconfig`
    ---@diagnostic disable: missing-fields
    config = {
      -- Rust analyzer settings
      rust_analyzer = {
        settings = {
          ["rust-analyzer"] = {
            -- checkOnSave is boolean-only in current rust-analyzer; clippy is set via `check`
            -- (astrocommunity.pack.rust already sets check = { command = "clippy", extraArgs = { "--no-deps" } })
            checkOnSave = true,
            check = {
              command = "clippy",
              -- only check the crate of the saved file (whole-workspace clippy is very slow on large workspaces like oxc)
              workspace = false,
            },
            cargo = {
              allFeatures = true,
              -- use target/rust-analyzer so on-save checks don't block manual cargo test/build on the target dir lock
              targetDir = true,
            },
            -- skip huge dirs that rust-analyzer would otherwise scan (it does not respect .gitignore)
            files = {
              exclude = {
                "node_modules",
                "tasks/coverage/test262",
                "tasks/coverage/babel",
                "tasks/coverage/typescript",
                "tasks/coverage/estree-conformance",
                "crates/oxc_formatter_tests/prettier",
                "apps/oxlint/conformance/submodules",
              },
            },
          },
        },
      },
      -- Ruby LSP settings
      ruby_lsp = {
        init_options = {
          formatter = "rubocop",
          linters = { "rubocop" },
        },
      },
    },
    -- mappings to be set up on attaching of a language server
    mappings = {
      n = {
        gD = {
          function() vim.lsp.buf.declaration() end,
          desc = "Declaration of current symbol",
          cond = "textDocument/declaration",
        },
        ["<Leader>uY"] = {
          function() require("astrolsp.toggles").buffer_semantic_tokens() end,
          desc = "Toggle LSP semantic highlight (buffer)",
          cond = function(client)
            return client.supports_method "textDocument/semanticTokens/full" and vim.lsp.semantic_tokens ~= nil
          end,
        },
      },
    },
  },
}
