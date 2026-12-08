local o = vim.opt
o.clipboard = "unnamedplus"
o.number = true
o.relativenumber = true
o.tabstop = 2
o.softtabstop = 2
o.shiftwidth = 2
o.expandtab = true
o.smartindent = true
o.wrap = false
o.incsearch = true
o.termguicolors = true
o.signcolumn = "yes"
o.updatetime = 250
o.scrolloff = 8
o.completeopt = { "menu", "menuone", "noselect" }

-- Re-equalize splits when the terminal resizes (e.g. tmux zoom toggle)
vim.api.nvim_create_autocmd("VimResized", {
  group = vim.api.nvim_create_augroup("resize_splits", { clear = true }),
  callback = function()
    local tab = vim.api.nvim_get_current_tabpage()
    vim.cmd("tabdo wincmd =")
    vim.api.nvim_set_current_tabpage(tab)
    -- keep yazi/lazydocker floats at 90% of the new size
    for _, win in ipairs(vim.api.nvim_list_wins()) do
      if vim.w[win].fullfloat then
        local w = math.floor(vim.o.columns * 0.9)
        local h = math.floor(vim.o.lines * 0.9)
        vim.api.nvim_win_set_config(win, {
          relative = "editor",
          width = w,
          height = h,
          col = math.floor((vim.o.columns - w) / 2),
          row = math.floor((vim.o.lines - h) / 2) - 1,
        })
      end
    end
  end,
})
