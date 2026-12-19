-- vim: set sw=2 ts=2 sts=2 et tw=80:

vim.cmd "highlight clear"

if vim.fn.exists "syntax_on" == 1 then
  vim.cmd "syntax reset"
end

vim.o.background = "dark"
vim.g.colors_name = "onedark"

local p = {
  -- Foreground
  fg0 = "#dcdfe4",
  fg1 = "#abb2bf",
  fg2 = "#9da5b4",
  fg3 = "#828997",
  fg4 = "#737984",
  gray = "#5c6370",

  -- Background
  bg0 = "#282c34",
  bg1 = "#2c313a",
  bg2 = "#353b45",
  bg3 = "#3e4451",
  bg4 = "#4b5263",

  -- Colors
  red = "#e06c75",
  green = "#98c379",
  yellow = "#e5c07b",
  blue = "#61afef",
  purple = "#c678dd",
  aqua = "#56b6c2",
  orange = "#d19a66",

  -- UI
  cursor_column = "#2c313a",
  color_column = "#292d35",
  status_nc = "#2c313a",

  -- Selection
  visual = "#3e4451",
  visual_nos = "#353b45",

  -- Special
  special = "#abb2bf",

  -- Diagnostics
  diagnostic_error = "#e06c75",
  diagnostic_warn = "#d19a66",
  diagnostic_info = "#61afef",
  diagnostic_hint = "#56b6c2",
  diagnostic_ok = "#98c379",

  diagnostic_error_bg = "#3e3039",
  diagnostic_warn_bg = "#3c3530",
  diagnostic_info_bg = "#2c3b4b",
  diagnostic_hint_bg = "#2c3d43",
  diagnostic_ok_bg = "#323d35",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

local function link(group, target)
  vim.api.nvim_set_hl(0, group, { link = target })
end

-- Base UI
hi("Normal", { fg = p.fg1, bg = p.bg0 })
link("NormalNC", "Normal")
hi("CursorLine", { bg = p.bg1 })
hi("CursorColumn", { bg = p.cursor_column })
hi("TabLineFill", { fg = p.bg4, bg = p.bg0 })
hi("TabLineSel", { fg = p.blue, bg = p.bg2 })
hi("TabLine", { fg = p.fg3, bg = p.bg1 })
hi("ColorColumn", { bg = p.color_column })
hi("CursorLineNr", { fg = p.fg0, bg = p.bg1 })
hi("NonText", { fg = p.bg4 })
hi("SpecialKey", { fg = p.bg4 })
hi("Special", { fg = p.special })
hi("Visual", { bg = p.visual })
hi("VisualNOS", { bg = p.visual_nos })
hi("Search", { fg = p.fg0, bg = "#40546b" })
hi("IncSearch", { fg = p.bg0, bg = p.blue })
link("CurSearch", "IncSearch")
hi("Underlined", { fg = p.blue, underline = true })
hi("StatusLine", { fg = p.fg1, bg = p.bg3 })
hi("StatusLineNC", { fg = p.gray, bg = p.status_nc })
hi("VertSplit", { fg = p.bg3, bg = p.bg0 })
hi("WinSeparator", { fg = p.bg3, bg = p.bg0 })
hi("WildMenu", { fg = p.blue, bg = p.bg2 })
hi("MatchParen", { fg = p.aqua, bold = true })
hi("Directory", { fg = p.red })
hi("Title", { fg = p.blue, bold = true })
hi("ErrorMsg", { fg = p.red })
hi("MoreMsg", { fg = p.green })
hi("ModeMsg", { fg = p.fg1 })
hi("Question", { fg = p.aqua })
hi("WarningMsg", { fg = p.orange })
hi("LineNr", { fg = p.gray })
hi("SignColumn", { bg = "NONE" })
hi("Folded", { fg = p.gray, bg = p.bg1 })
hi("FoldColumn", { fg = p.gray, bg = p.bg0 })

-- Syntax
hi("Comment", { fg = p.gray, italic = false })
hi("Todo", { fg = p.purple, bold = true })
hi("Error", {
  fg = p.red,
  bg = p.diagnostic_error_bg,
  bold = true,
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

hi("Operator", { fg = p.aqua })
hi("Identifier", { fg = p.red })
hi("Function", { fg = p.blue })

for _, group in ipairs {
  "PreProc",
  "Include",
  "Define",
  "Macro",
  "PreCondit",
} do
  hi(group, { fg = p.purple })
end

hi("Constant", { fg = p.orange })
hi("Character", { fg = p.green })
hi("String", { fg = p.green })
hi("Boolean", { fg = p.orange })
hi("Number", { fg = p.orange })
hi("Float", { fg = p.orange })
hi("Type", { fg = p.yellow })
hi("StorageClass", { fg = p.purple })
hi("Structure", { fg = p.yellow })
hi("Typedef", { fg = p.yellow })

hi("QuickFixLine", { bg = p.diagnostic_info_bg })

-- Popup menu
hi("Pmenu", { fg = p.fg1, bg = p.bg1 })
hi("PmenuSel", { fg = p.fg0, bg = p.bg3 })
hi("PmenuSbar", { bg = p.bg1 })
hi("PmenuThumb", { bg = p.bg4 })
hi("NormalFloat", { fg = p.fg1, bg = p.bg1 })
hi("FloatBorder", { fg = p.bg4, bg = p.bg1 })
hi("FloatTitle", { fg = p.blue, bg = p.bg1 })

-- Diff
hi("DiffDelete", {
  fg = p.red,
  bg = p.diagnostic_error_bg,
})
hi("DiffAdd", {
  fg = p.green,
  bg = p.diagnostic_ok_bg,
})
hi("DiffChange", {
  bg = p.diagnostic_info_bg,
})
hi("DiffText", {
  fg = p.blue,
  bg = "#34495e",
  bold = true,
})
hi("diffAdded", { fg = p.green })
hi("diffRemoved", { fg = p.red })
hi("diffChanged", { fg = p.aqua })
hi("diffFile", { fg = p.orange })
hi("diffNewFile", { fg = p.green })
hi("diffLine", { fg = p.blue })

-- Spell
if vim.fn.has "spell" == 1 then
  hi("SpellCap", { undercurl = true, sp = p.blue })
  hi("SpellBad", { undercurl = true, sp = p.red })
  hi("SpellLocal", { undercurl = true, sp = p.aqua })
  hi("SpellRare", { undercurl = true, sp = p.purple })
end

-- Telescope
hi("TelescopeNormal", { fg = p.fg1, bg = p.bg0 })
hi("TelescopeBorder", { fg = p.bg4, bg = p.bg0 })
hi("TelescopePromptNormal", { fg = p.fg1, bg = p.bg0 })
hi("TelescopePromptBorder", { fg = p.bg4, bg = p.bg0 })
hi("TelescopePromptTitle", { fg = p.blue })
hi("TelescopePreviewBorder", { fg = p.bg4, bg = p.bg0 })
hi("TelescopePreviewTitle", { fg = p.green })
hi("TelescopeResultsBorder", { fg = p.bg4, bg = p.bg0 })
hi("TelescopeResultsTitle", { fg = p.purple })
hi("TelescopeSelection", { bg = p.bg3 })
hi("TelescopeSelectionCaret", { fg = p.blue, bg = p.bg3 })
hi("TelescopeMatching", { fg = p.yellow, bold = true })
hi("TelescopePromptPrefix", { fg = p.purple })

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

hi("DiagnosticUnderlineError", {
  undercurl = true,
  sp = p.diagnostic_error,
})
hi("DiagnosticUnderlineWarn", {
  undercurl = true,
  sp = p.diagnostic_warn,
})
hi("DiagnosticUnderlineInfo", {
  undercurl = true,
  sp = p.diagnostic_info,
})
hi("DiagnosticUnderlineHint", {
  undercurl = true,
  sp = p.diagnostic_hint,
})
hi("DiagnosticUnderlineOk", {
  undercurl = true,
  sp = p.diagnostic_ok,
})

link("DiagnosticFloatingError", "DiagnosticError")
link("DiagnosticFloatingWarn", "DiagnosticWarn")
link("DiagnosticFloatingInfo", "DiagnosticInfo")
link("DiagnosticFloatingHint", "DiagnosticHint")
link("DiagnosticFloatingOk", "DiagnosticOk")

-- JSON
hi("jsonKeyword", { fg = p.red })
hi("jsonQuote", { fg = p.green })
hi("jsonBraces", { fg = p.fg1 })
hi("jsonString", { fg = p.green })

-- Treesitter
hi("@variable", { fg = p.fg1 })
hi("@variable.builtin", { fg = p.red })
hi("@variable.parameter", { fg = p.orange })
hi("@variable.member", { fg = p.red })

link("@constant", "Constant")
link("@constant.builtin", "Constant")
link("@constant.macro", "Macro")

link("@string", "String")
hi("@string.escape", { fg = p.aqua })
hi("@string.regexp", { fg = p.aqua })
hi("@string.special", { fg = p.aqua })

link("@character", "Character")
link("@boolean", "Boolean")
link("@number", "Number")
link("@number.float", "Float")

link("@function", "Function")
link("@function.call", "Function")
link("@function.method", "Function")
link("@function.method.call", "Function")
link("@function.macro", "Macro")
hi("@function.builtin", { fg = p.aqua })

link("@keyword", "Keyword")
link("@keyword.function", "Keyword")
link("@keyword.return", "Keyword")
link("@keyword.import", "Include")
link("@keyword.operator", "Operator")
link("@keyword.conditional", "Conditional")
link("@keyword.repeat", "Repeat")
link("@keyword.exception", "Exception")

link("@type", "Type")
link("@type.builtin", "Type")
link("@type.definition", "Typedef")
link("@constructor", "Type")

hi("@property", { fg = p.red })
hi("@module", { fg = p.yellow })
hi("@attribute", { fg = p.orange })

link("@operator", "Operator")
hi("@punctuation.bracket", { fg = p.fg1 })
hi("@punctuation.delimiter", { fg = p.fg1 })
hi("@punctuation.special", { fg = p.aqua })

link("@comment", "Comment")
link("@comment.todo", "Todo")
link("@comment.error", "DiagnosticError")
link("@comment.warning", "DiagnosticWarn")
link("@comment.note", "DiagnosticInfo")

-- HTML / XML
hi("@tag", { fg = p.red })
hi("@tag.attribute", { fg = p.orange })
hi("@tag.delimiter", { fg = p.fg3 })

-- Markdown
hi("@markup.heading", { fg = p.red, bold = true })
hi("@markup.heading.1.markdown", { fg = p.yellow, bold = true })
hi("@markup.heading.2.markdown", { fg = p.purple, bold = true })
hi("@markup.heading.3.markdown", { fg = p.blue, bold = true })
hi("@markup.heading.4.markdown", { fg = p.green, bold = true })
hi("@markup.heading.5.markdown", { fg = p.red, bold = true })
hi("@markup.heading.6.markdown", { fg = p.orange, bold = true })
hi("@markup.strong", { bold = true })
hi("@markup.italic", { italic = false })
hi("@markup.strikethrough", { strikethrough = true })
hi("@markup.raw", { fg = p.green })
hi("@markup.quote", { fg = p.gray, italic = false })
hi("@markup.link", { fg = p.blue })
hi("@markup.link.label", { fg = p.purple })
hi("@markup.link.url", { fg = p.blue, underline = true })

hi("@markup.list", { fg = p.blue })
hi("@markup.list.level1.markdown", { fg = p.blue })
hi("@markup.list.level2.markdown", { fg = p.orange })
hi("@markup.list.level3.markdown", { fg = p.green })
hi("@markup.list.level4.markdown", { fg = p.purple })
hi("@markup.list.level5.markdown", { fg = p.red })
hi("@markup.list.level6.markdown", { fg = p.aqua })

-- LSP semantic tokens
link("@lsp.type.namespace", "@module")
link("@lsp.type.type", "@type")
link("@lsp.type.class", "@type")
link("@lsp.type.enum", "@type")
link("@lsp.type.interface", "@type")
link("@lsp.type.struct", "@type")
link("@lsp.type.parameter", "@variable.parameter")
link("@lsp.type.variable", "@variable")
link("@lsp.type.property", "@property")
link("@lsp.type.enumMember", "@constant")
link("@lsp.type.function", "@function")
link("@lsp.type.method", "@function.method")
link("@lsp.type.macro", "@function.macro")
link("@lsp.type.decorator", "@attribute")
hi("@lsp.mod.deprecated", { strikethrough = true })
