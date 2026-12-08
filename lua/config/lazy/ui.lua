return {
  { "nvim-lualine/lualine.nvim", opts = { options = { theme = "tokyonight" } } },
  {
    "akinsho/bufferline.nvim",
    version = "*",
    opts = { options = { diagnostics = "nvim_lsp", offsets = {} } },
  },
  { "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {} },
  {
    "RRethy/vim-illuminate",
    config = function() require("illuminate").configure({}) end,
  },
  { "lewis6991/gitsigns.nvim", opts = {} },
  { "hedyhli/outline.nvim", cmd = { "Outline" }, keys = { { "<leader>o", "<cmd>Outline<CR>", desc = "Outline" } }, opts = {} },
}
