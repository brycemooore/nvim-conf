return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "mason-org/mason.nvim",
    "mason-org/mason-lspconfig.nvim",
    "hrsh7th/nvim-cmp",
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",
  },
  config = function()
    local cmp = require("cmp")
    local luasnip = require("luasnip")

    cmp.setup({
      snippet = {
        expand = function(args) luasnip.lsp_expand(args.body) end,
      },
      mapping = cmp.mapping.preset.insert({
        ["<C-p>"] = cmp.mapping.select_prev_item(),
        ["<C-n>"] = cmp.mapping.select_next_item(),
        ["<C-y>"] = cmp.mapping.confirm({ select = true }),
        ["<CR>"] = cmp.mapping.confirm({ select = false }),
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<Tab>"] = cmp.mapping.select_next_item(),
        ["<S-Tab>"] = cmp.mapping.select_prev_item(),
      }),
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" },
        { name = "path" },
      }, {
        { name = "buffer" },
      }),
    })

    -- Every server gets cmp's completion capabilities
    vim.lsp.config("*", {
      capabilities = require("cmp_nvim_lsp").default_capabilities(),
    })

    vim.lsp.config("lua_ls", {
      settings = {
        Lua = { diagnostics = { globals = { "vim" } } },
      },
    })

    -- Use the project's .venv when one exists, so imports resolve without activating it first
    -- Modify settings in place: the client already holds a reference to this table
    vim.lsp.config("pyright", {
      settings = { python = {} },
      before_init = function(_, config)
        local python = config.root_dir and config.root_dir .. "/.venv/bin/python"
        if python and vim.uv.fs_stat(python) then
          config.settings.python.pythonPath = python
        end
      end,
    })

    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls", "ts_ls", "pyright", "html", "cssls", "jsonls", "harper_ls",
      },
      automatic_enable = { exclude = { "harper_ls" } },
    })

    -- rust-analyzer comes from rustup, not Mason, so enable it explicitly
    vim.lsp.enable("rust_analyzer")
    -- jdtls comes from Homebrew (`brew install jdtls`); Mason's pinned snapshot 404s
    vim.lsp.enable("jdtls")

    -- Grammar/style checker for prose files; off by default, toggle with <leader>zg
    vim.lsp.config("harper_ls", { filetypes = { "markdown", "text" } })
    require("which-key").add({
      {
        "<leader>zg",
        function()
          local on = not vim.lsp.is_enabled("harper_ls")
          vim.lsp.enable("harper_ls", on)
          vim.notify("Grammar check " .. (on and "on" or "off"))
        end,
        desc = "Toggle grammar check",
      },
    })

    vim.diagnostic.config({ virtual_text = true, severity_sort = true })

    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(args)
        require("which-key").add({
          buffer = args.buf,
          { "gd", vim.lsp.buf.definition, desc = "Go to definition" },
          { "gr", vim.lsp.buf.references, desc = "Find references" },
          { "gi", vim.lsp.buf.implementation, desc = "Go to implementation" },
          { "K", vim.lsp.buf.hover, desc = "Hover docs" },
          { "<leader>rn", vim.lsp.buf.rename, desc = "Rename symbol" },
          { "<leader>ca", vim.lsp.buf.code_action, desc = "Code action" },
          { "<leader>d", vim.diagnostic.open_float, desc = "Line diagnostics" },
          { "<leader>f", function() vim.lsp.buf.format({ async = true }) end, desc = "Format buffer" },
        })
      end,
    })
  end
}
