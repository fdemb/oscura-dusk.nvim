local M = {}

---@param opts? OscuraDuskConfig
function M.setup(opts)
  require("oscura-dusk.config").setup(opts)
end

function M.load()
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = "oscura-dusk"

  local config = require("oscura-dusk.config").config
  local palette = require("oscura-dusk.palette").get()

  config.colours_override(palette)

  local highlights = require("oscura-dusk.highlights").generate(palette, config)

  config.on_highlights(highlights, palette)

  for group, setting in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, setting)
  end

  require("oscura-dusk.terminal").setup(palette)

  M._palette = palette
end

function M.palette()
  return M._palette or require("oscura-dusk.palette").get()
end

return M
