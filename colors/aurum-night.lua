-- vim: set sw=2 ts=2 sts=2 et tw=80:

vim.cmd "highlight clear"

if vim.fn.exists "syntax_on" == 1 then
  vim.cmd "syntax reset"
end

vim.o.background = "dark"
vim.g.colors_name = "aurum-night"

vim.o.termguicolors = true

local p = {
  -- Foreground
  fg = "#ada490",
  fg_dim = "#706658",
  fg_alt = "#8a8e76",
  fg_var = "#a89876",
  fg_line = "#62584c",

  -- Background
  bg = "#12100e",
  bg_dim = "#1c1815",
  bg_alt = "#28221e",
  bg_active = "#3e3228",
  bg_mode_line = "#221c18",
  bg_completion = "#26201a",
  bg_popup = "#181412",
  bg_hover = "#342a22",
  bg_hl_line = "#1e1915",
  bg_region = "#403222",
  bg_paren = "#3c3822",

  -- Chromatic scale
  red = "#b84c3e",
  red_warmer = "#9e5467",
  red_cooler = "#a44638",
  red_faint = "#84786a",

  green = "#d59368",
  green_warmer = "#9c4628",
  green_cooler = "#a97533",
  green_faint = "#706658",

  yellow = "#a97a3a",
  yellow_warmer = "#caa042",
  yellow_cooler = "#ad7d64",
  yellow_faint = "#7a6e5c",

  blue = "#9a6b3d",
  blue_warmer = "#b5675c",
  blue_cooler = "#847a6c",
  blue_faint = "#787d69",

  magenta = "#d2956a",
  magenta_warmer = "#b26457",
  magenta_cooler = "#ad7d64",
  magenta_faint = "#706658",

  cyan = "#a97a3a",
  cyan_warmer = "#ad7d64",
  cyan_cooler = "#847a6c",
  cyan_faint = "#7c7262",

  -- UI
  cursor = "#dca032",
  border = "#44382e",
  status_fg = "#b2a47e",
  status_bg = "#221c18",

  -- Selection
  selection = "#403222",
  selection_active = "#483018",

  -- Diagnostics
  error = "#b84c3e",
  warning = "#caa042",
  info = "#d59368",
  hint = "#787d69",

  error_bg = "#3a1410",
  warning_bg = "#34260a",
  info_bg = "#1e2c14",

  -- Diff
  added = "#a0c57a",
  added_bg = "#1e3412",
  added_refine = "#2c481a",

  changed = "#d5b759",
  changed_bg = "#362e08",
  changed_refine = "#4a420e",

  removed = "#eba69e",
  removed_bg = "#46140e",
  removed_refine = "#641c14",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

local function link(group, target)
  vim.api.nvim_set_hl(0, group, { link = target })
end

-- Terminal colors

vim.g.terminal_color_0 = p.bg
vim.g.terminal_color_1 = p.red
vim.g.terminal_color_2 = p.green
vim.g.terminal_color_3 = p.yellow
vim.g.terminal_color_4 = p.blue
vim.g.terminal_color_5 = p.magenta
vim.g.terminal_color_6 = p.cyan
vim.g.terminal_color_7 = p.fg
vim.g.terminal_color_8 = p.fg_dim
vim.g.terminal_color_9 = p.red_warmer
vim.g.terminal_color_10 = p.green_warmer
vim.g.terminal_color_11 = p.yellow_warmer
vim.g.terminal_color_12 = p.blue_warmer
vim.g.terminal_color_13 = p.magenta_warmer
vim.g.terminal_color_14 = p.cyan_warmer
vim.g.terminal_color_15 = p.status_fg

-- Base UI

hi("Normal", {
  fg = p.fg,
  bg = p.bg,
})

hi("NormalNC", {
  fg = p.fg,
  bg = p.bg,
})

hi("NormalFloat", {
  fg = p.fg,
  bg = p.bg_popup,
})

hi("FloatBorder", {
  fg = p.border,
  bg = p.bg_popup,
})

hi("FloatTitle", {
  fg = p.yellow_warmer,
  bg = p.bg_popup,
  bold = true,
})

hi("Cursor", {
  fg = p.bg,
  bg = p.cursor,
})

hi("TermCursor", {
  fg = p.bg,
  bg = p.cursor,
})

hi("CursorLine", {
  bg = p.bg_hl_line,
})

hi("CursorColumn", {
  bg = p.bg_alt,
})

hi("ColorColumn", {
  bg = p.bg_dim,
})

hi("LineNr", {
  fg = p.fg_line,
})

hi("CursorLineNr", {
  fg = p.yellow_warmer,
  bold = true,
})

hi("SignColumn", {
  fg = p.fg_dim,
  bg = p.bg,
})

hi("Folded", {
  fg = p.fg_dim,
  bg = p.bg_alt,
})

hi("FoldColumn", {
  fg = p.fg_dim,
  bg = p.bg,
})

hi("EndOfBuffer", {
  fg = p.bg_alt,
})

hi("NonText", {
  fg = p.fg_dim,
})

hi("SpecialKey", {
  fg = p.fg_dim,
})

hi("Whitespace", {
  fg = p.fg_dim,
})

hi("WinSeparator", {
  fg = p.bg_dim,
  bg = p.bg,
})

hi("VertSplit", {
  fg = p.border,
  bg = p.bg,
})

-- Selection and search

hi("Visual", {
  fg = p.fg,
  bg = p.selection,
})

hi("VisualNOS", {
  fg = p.fg,
  bg = p.selection_active,
})

hi("Search", {
  fg = p.bg,
  bg = p.yellow_warmer,
})

hi("IncSearch", {
  fg = p.bg,
  bg = "#483614",
})

hi("CurSearch", {
  fg = p.bg,
  bg = p.cursor,
  bold = true,
})

hi("MatchParen", {
  fg = p.yellow_warmer,
  bg = p.bg_paren,
  bold = true,
})

hi("Substitute", {
  fg = p.bg,
  bg = p.red,
})

-- Status line and tabs

hi("StatusLine", {
  fg = p.status_fg,
  bg = p.status_bg,
  bold = true,
})

hi("StatusLineNC", {
  fg = p.fg_dim,
  bg = p.bg_dim,
})

hi("TabLine", {
  fg = p.fg_dim,
  bg = p.bg_dim,
})

hi("TabLineSel", {
  fg = p.yellow_warmer,
  bg = p.bg_alt,
  bold = true,
})

hi("TabLineFill", {
  fg = p.fg_dim,
  bg = p.bg,
})

-- Messages

hi("Directory", {
  fg = p.blue,
})

hi("Title", {
  fg = p.yellow_warmer,
  bold = true,
})

hi("ErrorMsg", {
  fg = p.red,
})

hi("WarningMsg", {
  fg = p.yellow_warmer,
})

hi("MoreMsg", {
  fg = p.green,
})

hi("ModeMsg", {
  fg = p.green,
  bold = true,
})

hi("Question", {
  fg = p.yellow_warmer,
})

hi("WildMenu", {
  fg = p.yellow_warmer,
  bg = p.bg_alt,
  bold = true,
})

hi("Underlined", {
  fg = p.blue_warmer,
  underline = true,
})

-- Syntax

hi("Comment", {
  fg = p.green_faint,
  italic = true,
})

hi("Todo", {
  fg = p.yellow_warmer,
  bg = "#583e10",
  bold = true,
})

hi("Constant", {
  fg = p.green_warmer,
})

hi("String", {
  fg = p.red_warmer,
})

hi("Character", {
  fg = p.red_warmer,
})

hi("Number", {
  fg = p.yellow_warmer,
})

hi("Boolean", {
  fg = p.green_warmer,
})

hi("Float", {
  fg = p.yellow_warmer,
})

hi("Identifier", {
  fg = p.fg_var,
})

hi("Function", {
  fg = p.blue,
})

for _, group in ipairs {
  "Statement",
  "Conditional",
  "Repeat",
  "Label",
  "Keyword",
} do
  hi(group, {
    fg = p.green_cooler,
  })
end

hi("Operator", {
  fg = p.blue_cooler,
})

hi("Exception", {
  fg = p.red,
})

for _, group in ipairs {
  "PreProc",
  "Include",
  "Define",
  "PreCondit",
} do
  hi(group, {
    fg = p.yellow_cooler,
  })
end

hi("Macro", {
  fg = p.green_warmer,
})

hi("Type", {
  fg = p.green,
})

hi("StorageClass", {
  fg = p.green,
})

hi("Structure", {
  fg = p.magenta,
})

hi("Typedef", {
  fg = p.magenta,
})

hi("Special", {
  fg = p.blue_warmer,
})

hi("SpecialChar", {
  fg = p.yellow_cooler,
})

hi("Delimiter", {
  fg = p.cyan_faint,
})

hi("Error", {
  fg = p.red,
  bg = p.error_bg,
  bold = true,
})

-- Popup menu

hi("Pmenu", {
  fg = p.fg,
  bg = p.bg_completion,
})

hi("PmenuSel", {
  fg = p.yellow_warmer,
  bg = p.bg_alt,
  bold = true,
})

hi("PmenuSbar", {
  bg = p.bg_alt,
})

hi("PmenuThumb", {
  bg = p.fg_dim,
})

-- Diff

hi("DiffAdd", {
  fg = p.added,
  bg = p.added_bg,
})

hi("DiffChange", {
  fg = p.changed,
  bg = p.changed_bg,
})

hi("DiffDelete", {
  fg = p.removed,
  bg = p.removed_bg,
})

hi("DiffText", {
  fg = p.changed,
  bg = p.changed_refine,
  bold = true,
})

hi("diffAdded", {
  fg = p.added,
})

hi("diffRemoved", {
  fg = p.removed,
})

hi("diffChanged", {
  fg = p.changed,
})

hi("diffFile", {
  fg = p.yellow_warmer,
})

hi("diffNewFile", {
  fg = p.green,
})

hi("diffLine", {
  fg = p.blue,
})

-- Spell

if vim.fn.has "spell" == 1 then
  hi("SpellBad", {
    undercurl = true,
    sp = p.red,
  })

  hi("SpellCap", {
    undercurl = true,
    sp = p.yellow_warmer,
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

-- Treesitter

local treesitter = {
  ["@comment"] = p.green_faint,
  ["@comment.documentation"] = p.green_faint,

  ["@string"] = p.red_warmer,
  ["@string.documentation"] = p.green_faint,
  ["@character"] = p.red_warmer,
  ["@string.escape"] = p.yellow_cooler,
  ["@string.special"] = p.yellow_cooler,

  ["@number"] = p.yellow_warmer,
  ["@boolean"] = p.green_warmer,
  ["@constant"] = p.green_warmer,
  ["@constant.builtin"] = p.green_warmer,

  ["@function"] = p.blue,
  ["@function.call"] = p.blue_warmer,
  ["@function.builtin"] = p.blue_faint,
  ["@function.method"] = p.blue,
  ["@function.method.call"] = p.blue_warmer,

  ["@keyword"] = p.green_cooler,
  ["@keyword.function"] = p.green_cooler,
  ["@keyword.operator"] = p.blue_cooler,
  ["@keyword.return"] = p.green_cooler,
  ["@conditional"] = p.green_cooler,
  ["@repeat"] = p.green_cooler,

  ["@operator"] = p.blue_cooler,
  ["@type"] = p.green,
  ["@type.builtin"] = p.blue_faint,
  ["@type.definition"] = p.magenta,

  ["@variable"] = p.fg_var,
  ["@variable.builtin"] = p.blue_faint,
  ["@variable.parameter"] = p.fg_var,

  ["@property"] = p.fg_alt,
  ["@attribute"] = p.yellow_cooler,
  ["@module"] = p.magenta_warmer,
  ["@constructor"] = p.magenta,

  ["@punctuation.bracket"] = p.red_faint,
  ["@punctuation.delimiter"] = p.cyan_faint,
  ["@punctuation.special"] = p.yellow_cooler,
}

for group, color in pairs(treesitter) do
  hi(group, {
    fg = color,
  })
end

-- Diagnostics

hi("DiagnosticError", {
  fg = p.error,
})

hi("DiagnosticWarn", {
  fg = p.warning,
})

hi("DiagnosticInfo", {
  fg = p.info,
})

hi("DiagnosticHint", {
  fg = p.hint,
})

hi("DiagnosticOk", {
  fg = p.added,
})

link("DiagnosticDefaultError", "DiagnosticError")
link("DiagnosticDefaultWarn", "DiagnosticWarn")
link("DiagnosticDefaultInfo", "DiagnosticInfo")
link("DiagnosticDefaultHint", "DiagnosticHint")
link("DiagnosticDefaultOk", "DiagnosticOk")

hi("DiagnosticVirtualTextError", {
  fg = p.error,
  bg = p.error_bg,
})

hi("DiagnosticVirtualTextWarn", {
  fg = p.warning,
  bg = p.warning_bg,
})

hi("DiagnosticVirtualTextInfo", {
  fg = p.info,
  bg = p.info_bg,
})

hi("DiagnosticVirtualTextHint", {
  fg = p.hint,
  bg = p.bg_dim,
})

hi("DiagnosticUnderlineError", {
  undercurl = true,
  sp = p.error,
})

hi("DiagnosticUnderlineWarn", {
  undercurl = true,
  sp = p.warning,
})

hi("DiagnosticUnderlineInfo", {
  undercurl = true,
  sp = p.info,
})

hi("DiagnosticUnderlineHint", {
  undercurl = true,
  sp = p.hint,
})

link("DiagnosticFloatingError", "DiagnosticError")
link("DiagnosticFloatingWarn", "DiagnosticWarn")
link("DiagnosticFloatingInfo", "DiagnosticInfo")
link("DiagnosticFloatingHint", "DiagnosticHint")

-- Telescope

hi("TelescopeNormal", {
  fg = p.fg,
  bg = p.bg,
})

hi("TelescopeBorder", {
  fg = p.bg,
  bg = p.bg,
})

hi("TelescopePromptNormal", {
  fg = p.fg,
  bg = p.bg,
})

hi("TelescopePromptBorder", {
  fg = p.border,
  bg = p.bg,
})

hi("TelescopePromptTitle", {
  fg = p.green_warmer,
  bg = p.bg,
})

hi("TelescopePreviewNormal", {
  fg = p.fg,
  bg = p.bg,
})

hi("TelescopePreviewBorder", {
  fg = p.border,
  bg = p.bg,
})

hi("TelescopePreviewTitle", {
  fg = p.yellow_warmer,
  bg = p.bg,
})

hi("TelescopeSelection", {
  fg = p.magenta,
  bg = p.bg_hover,
})

hi("TelescopeMatching", {
  fg = p.blue_warmer,
  bold = true,
})

hi("TelescopePromptPrefix", {
  fg = p.yellow_warmer,
})

-- Git signs

hi("GitSignsAdd", {
  fg = p.added,
})

hi("GitSignsChange", {
  fg = p.changed,
})

hi("GitSignsDelete", {
  fg = p.removed,
})

-- Quickfix

hi("QuickFixLine", {
  fg = p.fg,
  bg = "#34221e",
})

-- End
