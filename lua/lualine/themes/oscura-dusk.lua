local p = require("oscura-dusk.palette").get()

return {
  normal = {
    a = { bg = p.yellow, fg = p.bg0, gui = "bold" },
    b = { bg = p.bg2, fg = p.grey4 },
    c = { bg = p.bg0, fg = p.grey4 },
  },
  insert = {
    a = { bg = p.green, fg = p.bg0, gui = "bold" },
    b = { bg = p.bg2, fg = p.grey4 },
    c = { bg = p.bg0, fg = p.grey4 },
  },
  visual = {
    a = { bg = p.blue, fg = p.bg0, gui = "bold" },
    b = { bg = p.bg2, fg = p.grey4 },
    c = { bg = p.bg0, fg = p.grey4 },
  },
  replace = {
    a = { bg = p.orange, fg = p.bg0, gui = "bold" },
    b = { bg = p.bg2, fg = p.grey4 },
    c = { bg = p.bg0, fg = p.grey4 },
  },
  command = {
    a = { bg = p.teal, fg = p.bg0, gui = "bold" },
    b = { bg = p.bg2, fg = p.grey4 },
    c = { bg = p.bg0, fg = p.grey4 },
  },
  terminal = {
    a = { bg = p.green, fg = p.bg0, gui = "bold" },
    b = { bg = p.bg2, fg = p.grey4 },
    c = { bg = p.bg0, fg = p.grey4 },
  },
  inactive = {
    a = { bg = p.bg0, fg = p.grey2 },
    b = { bg = p.bg0, fg = p.grey2 },
    c = { bg = p.bg0, fg = p.grey2 },
  },
}
