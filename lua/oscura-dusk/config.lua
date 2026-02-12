local M = {}

---@class OscuraDuskConfig
---@field transparent_background_level? integer 0 = disabled, 1 = panel, 2 = full
---@field dim_inactive_windows? boolean
---@field disable_italic_comments? boolean
---@field italics? boolean
---@field diagnostic_text_highlight? boolean
---@field diagnostic_line_highlight? boolean
---@field diagnostic_virtual_text? string "coloured" | "grey"
---@field inlay_hints_background? string "none" | "dimmed"
---@field show_eob? boolean Show EndOfBuffer tildes
---@field on_highlights? fun(hl: table, palette: table)
---@field colours_override? fun(palette: table)

---@type OscuraDuskConfig
local defaults = {
  transparent_background_level = 0,
  dim_inactive_windows = false,
  disable_italic_comments = false,
  italics = true,
  diagnostic_text_highlight = false,
  diagnostic_line_highlight = false,
  diagnostic_virtual_text = "grey",
  inlay_hints_background = "dimmed",
  show_eob = true,
  on_highlights = function(_, _) end,
  colours_override = function(_) end,
}

M.config = vim.deepcopy(defaults)

---@param opts? OscuraDuskConfig
function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", vim.deepcopy(defaults), opts or {})
end

return M
