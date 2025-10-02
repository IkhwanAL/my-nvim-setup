
local luasnip = require("luasnip")

luasnip.filetype_extend("templ", { "html" })
luasnip.filetype_extend("templ", { "go" })

local capabilities = require("nvchad.configs.lspconfig").capabilities

local on_attach_templ = function(client, bufnr)
  local builtin = require("telescope.builtin")

  local opts = { buffer = bufnr, desc = "LSP definitions" }
  vim.keymap.set("n", "gd", builtin.lsp_definitions, opts)

  vim.api.nvim_create_autocmd("BufWritePre", {
    buffer = bufnr,
    callback = function()
      vim.lsp.buf.format { async = false }
    end,
  })
end

vim.lsp.config("templ", {
  cmd = { "templ", "lsp" },
  filetypes = { "templ"},
  on_attach = on_attach_templ,
  capabilities = capabilities,
})

local parser_config = require("nvim-treesitter.parsers").get_parser_configs()

parser_config.templ = {
  install_info = {
    url = "https://github.com/vrischmann/tree-sitter-templ",
    files = { "src/parser.c", "src/scanner.cc" },
    branch = "master",
  },
  filetype = "templ",
}
