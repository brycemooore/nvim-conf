-- Writing setup: everything is lazy-loaded by filetype/command so code buffers are untouched.
local prose = { "markdown", "text" }

return {
  -- Word documents as Markdown (:w writes a real .docx). Must load before opening a docx.
  { "DaanHessen/nvim-docx", lazy = false, opts = {} },

  {
    "folke/zen-mode.nvim",
    cmd = "ZenMode",
    keys = { { "<leader>zz", "<cmd>ZenMode<CR>", desc = "Zen mode" } },
    opts = { window = { width = 90, options = { number = false, relativenumber = false } }, plugins = { twilight = { enabled = true } } },
  },
  { "folke/twilight.nvim", cmd = { "Twilight", "TwilightEnable" }, opts = {} },

  { "MeanderingProgrammer/render-markdown.nvim", ft = "markdown", opts = {} },

  {
    "reedes/vim-pencil",
    ft = prose,
    init = function()
      vim.g["pencil#wrapModeDefault"] = "soft"
      vim.g["pencil#autoformat"] = 0
      vim.api.nvim_create_autocmd("FileType", {
        pattern = prose,
        callback = function() vim.fn["pencil#init"]() end,
      })
    end,
  },

  {
    "joshuadanpeterson/typewriter.nvim",
    cmd = { "TWEnable", "TWDisable", "TWToggle" },
    keys = { { "<leader>zt", "<cmd>TWToggle<CR>", desc = "Typewriter scrolling" } },
    opts = {},
  },
}
