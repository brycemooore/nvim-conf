local map = vim.keymap.set

-- buffer cycling
map("n", "<C-h>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<C-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<leader>x", "<cmd>bdelete<CR>", { desc = "Close buffer" })

-- Yazi file explorer in a floating terminal; opens chosen files in nvim
map("n", "<leader>e", function()
  local chooser = vim.fn.tempname()
  local start = vim.fn.expand("%:p")
  if start == "" or vim.fn.filereadable(start) == 0 then start = vim.uv.cwd() end
  local buf = vim.api.nvim_create_buf(false, true)
  local w = math.floor(vim.o.columns * 0.9)
  local h = math.floor(vim.o.lines * 0.9)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = w,
    height = h,
    col = math.floor((vim.o.columns - w) / 2),
    row = math.floor((vim.o.lines - h) / 2) - 1,
    style = "minimal",
    border = "rounded",
  })
  vim.w[win].fullfloat = true
  vim.fn.termopen({ "yazi", start, "--chooser-file=" .. chooser }, {
    on_exit = function()
      if vim.api.nvim_win_is_valid(win) then vim.api.nvim_win_close(win, true) end
      if vim.api.nvim_buf_is_valid(buf) then vim.api.nvim_buf_delete(buf, { force = true }) end
      if vim.fn.filereadable(chooser) == 1 then
        for _, f in ipairs(vim.fn.readfile(chooser)) do
          vim.cmd.edit(vim.fn.fnameescape(f))
        end
        vim.fn.delete(chooser)
      end
    end,
  })
  vim.cmd("startinsert")
end, { desc = "File explorer (yazi)" })
map("x", "<leader>p", [["_dP]], { desc = "Paste without overwriting register" })
map("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word under cursor" })
map("n", "<leader>/", "gcc", { remap = true, desc = "Toggle comment" })
map("x", "<leader>/", "gc", { remap = true, desc = "Toggle comment" })

map("n", "J", "mzJ`z")
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")
map("n", "Q", "<nop>")

-- Lazydocker in a floating terminal
map("n", "<leader>pd", function()
  local buf = vim.api.nvim_create_buf(false, true)
  local w = math.floor(vim.o.columns * 0.9)
  local h = math.floor(vim.o.lines * 0.9)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = w,
    height = h,
    col = math.floor((vim.o.columns - w) / 2),
    row = math.floor((vim.o.lines - h) / 2) - 1,
    style = "minimal",
    border = "rounded",
  })
  vim.w[win].fullfloat = true
  vim.fn.termopen("lazydocker", {
    on_exit = function()
      if vim.api.nvim_win_is_valid(win) then vim.api.nvim_win_close(win, true) end
      if vim.api.nvim_buf_is_valid(buf) then vim.api.nvim_buf_delete(buf, { force = true }) end
    end,
  })
  vim.cmd("startinsert")
end, { desc = "Lazydocker" })
