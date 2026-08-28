return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      { "saghen/blink.cmp", build = "cargo build --release" },
      {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
          library = { "lazy.nvim" },
        },
      },
    },
    config = function()
      local languages = require("lang.lang")
      local filetypes = require("settings").lsp_config.filetypes

      -- Shared capabilities for every server
      vim.lsp.config("*", {
        capabilities = require("lang.lsp").capabilities,
      })

      -- Shared on_attach logic, applied once for every attached server
      local group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true })
      vim.api.nvim_create_autocmd("LspAttach", {
        group = group,
        callback = function(ev)
          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          if client then
            require("lang.lsp").on_attach(client, ev.buf)
          end
        end,
      })

      -- Enable LSP servers declared in lua/lang/
      for _, filetype in ipairs(filetypes) do
        local language = languages[filetype]
        vim.lsp.enable(language.lsp_server)
      end
    end,
  },
}
