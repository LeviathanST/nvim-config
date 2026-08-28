--- LSP servers to enable. Per-server overrides live in
--- lua/config/lsp/servers/<server-name>.lua and are loaded automatically.
return {
  "ts_ls",
  "html",
  "cssls",
  "emmet_language_server",
  "lua_ls",
  "clangd",
  "kotlin_language_server",
  "marksman",
  "sqls",
  "svelte",
  "zls",
  "rust-analyzer",
  -- "basedpyright", -- enable for Python (override config exists)
}
