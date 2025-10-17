local function on_attach(client, bufnr, jdtls)
  local opts = { buffer = bufnr, noremap = true, silent = true }

  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
  vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { noremap = true, silent = true })
  vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
  vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, {})
  vim.keymap.set("n", "]d", vim.diagnostic.goto_next, {})

  vim.keymap.set("n", "<leader>dt", jdtls.test_class, opts) -- run test class
  vim.keymap.set("n", "<leader>dn", jdtls.test_nearest_method, opts) -- run test under cursor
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
      "--jvm-arg=-Xmx2G",
      "-data",
      workspace,
    },
    root_dir = require("jdtls.setup").find_root { ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" },
    settings = {
      java = {
        configuration = {
          runtimes = {
            { name = "JavaSE-21", path = os.getenv "JAVA_HOME" },
          },
        },
        signatureHelp = { enabled = true },
        contentProvider = { preferred = "fernflower" }, -- decompiler
        compilation = {
          annotationProcessing = {
            enabled = true,
          },
          favoriteStaticMembers = {
            "org.junit.Assert.*",
            "org.junit.Assume.*",
            "org.junit.jupiter.api.Assertions.*",
            "org.mockito.Mockito.*",
          },
        },
      },
    },
    on_attach = function(client, buffer)
      on_attach(client, buffer, jdtls)
    end,
    init_options = {
      bundles = {
        vim.fn.glob(
          vim.fn.stdpath "data"
            .. "/mason/packages/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar",
          1
        ),
        -- unpack(
        --   vim.split(vim.fn.glob(vim.fn.stdpath "data" .. "/mason/packages/java-test/extension/server/*.jar", 1), "\n")
        -- ),
      },
    },
  }

  -- Start or attach
  jdtls.start_or_attach(config)

  vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*.java",
    callback = function()
      vim.lsp.buf.format { async = false }
      -- vim.fn.jobstart({ "mvnw", "compile" }, {
      --   cwd = vim.fn.getcwd(), -- runs in project root
      --   stdout_buffered = true,
      --   stderr_buffered = true,
      --   on_stdout = function(_, data)
      --     if data then
      --       print(table.concat(data, "\n"))
      --     end
      --   end,
      --   on_stderr = function(_, data)
      --     if data then
      --       print(table.concat(data, "\n"))
      --     end
      --   end,
      -- })
    end,
  })
end

return M
