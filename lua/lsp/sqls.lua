local on_attach = require("nvchad.configs.lspconfig").on_attach
local capabilities = require("nvchad.configs.lspconfig").capabilities

vim.lsp.config("sqls",{
  on_attach = on_attach,
  capabilities = capabilities,
  filetypes = {"sql"}
})
