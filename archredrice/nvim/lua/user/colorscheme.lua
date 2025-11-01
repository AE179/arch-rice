-- user/colorscheme.lua
local M = {}
M.setup = function()
  local colors = {
    bg = "#0A0A0A",
    fg = "#E0E0E0",
    red = "#FF3333",
    red_dark = "#CC0000",
    gray = "#444444",
    gray_light = "#888888",
    green = "#00CC66",
    yellow = "#FFCC00",
    blue = "#6699FF",
    cyan = "#00CCCC",
    magenta = "#CC66FF",
  }
  vim.cmd("colorscheme default")
  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") then vim.cmd("syntax reset") end
  vim.o.background = "dark"
  vim.g.colors_name = "blackarch_red"
  local set_hl = vim.api.nvim_set_hl
  set_hl(0, "Normal", { fg = colors.fg, bg = colors.bg })
  set_hl(0, "EndOfBuffer", { fg = colors.bg, bg = colors.bg })
  set_hl(0, "NonText", { fg = colors.gray, bg = colors.bg })
  set_hl(0, "LineNr", { fg = colors.gray_light, bg = colors.bg })
  set_hl(0, "CursorLineNr", { fg = colors.red, bg = colors.gray, bold = true })
  set_hl(0, "CursorLine", { bg = colors.gray })
  set_hl(0, "VertSplit", { fg = colors.gray, bg = colors.bg })
  set_hl(0, "Comment", { fg = colors.gray_light, italic = true })
  set_hl(0, "String", { fg = colors.cyan })
  set_hl(0, "Constant", { fg = colors.magenta })
  set_hl(0, "Keyword", { fg = colors.red, bold = true })
  set_hl(0, "Statement", { fg = colors.red })
  set_hl(0, "Function", { fg = colors.green })
  set_hl(0, "Type", { fg = colors.blue })
  set_hl(0, "Search", { fg = colors.bg, bg = colors.yellow })
  set_hl(0, "IncSearch", { fg = colors.bg, bg = colors.red })
  set_hl(0, "LualineA", { fg = colors.bg, bg = colors.red, bold = true })
  set_hl(0, "LualineB", { fg = colors.fg, bg = colors.gray })
  set_hl(0, "LualineC", { fg = colors.fg, bg = colors.bg })
  set_hl(0, "LualineX", { fg = colors.fg, bg = colors.gray })
  set_hl(0, "LualineZ", { fg = colors.bg, bg = colors.red, bold = true })
  set_hl(0, "NvimTreeRoot", { fg = colors.red, bold = true })
  set_hl(0, "TelescopeBorder", { fg = colors.red, bg = colors.bg })
end
return M
