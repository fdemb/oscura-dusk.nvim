local M = {}

---@return table
function M.get()
  return {
    bg0 = "#131419",
    bg1 = "#1A1B22",
    bg2 = "#232323",
    bg3 = "#2C2C31",
    bg4 = "#232426",
    bg_visual = "#2E2F27",
    bg_search = "#595B3E",
    bg_blue = "#479FFA",
    bg_green = "#4EBE96",
    bg_red = "#D84F68",
    bg_yellow = "#E6E7A3",

    fg = "#E6E6E6",
    grey0 = "#32333B",
    grey1 = "#46474F",
    grey2 = "#5C6974",
    grey3 = "#6A7782",
    grey4 = "#868F97",
    grey5 = "#9099A1",
    grey6 = "#C1C1C1",

    red = "#D84F68",
    orange = "#F9B98C",
    yellow = "#E6E7A3",
    green = "#4EBE96",
    teal = "#54C0A3",
    blue = "#479FFA",
    purple = "#6E678E",
    pink = "#FF5C5C",

    dim_red = "#5D2A2E",
    dim_green = "#1B2C2B",
    dim_yellow = "#D2D714",
    dim_badge = "#D6D876",

    statusline_fg = "#868F97",
    statusline_bg = "#131419",

    none = "NONE",
  }
end

return M
