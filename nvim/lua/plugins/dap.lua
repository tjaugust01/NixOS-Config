return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "theHamsta/nvim-dap-virtual-text",
    },
    keys = {
      { "<Leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
      { "<Leader>dB", function() require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: ")) end, desc = "Conditional breakpoint" },
      { "<Leader>dc", function() require("dap").continue() end, desc = "Debug: Continue / Start" },
      { "<Leader>di", function() require("dap").step_into() end, desc = "Debug: Step into" },
      { "<Leader>do", function() require("dap").step_over() end, desc = "Debug: Step over" },
      { "<Leader>dO", function() require("dap").step_out() end, desc = "Debug: Step out" },
      { "<Leader>dt", function() require("dap").terminate() end, desc = "Debug: Terminate" },
      { "<Leader>du", function() require("dapui").toggle() end, desc = "Debug: Toggle UI" },
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      dapui.setup()
      require("nvim-dap-virtual-text").setup({})

      dap.listeners.before.attach.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.launch.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated.dapui_config = function()
        dapui.close()
      end
      dap.listeners.before.event_exited.dapui_config = function()
        dapui.close()
      end

      -- Rust (codelldb provided via NVIM_CODELLDB_PATH from NixOS wrapper)
      if vim.env.NVIM_CODELLDB_PATH and vim.env.NVIM_CODELLDB_PATH ~= "" then
        dap.adapters.codelldb = {
          type = "server",
          port = "${port}",
          executable = {
            command = vim.env.NVIM_CODELLDB_PATH,
            args = { "--port", "${port}" },
          },
        }
        dap.configurations.rust = {
          {
            name = "Launch executable (codelldb)",
            type = "codelldb",
            request = "launch",
            program = function()
              return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/target/debug/", "file")
            end,
            cwd = "${workspaceFolder}",
            stopOnEntry = false,
          },
        }
      end

      -- PHP Xdebug (phpDebug.js provided via NVIM_PHP_DEBUG_PATH from NixOS wrapper)
      if vim.env.NVIM_PHP_DEBUG_PATH and vim.env.NVIM_PHP_DEBUG_PATH ~= "" then
        dap.adapters.php = {
          type = "executable",
          command = vim.env.NVIM_NODE_BIN or "node",
          args = { vim.env.NVIM_PHP_DEBUG_PATH },
        }
        dap.configurations.php = {
          {
            type = "php",
            request = "launch",
            name = "Listen for Xdebug (port 9003)",
            port = 9003,
          },
        }
      end

      -- Python (debugpy provided via NVIM_DEBUGPY_PYTHON from NixOS wrapper)
      if vim.env.NVIM_DEBUGPY_PYTHON and vim.env.NVIM_DEBUGPY_PYTHON ~= "" then
        dap.adapters.python = {
          type = "executable",
          command = vim.env.NVIM_DEBUGPY_PYTHON,
          args = { "-m", "debugpy.adapter" },
        }
        dap.configurations.python = {
          {
            type = "python",
            request = "launch",
            name = "Launch current file",
            program = "${file}",
          },
        }
      end

      -- Go (Delve provided via Neovim --suffix PATH)
      dap.adapters.delve = {
        type = "server",
        port = "${port}",
        executable = {
          command = "dlv",
          args = { "dap", "-l", "127.0.0.1:${port}" },
        },
      }
      dap.configurations.go = {
        {
          type = "delve",
          name = "Debug package",
          request = "launch",
          program = "${file}",
        },
      }
    end,
  },
}
