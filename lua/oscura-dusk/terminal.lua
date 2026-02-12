local M = {}

function M.setup(palette)
  local p = palette
  vim.g.terminal_color_0 = p.bg0
  vim.g.terminal_color_1 = p.red
  vim.g.terminal_color_2 = p.green
  vim.g.terminal_color_3 = p.yellow
  vim.g.terminal_color_4 = p.blue
  vim.g.terminal_color_5 = p.purple
  vim.g.terminal_color_6 = p.teal
  vim.g.terminal_color_7 = p.fg
  vim.g.terminal_color_8 = p.grey2
  vim.g.terminal_color_9 = p.pink
  vim.g.terminal_color_10 = p.green
  vim.g.terminal_color_11 = p.dim_badge
  vim.g.terminal_color_12 = p.blue
  vim.g.terminal_color_13 = p.purple
  vim.g.terminal_color_14 = p.teal
  vim.g.terminal_color_15 = p.fg
end

return M
