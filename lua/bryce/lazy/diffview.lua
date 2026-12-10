return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewToggleFiles", "DiffviewFocusFiles", "DiffviewRefresh" },
  keys = {
    { "<leader>gd", "<cmd>DiffviewOpen<CR>", desc = "Diff working tree" },
    { "<leader>gdm", "<cmd>DiffviewOpen master<CR>", desc = "Diff master vs working tree" },
    { "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", desc = "File history" },
    { "<leader>gH", "<cmd>DiffviewFileHistory<CR>", desc = "Repo history" },
    { "<leader>gh", ":DiffviewFileHistory<CR>", mode = "v", desc = "Selection history" },
    { "<leader>gq", "<cmd>DiffviewClose<CR>", desc = "Close diffview" },
  },
  opts = function()
    local function copy_path()
      local view = require("diffview.lib").get_current_view()
      local file = view and view:infer_cur_file()
      if not file then return end
      vim.fn.setreg("+", file.path)
      vim.notify("Copied " .. file.path)
    end

    local copy = { "n", "<leader>gy", copy_path, { desc = "Copy file path" } }
    return {
      keymaps = {
        view = { copy },
        file_panel = { copy },
        file_history_panel = { copy },
      },
    }
  end,
}
