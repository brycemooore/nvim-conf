local terminals = {}

-- create each floating app terminal on first use, then toggle it
local function toggle_cmd(cmd, opts)
  if not terminals[cmd] then
    local Terminal = require("toggleterm.terminal").Terminal
    terminals[cmd] = Terminal:new(vim.tbl_extend("force", {
      cmd = cmd,
      direction = "float",
      hidden = true,
    }, opts or {}))
  end
  terminals[cmd]:toggle()
end

local function toggle(cmd, opts)
  return function() toggle_cmd(cmd, opts) end
end

-- args are passed straight to `lumen diff`, e.g. `123`, `main...feature`, `--pr 123 --stacked`
local function lumen_diff(args)
  local cmd = vim.trim("lumen diff " .. (args or ""))
  toggle_cmd(cmd, {
    dir = "git_dir",
    -- keep the float open on failure so the error (bad ref, PR fetch) stays visible
    close_on_exit = false,
    on_exit = function(term, _, code)
      terminals[cmd] = nil
      if code == 0 then term:shutdown() end
    end,
  })
end

local lumen_flags = {
  "--pr", "--detect-pr", "--file", "--watch", "--theme",
  "--stacked", "--focus", "--origin", "--wrap",
}

return {
  "akinsho/toggleterm.nvim",
  cmd = "Lumen",
  keys = {
    { "<leader>pp", toggle("posting"), desc = "Posting (HTTP client)" },
    { "<leader>pd", toggle("lazydocker"), desc = "Lazydocker" },
    { "<leader>gl", function() lumen_diff() end, desc = "Lumen diff" },
    {
      "<leader>gL",
      function()
        vim.ui.input({ prompt = "lumen diff (PR #, ref, flags): " }, function(input)
          if input then lumen_diff(input) end
        end)
      end,
      desc = "Lumen diff with args",
    },
  },
  opts = {
    float_opts = { border = "curved" },
  },
  config = function(_, opts)
    require("toggleterm").setup(opts)
    vim.api.nvim_create_user_command("Lumen", function(cmd) lumen_diff(cmd.args) end, {
      nargs = "*",
      desc = "lumen diff [args]",
      complete = function(arg_lead)
        return vim.tbl_filter(function(flag) return vim.startswith(flag, arg_lead) end, lumen_flags)
      end,
    })
  end,
}
