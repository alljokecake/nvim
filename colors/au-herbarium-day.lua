-- vim: set sw=2 ts=2 sts=2 et tw=80:

vim.cmd "highlight clear"

if vim.fn.exists "syntax_on" == 1 then
  vim.cmd "syntax reset"
end

vim.o.background = "light"
vim.g.colors_name = "herbarium-day"

local p = {
  -- Foreground
  fg0 = "#242820",
  fg1 = "#3b4d25",
  fg2 = "#656d5d",
  fg3 = "#767e72",
  fg4 = "#9aa08e",

  -- Background
  bg0 = "#d6d8c8",
  bg1 = "#c8cac0",
  bg2 = "#babbb0",
  bg3 = "#a9ac9e",
  bg4 = "#9aa08e",

  -- Colors
  red = "#b52f24",
  red_warmer = "#17613b",
  red_cooler = "#963126",
  red_faint = "#685044",

  green = "#426b16",
  green_warmer = "#713b78",
  green_cooler = "#872d49",
  green_faint = "#626e50",

  yellow = "#872d49",
  yellow_warmer = "#a66b08",
  yellow_cooler = "#12645a",
  yellow_faint = "#78632e",

  blue = "#155b85",
  blue_warmer = "#a05b12",
  blue_cooler = "#465c55",
  blue_faint = "#684b20",

  magenta = "#527b20",
  magenta_warmer = "#a05b12",
  magenta_cooler = "#245451",
  magenta_faint = "#586b50",

  cyan = "#80521c",
  cyan_warmer = "#12645a",
  cyan_cooler = "#465c55",
  cyan_faint = "#52604c",

  orange = "#b45a16",
  purple = "#713b78",

  -- UI
  cursor = "#286440",
  cursorline = "#c6d8b8",
  cursor_column = "#c8cac0",
  color_column = "#d0d2c3",
  statusline = "#b6b8aa",
  status_nc = "#c8cac0",
  border = "#9aa08e",
  line_nr = "#767e72",
  line_nr_active = "#43671c",

  -- Selection
  visual = "#c8bed0",
  visual_fg = "#242820",
  search = "#c0d6ca",
  search_fg = "#242820",
  incsearch = "#84c0a4",

  -- Special
  special = "#805412",
  match = "#abc69a",

  -- Popup
  popup = "#d6d8cc",
  popup_sel = "#b8ced6",
  popup_border = "#9aa08e",

  -- Diagnostics
  diagnostic_error = "#9e382c",
  diagnostic_warn = "#944818",
  diagnostic_info = "#43671c",
  diagnostic_hint = "#184668",
  diagnostic_ok = "#286440",

  diagnostic_error_bg = "#dac6be",
  diagnostic_warn_bg = "#ded0b0",
  diagnostic_info_bg = "#c6d8c0",
  diagnostic_hint_bg = "#b8ced6",
  diagnostic_ok_bg = "#c0d6ca",

  -- Diff
  diff_add = "#12541a",
  diff_remove = "#781e18",
  diff_change = "#5c440a",
  diff_add_bg = "#c6e4c4",
  diff_remove_bg = "#eec8c4",
  diff_change_bg = "#ece2ac",
  diff_add_refine = "#b2dcaf",
  diff_remove_refine = "#e7bab4",
  diff_change_refine = "#ded296",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

local function link(group, target)
  vim.api.nvim_set_hl(0, group, { link = target })
end

-- Base UI

hi("Normal", {
  fg = p.fg0,
  bg = p.bg0,
})

hi("NormalNC", {
  fg = p.fg0,
  bg = p.bg0,
})

hi("NormalFloat", {
  fg = p.fg0,
  bg = p.popup,
})

hi("Cursor", {
  fg = p.bg0,
  bg = p.cursor,
})

hi("lCursor", {
  fg = p.bg0,
  bg = p.cursor,
})

hi("CursorLine", {
  bg = p.cursorline,
})

hi("CursorColumn", {
  bg = p.cursor_column,
})

hi("CursorLineNr", {
  fg = p.line_nr_active,
  bg = p.cursorline,
  bold = true,
})

hi("ColorColumn", {
  bg = p.color_column,
})

hi("LineNr", {
  fg = p.line_nr,
})

hi("SignColumn", {
  bg = p.bg0,
})

hi("FoldColumn", {
  fg = p.fg3,
  bg = p.bg1,
})

hi("Folded", {
  fg = p.fg2,
  bg = p.bg1,
})

hi("NonText", {
  fg = p.bg3,
})

hi("EndOfBuffer", {
  fg = p.bg2,
})

hi("SpecialKey", {
  fg = p.fg4,
})

hi("Whitespace", {
  fg = p.bg3,
})

hi("WinSeparator", {
  fg = p.border,
  bg = p.bg0,
})

hi("VertSplit", {
  fg = p.border,
  bg = p.bg0,
})

-- Tabline

hi("TabLine", {
  fg = p.fg2,
  bg = p.bg1,
})

hi("TabLineFill", {
  fg = p.fg2,
  bg = p.bg0,
})

hi("TabLineSel", {
  fg = p.fg0,
  bg = p.bg2,
  bold = true,
})

-- Statusline

hi("StatusLine", {
  fg = p.fg0,
  bg = p.statusline,
})

hi("StatusLineNC", {
  fg = p.fg2,
  bg = p.status_nc,
})

-- Selection and search

hi("Visual", {
  fg = p.visual_fg,
  bg = p.visual,
})

hi("VisualNOS", {
  fg = p.fg0,
  bg = p.visual,
})

hi("Search", {
  fg = p.search_fg,
  bg = p.search,
})

hi("IncSearch", {
  fg = p.fg0,
  bg = p.incsearch,
  bold = true,
})

hi("CurSearch", {
  fg = p.fg0,
  bg = p.incsearch,
  bold = true,
})

hi("Substitute", {
  fg = p.fg0,
  bg = p.diff_remove_refine,
})

hi("MatchParen", {
  fg = p.green,
  bg = p.match,
  bold = true,
})

hi("QuickFixLine", {
  bg = p.cursorline,
})

-- Messages and prompts

hi("Directory", {
  fg = p.blue,
  bold = false,
})

hi("Title", {
  fg = p.yellow,
  bold = true,
})

hi("ErrorMsg", {
  fg = p.red,
  bold = true,
})

hi("WarningMsg", {
  fg = p.yellow_warmer,
})

hi("MoreMsg", {
  fg = p.green,
})

hi("ModeMsg", {
  fg = p.yellow,
})

hi("Question", {
  fg = p.blue_warmer,
})

hi("WildMenu", {
  fg = p.fg0,
  bg = p.popup_sel,
})

hi("Underlined", {
  fg = p.blue,
  underline = true,
})

hi("Bold", {
  bold = true,
})

hi("Italic", {
  italic = false,
})

hi("Special", {
  fg = p.blue_faint,
})

-- Syntax

hi("Comment", {
  fg = p.green_faint,
  italic = false,
})

hi("Todo", {
  fg = p.yellow_warmer,
  bold = true,
})

hi("Error", {
  fg = p.red,
  bold = true,
})

hi("Statement", {
  fg = p.green_cooler,
})

hi("Conditional", {
  fg = p.green_cooler,
})

hi("Repeat", {
  fg = p.green_cooler,
})

hi("Label", {
  fg = p.green_cooler,
})

hi("Exception", {
  fg = p.green_cooler,
})

hi("Keyword", {
  fg = p.green_cooler,
})

hi("Operator", {
  fg = p.blue_cooler,
})

hi("Identifier", {
  fg = p.fg1,
})

hi("Function", {
  fg = p.blue,
})

hi("PreProc", {
  fg = p.yellow_cooler,
})

hi("Include", {
  fg = p.yellow_cooler,
})

hi("Define", {
  fg = p.yellow_cooler,
})

hi("Macro", {
  fg = p.yellow_cooler,
})

hi("PreCondit", {
  fg = p.yellow_cooler,
})

hi("Constant", {
  fg = p.green_warmer,
})

hi("Character", {
  fg = p.red_warmer,
})

hi("String", {
  fg = p.red_warmer,
})

hi("Boolean", {
  fg = p.green_warmer,
})

hi("Number", {
  fg = p.yellow_warmer,
})

hi("Float", {
  fg = p.yellow_warmer,
})

hi("Type", {
  fg = p.green,
})

hi("StorageClass", {
  fg = p.green_cooler,
})

hi("Structure", {
  fg = p.magenta,
})

hi("Typedef", {
  fg = p.green,
})

hi("Delimiter", {
  fg = p.cyan_faint,
})

hi("SpecialChar", {
  fg = p.yellow_cooler,
})

hi("SpecialComment", {
  fg = p.green_faint,
})

hi("Debug", {
  fg = p.red,
})

-- Popup menu

hi("Pmenu", {
  fg = p.fg0,
  bg = p.popup,
})

hi("PmenuSel", {
  fg = p.fg0,
  bg = p.popup_sel,
  bold = true,
})

hi("PmenuSbar", {
  bg = p.bg1,
})

hi("PmenuThumb", {
  bg = p.bg3,
})

hi("FloatBorder", {
  fg = p.popup_border,
  bg = p.popup,
})

hi("FloatTitle", {
  fg = p.blue,
  bg = p.popup,
  bold = true,
})

-- Diff

hi("DiffAdd", {
  fg = p.diff_add,
  bg = p.diff_add_bg,
})

hi("DiffDelete", {
  fg = p.diff_remove,
  bg = p.diff_remove_bg,
})

hi("DiffChange", {
  fg = p.diff_change,
  bg = p.diff_change_bg,
})

hi("DiffText", {
  fg = p.diff_change,
  bg = p.diff_change_refine,
  bold = true,
})

hi("diffAdded", {
  fg = p.diff_add,
})

hi("diffRemoved", {
  fg = p.diff_remove,
})

hi("diffChanged", {
  fg = p.diff_change,
})

hi("diffFile", {
  fg = p.blue,
})

hi("diffNewFile", {
  fg = p.green,
})

hi("diffLine", {
  fg = p.blue_warmer,
})

-- Spell

if vim.fn.has "spell" == 1 then
  hi("SpellCap", {
    undercurl = true,
    sp = p.red,
  })

  hi("SpellBad", {
    undercurl = true,
    sp = p.red_cooler,
  })

  hi("SpellLocal", {
    undercurl = true,
    sp = p.blue,
  })

  hi("SpellRare", {
    undercurl = true,
    sp = p.magenta,
  })
end

-- Diagnostics

hi("DiagnosticError", {
  fg = p.diagnostic_error,
})

hi("DiagnosticWarn", {
  fg = p.diagnostic_warn,
})

hi("DiagnosticInfo", {
  fg = p.diagnostic_info,
})

hi("DiagnosticHint", {
  fg = p.diagnostic_hint,
})

hi("DiagnosticOk", {
  fg = p.diagnostic_ok,
})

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

hi("DiagnosticUnderlineError", {
  undercurl = true,
  sp = p.red,
})

hi("DiagnosticUnderlineWarn", {
  undercurl = true,
  sp = p.yellow_warmer,
})

hi("DiagnosticUnderlineInfo", {
  undercurl = true,
  sp = p.green,
})

hi("DiagnosticUnderlineHint", {
  undercurl = true,
  sp = p.blue,
})

-- Telescope

hi("TelescopeNormal", {
  fg = p.fg0,
  bg = p.popup,
})

hi("TelescopeBorder", {
  fg = p.popup_border,
  bg = p.popup,
})

hi("TelescopePromptNormal", {
  fg = p.fg0,
  bg = p.bg1,
})

hi("TelescopePromptBorder", {
  fg = p.border,
  bg = p.bg0,
})

hi("TelescopePromptTitle", {
  fg = p.fg1,
  bg = p.bg0,
  bold = true,
})

hi("TelescopePreviewNormal", {
  fg = p.fg0,
  bg = p.popup,
})

hi("TelescopePreviewBorder", {
  fg = p.border,
  bg = p.popup,
})

hi("TelescopePreviewTitle", {
  fg = p.blue,
  bg = p.popup,
  bold = true,
})

hi("TelescopeResultsNormal", {
  fg = p.fg0,
  bg = p.popup,
})

hi("TelescopeResultsBorder", {
  fg = p.border,
  bg = p.popup,
})

hi("TelescopeResultsTitle", {
  fg = p.green,
  bg = p.popup,
  bold = true,
})

hi("TelescopeSelection", {
  fg = p.fg0,
  bg = "#b8ccd8",
})

hi("TelescopeSelectionCaret", {
  fg = p.red_faint,
  bg = "#b8ccd8",
})

hi("TelescopeMatching", {
  fg = p.red,
  bold = true,
})

hi("TelescopePromptPrefix", {
  fg = p.green,
})

hi("TelescopeMultiSelection", {
  fg = p.green,
  bg = p.bg1,
})

link("QuickFixLine", "TelescopeSelection")

-- Treesitter

hi("@variable", {
  fg = p.fg0,
})

hi("@variable.builtin", {
  fg = p.blue_faint,
})

hi("@variable.parameter", {
  fg = p.fg1,
})

hi("@variable.member", {
  fg = p.fg1,
})

hi("@constant", {
  fg = p.green_warmer,
})

hi("@constant.builtin", {
  fg = p.green_warmer,
})

hi("@module", {
  fg = p.magenta,
})

hi("@string", {
  fg = p.red_warmer,
})

hi("@string.escape", {
  fg = p.yellow_cooler,
})

hi("@character", {
  fg = p.red_warmer,
})

hi("@number", {
  fg = p.yellow_warmer,
})

hi("@boolean", {
  fg = p.green_warmer,
})

hi("@function", {
  fg = p.blue,
})

hi("@function.call", {
  fg = p.blue_warmer,
})

hi("@function.builtin", {
  fg = p.blue_faint,
})

hi("@method", {
  fg = p.blue,
})

hi("@method.call", {
  fg = p.blue_warmer,
})

hi("@constructor", {
  fg = p.magenta,
})

hi("@keyword", {
  fg = p.green_cooler,
})

hi("@keyword.function", {
  fg = p.green_cooler,
})

hi("@keyword.return", {
  fg = p.green_cooler,
})

hi("@operator", {
  fg = p.blue_cooler,
})

hi("@type", {
  fg = p.green,
})

hi("@type.builtin", {
  fg = p.green,
})

hi("@attribute", {
  fg = p.yellow_cooler,
})

hi("@property", {
  fg = p.fg1,
})

hi("@comment", {
  fg = p.green_faint,
  italic = false,
})

hi("@punctuation", {
  fg = p.cyan_faint,
})

hi("@punctuation.bracket", {
  fg = p.red_faint,
})

hi("@punctuation.delimiter", {
  fg = p.cyan_faint,
})

hi("@tag", {
  fg = p.green,
})

hi("@tag.attribute", {
  fg = p.fg1,
})

hi("@tag.delimiter", {
  fg = p.cyan_faint,
})

-- Git signs

hi("GitSignsAdd", {
  fg = p.green,
})

hi("GitSignsChange", {
  fg = p.yellow_warmer,
})

hi("GitSignsDelete", {
  fg = p.red,
})

-- Miscellaneous

hi("MatchWord", {
  bg = p.bg2,
})

hi("MatchWordCur", {
  bg = p.bg2,
  bold = true,
})

hi("LeapMatch", {
  fg = p.fg0,
  bg = p.bg_green,
  bold = true,
})

hi("LeapLabel", {
  fg = p.red,
  bold = true,
})

-- End
