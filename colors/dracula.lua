-- vim: set sw=2 ts=2 sts=2 et tw=80:

vim.cmd "highlight clear"

if vim.fn.exists "syntax_on" == 1 then
  vim.cmd "syntax reset"
end

vim.o.background = "dark"
vim.g.colors_name = "dracula-soft"

local p = {
  -- Foreground
  fg0 = "#f8f4f0",
  fg1 = "#e8e0ed",
  fg2 = "#cfc5d6",
  fg3 = "#b3a9bd",
  fg4 = "#94899f",
  gray = "#82788f",

  -- Background
  bg0 = "#24232d",
  bg1 = "#302e3b",
  bg2 = "#3b3948",
  bg3 = "#504d5e",
  bg4 = "#686476",

  -- Colors
  red = "#e88791",
  green = "#a8c982",
  yellow = "#e6c58f",
  blue = "#91b9df",
  purple = "#c5a0df",
  aqua = "#8fcac4",
  orange = "#e6a879",

  -- UI
  cursor_column = "#302e3b",
  color_column = "#292833",
  status_nc = "#302e3b",

  -- Selection
  visual = "#56516b",
  visual_nos = "#46556e",

  -- Special
  special = "#f0d5a5",

  -- Diagnostics
  diagnostic_error = "#e88791",
  diagnostic_warn = "#e6b879",
  diagnostic_info = "#91b9df",
  diagnostic_hint = "#8fcac4",
  diagnostic_ok = "#a8c982",

  diagnostic_error_bg = "#493039",
  diagnostic_warn_bg = "#49402f",
  diagnostic_info_bg = "#303d50",
  diagnostic_hint_bg = "#2c4145",
  diagnostic_ok_bg = "#354638",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

local function link(group, target)
  vim.api.nvim_set_hl(0, group, { link = target })
end

-- Base UI
hi("Normal", { fg = p.fg1, bg = p.bg0 })
hi("CursorLine", { bg = p.bg1 })
hi("CursorColumn", { bg = p.cursor_column })
hi("TabLineFill", { fg = p.bg2, bg = p.bg0 })
hi("TabLineSel", { fg = p.purple, bg = p.bg2 })
hi("TabLine", { fg = p.bg3, bg = "#2b2935" })
hi("ColorColumn", { bg = p.color_column })
hi("CursorLineNr", { fg = p.yellow, bg = p.bg1 })
hi("NonText", { fg = p.bg2 })
hi("SpecialKey", { fg = p.bg2 })
hi("Special", { fg = p.special })
hi("Visual", { fg = p.fg0, bg = p.visual })
hi("VisualNOS", { fg = p.fg0, bg = p.visual_nos })
hi("Search", { fg = p.bg0, bg = p.yellow })
hi("IncSearch", { fg = p.bg0, bg = p.orange })
hi("Underlined", { fg = p.blue, underline = true })
hi("StatusLine", { fg = p.fg0, bg = p.bg2 })
hi("StatusLineNC", { fg = p.gray, bg = p.bg1 })
hi("VertSplit", { fg = "#403d4b", bg = p.bg0 })
hi("WinSeparator", { fg = "#403d4b", bg = p.bg0 })
hi("WildMenu", { fg = p.blue, bg = p.bg2 })
hi("MatchParen", { fg = p.orange, bold = true })
hi("Directory", { fg = p.blue })
hi("Title", { fg = p.yellow })
hi("ErrorMsg", { fg = p.red })
hi("MoreMsg", { fg = p.green })
hi("ModeMsg", { fg = p.yellow })
hi("Question", { fg = p.orange })
hi("WarningMsg", { fg = p.red })
hi("LineNr", { fg = p.bg3 })
hi("SignColumn", { bg = "NONE" })
hi("Folded", { fg = p.gray, bg = "#2b2935" })
hi("FoldColumn", { fg = p.bg3, bg = p.bg1 })

-- Syntax
hi("Comment", { fg = p.gray })
hi("Todo", { fg = p.yellow, bold = false })
hi("Error", {
  fg = p.red,
  bg = p.bg0,
  bold = true,
  reverse = true,
})

for _, group in ipairs {
  "Statement",
  "Conditional",
  "Repeat",
  "Label",
  "Exception",
  "Keyword",
} do
  hi(group, { fg = p.purple })
end

link("Operator", "Normal")

hi("Identifier", { fg = p.orange })
hi("Function", { fg = p.green })

for _, group in ipairs {
  "PreProc",
  "Include",
  "Define",
  "Macro",
  "PreCondit",
} do
  hi(group, { fg = p.aqua })
end

hi("Constant", { fg = p.purple })
hi("Character", { fg = p.green })
hi("String", { fg = p.yellow })
hi("Boolean", { fg = p.purple })
hi("Number", { fg = p.orange })
hi("Float", { fg = p.orange })
hi("Type", { fg = p.blue })
hi("StorageClass", { fg = p.purple })
hi("Structure", { fg = p.aqua })
hi("Typedef", { fg = p.blue })

link("QuickFixLine", "TelescopeSelection")

-- Popup menu
hi("Pmenu", { fg = p.fg1, bg = "#2b2935" })
hi("PmenuSel", { fg = p.bg0, bg = p.purple })
hi("PmenuSbar", { bg = "#2b2935" })
hi("PmenuThumb", { bg = p.bg3 })
hi("NormalFloat", { fg = p.fg1, bg = "#2b2935" })
hi("FloatBorder", { fg = p.bg3, bg = "#2b2935" })
hi("FloatTitle", { fg = p.yellow, bg = "#2b2935" })

-- Diff
hi("DiffDelete", { fg = p.red, bg = p.bg0, reverse = true })
hi("DiffAdd", { fg = p.green, bg = p.bg0, reverse = true })
hi("DiffChange", { fg = p.aqua, bg = p.bg0, reverse = true })
hi("DiffText", { fg = p.yellow, bg = p.bg0, reverse = true })
hi("diffAdded", { fg = p.green })
hi("diffRemoved", { fg = p.red })
hi("diffChanged", { fg = p.aqua })
hi("diffFile", { fg = p.orange })
hi("diffNewFile", { fg = p.yellow })
hi("diffLine", { fg = p.blue })

-- Spell
if vim.fn.has "spell" == 1 then
  hi("SpellCap", { undercurl = true, sp = p.red })
  hi("SpellBad", { undercurl = true, sp = p.blue })
  hi("SpellLocal", { undercurl = true, sp = p.aqua })
  hi("SpellRare", { undercurl = true, sp = p.purple })
end

-- Telescope
hi("TelescopePromptBorder", { fg = p.bg3 })
hi("TelescopePromptTitle", { fg = p.bg3 })
hi("TelescopePreviewBorder", { fg = p.bg3 })
hi("TelescopePreviewTitle", { fg = p.bg3 })
hi("TelescopeSelection", { fg = p.bg0, bg = p.purple })
hi("TelescopeMatching", { fg = p.orange })
hi("TelescopePromptPrefix", { fg = p.red })

-- Diagnostics
hi("DiagnosticError", { fg = p.diagnostic_error })
hi("DiagnosticWarn", { fg = p.diagnostic_warn })
hi("DiagnosticInfo", { fg = p.diagnostic_info })
hi("DiagnosticHint", { fg = p.diagnostic_hint })
hi("DiagnosticOk", { fg = p.diagnostic_ok })

link("DiagnosticDefaultError", "DiagnosticError")
link("DiagnosticDefaultWarn", "DiagnosticWarn")
link("DiagnosticDefaultInfo", "DiagnosticInfo")
link("DiagnosticDefaultHint", "DiagnosticHint")
link("DiagnosticDefaultOk", "DiagnosticOk")

hi("DiagnosticVirtualTextError", {
  fg = p.diagnostic_error,
  bg = p.diagnostic_error_bg,
})
hi("DiagnosticVirtualTextWarn", {
  fg = p.diagnostic_warn,
  bg = p.diagnostic_warn_bg,
})
hi("DiagnosticVirtualTextInfo", {
  fg = p.diagnostic_info,
  bg = p.diagnostic_info_bg,
})
hi("DiagnosticVirtualTextHint", {
  fg = p.diagnostic_hint,
  bg = p.diagnostic_hint_bg,
})
hi("DiagnosticVirtualTextOk", {
  fg = p.diagnostic_ok,
  bg = p.diagnostic_ok_bg,
})

link("DiagnosticFloatingError", "DiagnosticError")
link("DiagnosticFloatingWarn", "DiagnosticWarn")
link("DiagnosticFloatingInfo", "DiagnosticInfo")
link("DiagnosticFloatingHint", "DiagnosticHint")
link("DiagnosticFloatingOk", "DiagnosticOk")

-- JSON
hi("jsonKeyword", { fg = p.purple })
hi("jsonQuote", { fg = p.green })
hi("jsonBraces", { fg = p.fg1 })
hi("jsonString", { fg = p.yellow })
