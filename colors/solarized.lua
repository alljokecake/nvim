-- vim: set sw=2 ts=2 sts=2 et tw=80:

vim.cmd "highlight clear"

if vim.fn.exists "syntax_on" == 1 then
  vim.cmd "syntax reset"
end

vim.o.background = "dark"
vim.g.colors_name = "solarized"

local p = {
  -- Foreground
  fg0 = "#fdf6e3",
  fg1 = "#eee8d5",
  fg2 = "#d9d2bd",
  fg3 = "#b8b19d",
  fg4 = "#93a1a1",
  gray = "#839496",

  -- Background
  bg0 = "#002b36",
  bg1 = "#073642",
  bg2 = "#0b414d",
  bg3 = "#586e75",
  bg4 = "#657b83",

  -- Colors
  red = "#dc322f",
  green = "#859900",
  yellow = "#b58900",
  blue = "#268bd2",
  purple = "#6c71c4",
  aqua = "#2aa198",
  orange = "#cb4b16",

  -- UI
  cursor_column = "#073642",
  color_column = "#062f3a",
  status_nc = "#073642",

  -- Selection
  visual = "#586e75",
  visual_nos = "#315b70",

  -- Special
  special = "#eee8d5",

  -- Diagnostics
  diagnostic_error = "#dc322f",
  diagnostic_warn = "#cb4b16",
  diagnostic_info = "#268bd2",
  diagnostic_hint = "#2aa198",
  diagnostic_ok = "#859900",

  diagnostic_error_bg = "#492d32",
  diagnostic_warn_bg = "#493a2d",
  diagnostic_info_bg = "#193e50",
  diagnostic_hint_bg = "#164747",
  diagnostic_ok_bg = "#39452c",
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
hi("TabLineSel", { fg = p.green, bg = p.bg2 })
hi("TabLine", { fg = p.bg3, bg = p.bg1 })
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
hi("StatusLine", { fg = "#000000", bg = p.gray })
hi("StatusLineNC", { fg = p.gray, bg = p.bg1 })
hi("VertSplit", { fg = p.bg2, bg = p.bg0 })
hi("WinSeparator", { fg = p.bg2, bg = p.bg0 })
hi("WildMenu", { fg = p.blue, bg = p.bg2 })
hi("MatchParen", { fg = "#f71ee2", bold = true })
hi("Directory", { fg = p.green })
hi("Title", { fg = p.yellow })
hi("ErrorMsg", { fg = p.red })
hi("MoreMsg", { fg = p.green })
hi("ModeMsg", { fg = p.yellow })
hi("Question", { fg = p.aqua })
hi("WarningMsg", { fg = p.orange })
hi("LineNr", { fg = p.bg3 })
hi("SignColumn", { bg = "NONE" })
hi("Folded", { fg = p.gray, bg = p.bg1 })
hi("FoldColumn", { fg = p.bg3, bg = p.bg1 })

-- Syntax
hi("Comment", { fg = p.gray })
hi("Todo", { fg = p.yellow, bold = true })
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
  hi(group, { fg = p.green })
end

link("Operator", "Normal")

hi("Identifier", { fg = p.orange })
hi("Function", { fg = p.blue })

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
hi("Character", { fg = p.purple })
hi("String", { fg = p.aqua })
hi("Boolean", { fg = p.red })
hi("Number", { fg = p.purple })
hi("Float", { fg = p.purple })
hi("Type", { fg = p.yellow })
hi("StorageClass", { fg = p.orange })
hi("Structure", { fg = p.aqua })
hi("Typedef", { fg = p.yellow })

link("QuickFixLine", "TelescopeSelection")

-- Popup menu
hi("Pmenu", { fg = p.fg1, bg = p.bg1 })
hi("PmenuSel", { fg = p.bg0, bg = p.blue })
hi("PmenuSbar", { bg = p.bg1 })
hi("PmenuThumb", { bg = p.bg3 })
hi("NormalFloat", { fg = p.fg1, bg = p.bg1 })
hi("FloatBorder", { fg = p.bg3, bg = p.bg1 })
hi("FloatTitle", { fg = p.yellow, bg = p.bg1 })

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
hi("TelescopeSelection", { fg = p.bg0, bg = p.blue })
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
hi("jsonKeyword", { fg = p.blue })
hi("jsonQuote", { fg = p.green })
hi("jsonBraces", { fg = p.fg1 })
hi("jsonString", { fg = p.aqua })
