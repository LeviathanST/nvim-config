local lsp = require("util")

return {
  cmd = { "rust-analyzer" },
  on_attach = lsp.on_attach,
  capabilities = lsp.capabilities,
  filetypes = { "rust" },
  root_markers = { ".git", "Cargo.toml", "Cargo.lock" },
  settings = {
    ["rust-analyzer"] = {
      checkOnSave = true,
      check = {
        command = "clippy",
      },
      inlayHints = {
        bindingModeHints = { enable = true },
        closureReturnTypeHints = { enable = "always" },
        lifetimeElisionHints = { enable = "always", useParameterNames = true },
        typeHints = { enable = true, hideClosureInitialization = false },
      },
      imports = {
        granularity = {
          group = "module",
        },
        prefix = "self",
      },
      cargo = {
        allFeatures = true,
      },
      procMacro = {
        enable = true,
      },
    },
  },
}
