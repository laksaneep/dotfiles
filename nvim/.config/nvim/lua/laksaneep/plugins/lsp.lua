return {
  {
    "williamboman/mason.nvim",
    dependencies = {
      "williamboman/mason-lspconfig.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      servers = {
        lua_ls = {
          settings = {
            Lua = {
              diagnostics = {
                globals = { "vim" },
              },
            },
          },
        },
        ts_ls = {},
        eslint = {},
        tailwindcss = {},
      },
    },
    config = function(_, opts)
      require("mason").setup()

      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "eslint", "ts_ls" },
      })

      for server, config in pairs(opts.servers) do
        vim.lsp.config(server, config)
        vim.lsp.enable(server)
      end

      -- keymaps that only exist in buffers with a language server attached
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
        callback = function(ev)
          local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, silent = true, desc = desc })
          end

          map("n", "K", vim.lsp.buf.hover, "Show documentation")
          map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code actions")
          map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          map("n", "gd", "<cmd>Telescope lsp_definitions<CR>", "Go to definition")
          map("n", "gR", "<cmd>Telescope lsp_references<CR>", "Show references")
          map("n", "gi", "<cmd>Telescope lsp_implementations<CR>", "Go to implementation")
          map("n", "<leader>d", vim.diagnostic.open_float, "Show line diagnostics")
          map("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, "Previous diagnostic")
          map("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Next diagnostic")
          -- nvim 0.12+ has :lsp built in, older versions use :LspRestart from nvim-lspconfig
          local restart = vim.fn.exists(":lsp") == 2 and "lsp restart" or "LspRestart"
          map("n", "<leader>rs", "<cmd>" .. restart .. "<CR>", "Restart LSP")
        end,
      })
    end,
  },
}
