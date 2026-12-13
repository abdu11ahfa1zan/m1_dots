vim.cmd("highlight clear")
vim.g.colors_name = "mono"
vim.o.termguicolors = true

local c = {
  fg = "#ffffff", dim = "#666666", faint = "#333333",
  teal = "#5f8787", pink = "#dd9999", rust = "#a06666",
  g4 = "#888888", g5 = "#999999", g6 = "#aaaaaa", g7 = "#c1c1c1",
}

local hl = function(name, opts) vim.api.nvim_set_hl(0, name, opts) end

-- transparent backgrounds
for _, g in ipairs({ "Normal", "NormalNC", "NormalFloat", "SignColumn", "EndOfBuffer", "FloatBorder" }) do
  hl(g, { fg = c.fg, bg = "none" })
end
hl("EndOfBuffer", { fg = c.faint, bg = "none" })

-- UI
hl("Visual",       { fg = "#000000", bg = "#ffffff" })  -- selection
hl("CursorLine",   { bg = "#111111" })
hl("CursorLineNr", { fg = c.fg, bold = true })
hl("LineNr",       { fg = c.dim })
hl("WinSeparator", { fg = c.faint })
hl("StatusLine",   { fg = c.fg, bg = "none" })
hl("StatusLineNC", { fg = c.dim, bg = "none" })
hl("Pmenu",        { fg = c.g7, bg = "#111111" })
hl("PmenuSel",     { fg = "#000000", bg = "#ffffff" })
hl("Search",       { fg = "#000000", bg = c.pink })
hl("IncSearch",    { fg = "#000000", bg = c.rust })
hl("MatchParen",   { fg = c.pink, bold = true })
hl("Directory",    { fg = c.teal })

-- syntax
hl("Comment",    { fg = c.dim, italic = true })
hl("String",     { fg = c.pink })
hl("Number",     { fg = c.rust })
hl("Boolean",    { fg = c.rust })
hl("Constant",   { fg = c.rust })
hl("Keyword",    { fg = c.teal })
hl("Statement",  { fg = c.teal })
hl("Function",   { fg = c.g6 })
hl("Identifier", { fg = c.g7 })
hl("Type",       { fg = c.g5 })
hl("Operator",   { fg = c.g4 })
hl("Special",    { fg = c.g5 })
hl("PreProc",    { fg = c.teal })

-- diagnostics
hl("DiagnosticError", { fg = c.rust })
hl("DiagnosticWarn",  { fg = c.pink })
hl("DiagnosticInfo",  { fg = c.teal })
hl("DiagnosticHint",  { fg = c.g4 })
