local on_attach = require("nvchad.configs.lspconfig").on_attach
local capabilities = require("nvchad.configs.lspconfig").capabilities

vim.lsp.config("tailwindcss", {
  on_attach = on_attach,
  capabilities = capabilities,
  filetypes = {
    "templ", "html", "css", "scss",
    "javascript", "typescript",
    "javascriptreact", "typescriptreact",
  },
  init_options = {
    userLanguages = {
      templ = "html", -- map .templ to html
    },
  },
})
