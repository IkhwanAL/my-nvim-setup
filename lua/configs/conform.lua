local conform = require("conform")

-- custom formatter definition
conform.formatters.templ_fmt = {
  -- command = "C:/Project/go_workspace/bin",
  command = "templ",
  args = { "fmt", "-" }, -- stdin/stdout
  stdin = true,
}

local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    templ = { "templ_fmt" },
    sql = {"sql-formatter"},
    go = {"goimports","gofmt"}
    -- css = { "prettier" },
    -- html = { "prettier" },
  },

  -- format_on_save = {
  --   -- These options will be passed to conform.format()
  --   timeout_ms = 500,
  --   lsp_fallback = true,
  -- },
}

return options
