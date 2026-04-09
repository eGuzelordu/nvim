return {
  {
    "mason-org/mason.nvim",
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = { "clangd", "rust_analyzer", "gopls" },
      })

      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",                  -- reads checks from .clang-tidy in project root
          "--completion-style=detailed",
          "--all-scopes-completion",
          "--header-insertion=iwyu",       -- suggest missing includes
        },
      })

      vim.lsp.config("rust_analyzer", {
        settings = {
          ["rust-analyzer"] = {
            checkOnSave = {
              command = "clippy",
              extraArgs = {
                "--",
                "-W", "clippy::all",
                "-W", "clippy::pedantic",
              },
            },
            diagnostics = {
              enable = true,
              experimental = { enable = true },
            },
          },
        },
      })

      vim.lsp.config("gopls", {
        settings = {
          gopls = {
            staticcheck = true,
            gofumpt = true,
            analyses = {
              shadow          = true,  -- variable shadowing
              fieldalignment  = true,  -- suboptimal struct field ordering
              nilness         = true,  -- redundant nil checks
              unusedparams    = true,  -- unused function parameters
              unusedvariable  = true,  -- unused variables
              unusedwrite     = true,  -- writes whose result is never read
              useany          = true,  -- suggest `any` over `interface{}`
              httpresponse    = true,  -- mistakes using http.Response
              lostcancel      = true,  -- context.WithCancel cancel not called
              loopclosure     = true,  -- loop variable capture in closures
            },
          },
        },
      })

      vim.lsp.enable({ "clangd", "rust_analyzer", "gopls" })

      -- Keymaps set when an LSP attaches to a buffer
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("lsp-attach-keymaps", { clear = true }),
        callback = function(event)
          local map = function(keys, func, desc)
            vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
          end

          map("gd", vim.lsp.buf.definition, "Go to Definition")
          map("gD", vim.lsp.buf.declaration, "Go to Declaration")
          map("gr", vim.lsp.buf.references, "Go to References")
          map("gi", vim.lsp.buf.implementation, "Go to Implementation")
          map("K", vim.lsp.buf.hover, "Hover Documentation")
          map("<C-k>", vim.lsp.buf.signature_help, "Signature Help")
          map("<leader>rn", vim.lsp.buf.rename, "Rename")
          map("<leader>ca", vim.lsp.buf.code_action, "Code Action")
          map("<leader>td", vim.lsp.buf.type_definition, "Type Definition")
          map("]d", vim.diagnostic.goto_next, "Next Diagnostic")
          map("[d", vim.diagnostic.goto_prev, "Prev Diagnostic")
          map("<leader>e", vim.diagnostic.open_float, "Show Diagnostic")
        end,
      })
    end,
  },
}
