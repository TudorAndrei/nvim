local M = {}

local wincmds = { left = "h", down = "j", up = "k", right = "l" }
local tmux_flags = { left = "-L", down = "-D", up = "-U", right = "-R" }

local function set(name)
  return vim.env[name] ~= nil and vim.env[name] ~= ""
end

function M.move(dir)
  local prev = vim.api.nvim_get_current_win()
  vim.cmd("wincmd " .. wincmds[dir])
  if vim.api.nvim_get_current_win() ~= prev then
    return
  end

  if set("HERDR_PANE_ID") then
    local herdr = set("HERDR_BIN_PATH") and vim.env.HERDR_BIN_PATH or "herdr"
    vim.fn.system({ herdr, "pane", "focus", "--direction", dir, "--pane", vim.env.HERDR_PANE_ID })
  elseif set("TMUX") then
    local at_edge = "#{pane_at_" .. (dir == "down" and "bottom" or dir == "up" and "top" or dir) .. "}"
    vim.fn.system({ "tmux", "if-shell", "-F", at_edge, "", "select-pane " .. tmux_flags[dir] })
  elseif set("REX_BLOCK") then
    local rex = set("REX_BIN_DIR") and (vim.env.REX_BIN_DIR .. "/rex") or "rex"
    vim.fn.system({ rex, "focus", dir })
  end
end

return M
