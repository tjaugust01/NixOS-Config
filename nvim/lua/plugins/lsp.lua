return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "saghen/blink.cmp",
    },
    config = function()
      vim.diagnostic.config({
        severity_sort = true,
        underline = true,
        update_in_insert = true,
        -- Show inline diagnostic text only on the current cursor line to save screen space
        virtual_text = {
          current_line = true,
          spacing = 2,
        },
        float = {
          border = "rounded",
          source = "if_many",
        },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN] = " ",
            [vim.diagnostic.severity.INFO] = " ",
            [vim.diagnostic.severity.HINT] = "󰌵 ",
          },
        },
      })

      local capabilities = require("blink.cmp").get_lsp_capabilities()
      vim.lsp.config("*", {
        capabilities = capabilities,
      })

      vim.lsp.config("rust_analyzer", {
        settings = {
          ["rust-analyzer"] = {
            cargo = {
              targetDir = true,
            },
            check = {
              command = "check",
              workspace = false,
            },
            diagnostics = {
              experimental = { enable = true },
            },
            inlayHints = {
              chainingHints = { enable = true },
              parameterHints = { enable = true },
              typeHints = { enable = true },
            },
          },
        },
      })

      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim", "Snacks" } },
            workspace = { checkThirdParty = false },
            telemetry = { enable = false },
          },
        },
      })

      vim.lsp.config("gopls", {
        settings = {
          gopls = {
            gofumpt = true,
            analyses = { unusedparams = true },
            staticcheck = true,
          },
        },
      })

      vim.lsp.config("basedpyright", {
        settings = {
          basedpyright = {
            analysis = {
              typeCheckingMode = "standard",
            },
          },
        },
      })

      local servers = {
        "rust_analyzer",
        "phpactor",
        "vtsls",
        "html",
        "cssls",
        "jsonls",
        "tailwindcss",
        "gopls",
        "basedpyright",
        "ruff",
        "nil_ls",
        "yamlls",
        "lemminx",
        "taplo",
        "dockerls",
        "docker_compose_language_service",
        "sqls",
        "lua_ls",
      }

      vim.lsp.enable(servers)
    end,
  },
}
