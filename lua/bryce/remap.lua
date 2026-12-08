local which_key = require("which-key")

-- Same mappings as the guide, in which-key v3's add() format
which_key.add({
  { "<leader>p", "\"_dP", desc = "Paste without overwrite", mode = "x" },
  { "<leader>/", "<Plug>(comment_toggle_linewise_current)", desc = "Toggle comment" },
  { "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], desc = "Search and replace word under cursor" },
  { "J", "mzJ`z", desc = "Join lines and keep cursor position" },
  { "<C-d>", "<C-d>zz", desc = "Half page down and center" },
  { "<C-u>", "<C-u>zz", desc = "Half page up and center" },
  { "n", "nzzzv", desc = "Next search result and center" },
  { "N", "Nzzzv", desc = "Previous search result and center" },
  { "Q", "<nop>", desc = "Disable Ex mode" },
  { "<C-h>", "<cmd>bprevious<CR>", desc = "Previous buffer" },
  { "<C-l>", "<cmd>bnext<CR>", desc = "Next buffer" },
  { "<leader>x", "<cmd>bdelete<CR>", desc = "Close buffer" },
})
