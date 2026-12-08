return {
  "mikavilpas/yazi.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  event = "VeryLazy",
  keys = {
    { "<leader>e", "<cmd>Yazi<CR>", desc = "Open file explorer" },
    { "<leader>E", "<cmd>Yazi cwd<CR>", desc = "Open file explorer in cwd" },
  },
  opts = {
    open_for_directories = true, -- replaces netrw for `nvim .` and :e <dir>
  },
  init = function()
    -- disable netrw so yazi handles directories
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1
  end,
}
