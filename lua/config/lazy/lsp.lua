return {
  {
    "williamboman/mason.nvim",
    opts = {},
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
      "williamboman/mason.nvim",
      "neovim/nvim-lspconfig",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      require("mason-lspconfig").setup({
        ensure_installed = { "jsonls", "ts_ls", "basedpyright", "lua_ls", "harper_ls" },
        -- rust_analyzer comes from rustup, so it is not installed by Mason
        automatic_enable = { exclude = { "rust_analyzer", "harper_ls" } },
      })
      vim.lsp.enable("rust_analyzer")

      -- Grammar/style checker, prose files only
      vim.lsp.config("harper_ls", { filetypes = { "markdown", "text" } })
      vim.lsp.enable("harper_ls")

      vim.lsp.config("lua_ls", {
        settings = { Lua = { diagnostics = { globals = { "vim" } } } },
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local function m(keys, fn, desc)
            vim.keymap.set("n", keys, fn, { buffer = ev.buf, desc = desc })
          end
          m("gd", vim.lsp.buf.definition, "Go to definition")
          m("gr", vim.lsp.buf.references, "References")
          m("gi", vim.lsp.buf.implementation, "Implementation")
          m("K", vim.lsp.buf.hover, "Hover")
          m("<leader>rn", vim.lsp.buf.rename, "Rename")
          m("<leader>ca", vim.lsp.buf.code_action, "Code action")
          m("<leader>d", vim.diagnostic.open_float, "Line diagnostics")
          m("<leader>f", function() vim.lsp.buf.format({ async = true }) end, "Format")
        end,
      })
      vim.diagnostic.config({ virtual_text = true, severity_sort = true })
    end,
  },
}
