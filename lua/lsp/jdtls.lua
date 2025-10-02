local function on_attach(client, bufnr)
  local opts = { buffer = bufnr, noremap = true, silent = true }

  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
end

local M = {}

function M.setup()
  local jdtls = require "jdtls"

  local home = vim.loop.os_homedir()
  local workspace = home .. "\\.local\\share\\eclipse\\" .. vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")

  vim.fn.mkdir(workspace, "p")

  local lombok_path = "C:\\tools\\lombok.jar"

  local config = {
    cmd = {
      "jdtls",
      "--jvm-arg=-javaagent:" .. lombok_path,
      "-data",
      workspace,
    },
    root_dir = require("jdtls.setup").find_root { ".git", "mvnw", "gradlew", "pom.xml" },
    settings = {
      java = {
        configuration = {
          runtimes = {
            {name = "JavaSE-21", path = os.getenv("JAVA_HOME")},
          },
        },
        signatureHelp = { enabled = true },
        contentProvider = { preferred = "fernflower" }, -- decompiler
        compilation = {
          annotationProcessing = {
            enabled = true
          }
        }
      },
    },
    on_attach = on_attach,
  }

  -- Start or attach
  jdtls.start_or_attach(config)

  vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*.java",
    callback = function()
      vim.lsp.buf.format { async = false }
    end,
  })

  vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { noremap = true, silent = true })
  vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, {})
  vim.keymap.set("n", "]d", vim.diagnostic.goto_next, {})
end

return M
