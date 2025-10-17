return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
      -- require "configs.gopls"
    end,
  },

  {
    "hakimajaman/nvim-muslim-prayer",
    name = "muslim-prayer",
    dependencies = {
      "nvim-lua/plenary.nvim", -- Utility functions
    },
    lazy = false,
    config = function()
      require("muslim-prayer").setup {
        -- Aladhan API Settings
        latitude = "1.1425",
        longitude = "104.0125",
        method = "3",
        shafaq = "general",
        timezonestring = "Asia/Jakarta",
        calendarMethod = "UAQ",
        location = "Default City",
        lang = "id", -- or "en"
        alwaysResync = false,
        notification_style = "box", -- "box" or "notify"
        getScheduleBy = "month",
      }
    end,
  },

  {
    "hrsh7th/nvim-cmp",
    config = function()
      require "configs.cmp"
    end,
    dependencies = {
      -- "nvim-java/lua-async-await",
      -- "nvim-java/nvim-java-core",
      -- "nvim-java/nvim-java-refactor",
      -- "nvim-java/nvim-java-test",
      -- "nvim-java/nvim-java-dap",
      "MunifTanjim/nui.nvim",
      "neovim/nvim-lspconfig",
      "mfussenegger/nvim-dap",
      "williamboman/mason.nvim",
    },
  },
  {
    "mfussenegger/nvim-jdtls",
    dependencies = {
      "neovim/nvim-lspconfig",
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
  },

  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup {
        ensure_installed = { "java", "lua", "go" },
        highlight = { enable = true },
      }
    end,
  },

  {
    "rcarriga/nvim-dap-ui",
    dependencies = { "mfussenegger/nvim-dap" },
    config = function()
      require("dapui").setup()

      local dap = require "dap"
      dap.listeners.after.event_initialized["dapui_config"] = function()
        require("dapui").open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        require("dapui").close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        require("dapui").close()
      end
    end,
  },
  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  -- {
  -- 	"nvim-treesitter/nvim-treesitter",
  -- 	opts = {
  -- 		ensure_installed = {
  -- 			"vim", "lua", "vimdoc",
  --      "html", "css"
  -- 		},
  -- 	},
  -- },
}
