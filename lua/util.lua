local M = {}

M.on_attach = function(client, bufnr)
  local opts = { silent = true, noremap = true, buffer = bufnr }

  if vim.bo.filetype == "sql" then
    client.server_capabilities.documentFormattingProvider = false
  end

  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
  vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
  vim.keymap.set("n", "K", function() require("pretty_hover").hover() end, opts)
  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
  vim.keymap.set("n", "<leader>f", vim.lsp.buf.code_action, opts)
end

M.capabilities = require("blink.cmp").get_lsp_capabilities()

return M
