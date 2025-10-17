
-- ==========================================================
-- Modern, clean Gopls config for Neovim 0.11+ + NvChad
-- Uses vim.lsp.config() API (no legacy lspconfig.setup)
-- ==========================================================

local default = require("nvchad.configs.lspconfig")

-- Root detection: respect go.work, go.mod, then fallback to git
local function go_root(bufnr)
  local fname = vim.api.nvim_buf_get_name(bufnr)
  return vim.fs.root(fname, { "go.work", "go.mod", ".git" })
end

-- Register gopls config using modern API
vim.lsp.config("gopls", {
  cmd = { "gopls" },
  filetypes = { "go", "gomod", "gowork", "gotmpl", "templ" },
  root_dir = go_root,
  capabilities = default.capabilities,

  on_attach = function(client, bufnr)
    -- Load NvChad defaults
    default.on_attach(client, bufnr)

    -- Extra keymaps (optional)
    local opts = { buffer = bufnr, silent = true }
    vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, opts)
    vim.keymap.set("n", "<leader>gt", vim.lsp.buf.type_definition, opts)
  end,

  settings = {
    gopls = {
      staticcheck = true,
      gofumpt = true,
      analyses = {
        unusedparams = true,
        unusedwrite = true,
        nilness = true,
        shadow = true,
      },
      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        compositeLiteralTypes = true,
        constantValues = true,
        functionTypeParameters = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },
    },
  },
})

-- Diagnostics UI
vim.diagnostic.config({
  virtual_text = { prefix = "●", spacing = 2 },
  signs = true,
  underline = true,
  severity_sort = true,
  float = { border = "rounded", source = "always" },
})

vim.keymap.set("n", "gl", function()
  vim.diagnostic.open_float(nil, { focusable = false, border = "rounded", source = "always" })
end, { desc = "Show diagnostic" })

-- Auto-format & organize imports on save
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function()
    vim.lsp.buf.code_action({
      context = { only = { "source.organizeImports" } },
      apply = true,
    })
    vim.lsp.buf.format({ async = false })
  end,
})
