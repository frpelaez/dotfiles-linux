-- noctalia.lua
-- A Neovim colorscheme that syncs with your Noctalia system palette.
-- Place this file at: ~/.config/nvim/colors/noctalia.lua
-- Then add to your init.lua:  vim.cmd("colorscheme noctalia")

vim.cmd 'highlight clear'
if vim.fn.exists 'syntax_on' then vim.cmd 'syntax reset' end
vim.g.colors_name = 'noctalia'
vim.o.termguicolors = true

-- ── Load palette from Noctalia ────────────────────────────────────────────────
local colors_path = vim.fn.expand '~/.config/noctalia/colors.json'
local p = {}

local f = io.open(colors_path, 'r')
if f then
  local raw = f:read '*a'
  f:close()
  -- Simple JSON key/value extraction (no external deps needed)
  for key, value in raw:gmatch '"(m%a+)"%s*:%s*"(#%x+)"' do
    p[key] = value
  end
else
  vim.notify('[noctalia.nvim] Could not read ' .. colors_path, vim.log.levels.WARN)
end

-- ── Derived / fallback colors ─────────────────────────────────────────────────
-- These fill in UI colors not present in colors.json by deriving from the palette.
local c = {
  -- Backgrounds (from mSurface / mSurfaceVariant)
  bg = p.mSurface or '#141316', -- normal background
  bg_alt = p.mSurfaceVariant or '#201f23', -- float/popup background
  bg_sel = '#2a2830', -- visual selection, slightly lighter
  bg_line = '#1a1820', -- cursorline

  -- Foregrounds (from mOnSurface / mOnSurfaceVariant)
  fg = p.mOnSurface or '#e5e1e6', -- normal text
  fg_muted = p.mOnSurfaceVariant or '#c9c5d0', -- comments, subtle text

  -- Accent colors (from mPrimary / mSecondary / mTertiary)
  primary = p.mPrimary or '#c9beff', -- keywords, identifiers
  secondary = p.mSecondary or '#c9c3dc', -- types, special
  tertiary = p.mTertiary or '#edb8cd', -- strings, hints

  -- Semantic
  error = p.mError or '#ffb4ab', -- errors
  warn = '#f0c674', -- warnings (warm yellow, not in palette)
  hint = p.mTertiary or '#edb8cd', -- hints
  info = p.mSecondary or '#c9c3dc', -- info

  -- UI chrome
  border = p.mOutline or '#48454e', -- window borders, separators
  shadow = p.mShadow or '#000000',
  none = 'NONE',
}

-- ── Helper ────────────────────────────────────────────────────────────────────
local function hi(group, opts) vim.api.nvim_set_hl(0, group, opts) end

-- ── Core UI ───────────────────────────────────────────────────────────────────
hi('Normal', { fg = c.fg, bg = c.none })
hi('NormalNC', { fg = c.fg_muted, bg = c.none })
hi('SignColumn', { fg = c.fg_muted, bg = c.none })
hi('FoldColumn', { fg = c.border, bg = c.none })
hi('EndOfBuffer', { fg = c.border, bg = c.none })

hi('ColorColumn', { bg = c.bg_alt })
hi('CursorLine', { bg = c.bg_line })
hi('CursorColumn', { bg = c.bg_line })
hi('CursorLineNr', { fg = c.primary, bg = c.bg_line, bold = true })
hi('LineNr', { fg = c.border })
hi('Visual', { bg = c.bg_sel })
hi('VisualNOS', { bg = c.bg_sel })
hi('StatusLine', { fg = c.primary, bg = '', bold = true })
hi('StatusLineNC', { fg = c.fg_muted, bg = '' })
hi('TabLine', { fg = c.fg_muted, bg = c.bg_alt })
hi('TabLineFill', { bg = c.bg_alt })
hi('TabLineSel', { fg = c.primary, bg = c.bg, bold = true })

hi('WinSeparator', { fg = c.border })
hi('VertSplit', { fg = c.border })
hi('Folded', { fg = c.fg_muted, bg = c.bg_alt })
hi('FoldColumn', { fg = c.border, bg = c.bg })
hi('EndOfBuffer', { fg = c.border })

hi('Pmenu', { fg = c.fg, bg = c.bg_alt })
hi('PmenuSel', { fg = c.bg, bg = c.primary, bold = true })
hi('PmenuSbar', { bg = c.bg_alt })
hi('PmenuThumb', { bg = c.border })

hi('Search', { fg = c.bg, bg = c.secondary, bold = true })
hi('IncSearch', { fg = c.bg, bg = c.primary, bold = true })
hi('CurSearch', { fg = c.bg, bg = c.tertiary, bold = true })

hi('MatchParen', { fg = c.tertiary, bold = true, underline = true })

hi('NonText', { fg = c.border })
hi('SpecialKey', { fg = c.border })
hi('Whitespace', { fg = c.border })
hi('Conceal', { fg = c.fg_muted })

hi('Title', { fg = c.primary, bold = true })
hi('Question', { fg = c.primary })
hi('MoreMsg', { fg = c.secondary })
hi('ModeMsg', { fg = c.fg, bold = true })
hi('WarningMsg', { fg = c.warn })
hi('ErrorMsg', { fg = c.error })

-- ── Syntax ────────────────────────────────────────────────────────────────────
hi('Comment', { fg = c.fg_muted, italic = false })
hi('Constant', { fg = c.tertiary })
hi('String', { fg = c.tertiary })
hi('Character', { fg = c.tertiary })
hi('Number', { fg = c.secondary })
hi('Boolean', { fg = c.primary, bold = true })
hi('Float', { fg = c.secondary })

hi('Identifier', { fg = c.fg })
hi('Function', { fg = c.primary })

hi('Statement', { fg = c.primary, bold = true })
hi('Conditional', { fg = c.primary, bold = true })
hi('Repeat', { fg = c.primary, bold = true })
hi('Label', { fg = c.primary })
hi('Operator', { fg = c.fg_muted })
hi('Keyword', { fg = c.primary, bold = true })
hi('Exception', { fg = c.error })

hi('PreProc', { fg = c.secondary })
hi('Include', { fg = c.secondary })
hi('Define', { fg = c.secondary })
hi('Macro', { fg = c.secondary })
hi('PreCondit', { fg = c.secondary })

hi('Type', { fg = c.secondary })
hi('StorageClass', { fg = c.secondary })
hi('Structure', { fg = c.secondary })
hi('Typedef', { fg = c.secondary })

hi('Special', { fg = c.tertiary })
hi('SpecialChar', { fg = c.tertiary })
hi('Tag', { fg = c.primary })
hi('Delimiter', { fg = c.fg_muted })
hi('SpecialComment', { fg = c.fg_muted, italic = false })
hi('Debug', { fg = c.error })

hi('Underlined', { underline = true })
hi('Ignore', { fg = c.border })
hi('Error', { fg = c.error, bold = true })
hi('Todo', { fg = c.bg, bg = c.secondary, bold = true })

-- ── Treesitter ────────────────────────────────────────────────────────────────
hi('@variable', { fg = c.fg })
hi('@variable.builtin', { fg = c.secondary, italic = false })
hi('@variable.parameter', { fg = c.fg_muted })
hi('@variable.member', { fg = c.fg })
hi('@constant', { fg = c.tertiary })
hi('@constant.builtin', { fg = c.tertiary, bold = true })
hi('@string', { fg = c.tertiary })
hi('@string.escape', { fg = c.secondary })
hi('@character', { fg = c.tertiary })
hi('@number', { fg = c.secondary })
hi('@boolean', { fg = c.primary, bold = true })
hi('@function', { fg = c.primary })
hi('@function.builtin', { fg = c.primary, italic = false })
hi('@function.call', { fg = c.primary })
hi('@method', { fg = c.primary })
hi('@method.call', { fg = c.primary })
hi('@constructor', { fg = c.secondary })
hi('@keyword', { fg = c.primary, bold = true })
hi('@keyword.return', { fg = c.primary, bold = true })
hi('@keyword.operator', { fg = c.primary })
hi('@operator', { fg = c.fg_muted })
hi('@punctuation', { fg = c.fg_muted })
hi('@type', { fg = c.secondary })
hi('@type.builtin', { fg = c.secondary, italic = false })
hi('@namespace', { fg = c.secondary })
hi('@attribute', { fg = c.secondary })
hi('@tag', { fg = c.primary })
hi('@tag.attribute', { fg = c.secondary })
hi('@tag.delimiter', { fg = c.fg_muted })
hi('@comment', { fg = c.fg_muted, italic = false })

-- ── LSP ───────────────────────────────────────────────────────────────────────
hi('DiagnosticError', { fg = c.error })
hi('DiagnosticWarn', { fg = c.warn })
hi('DiagnosticInfo', { fg = c.info })
hi('DiagnosticHint', { fg = c.hint })
hi('DiagnosticUnderlineError', { undercurl = true, sp = c.error })
hi('DiagnosticUnderlineWarn', { undercurl = true, sp = c.warn })
hi('DiagnosticUnderlineInfo', { undercurl = true, sp = c.info })
hi('DiagnosticUnderlineHint', { undercurl = true, sp = c.hint })

hi('LspReferenceText', { bg = c.bg_sel })
hi('LspReferenceRead', { bg = c.bg_sel })
hi('LspReferenceWrite', { bg = c.bg_sel, underline = true })

-- Transparent LSP hover / signature help
hi('NormalFloat', { fg = c.fg, bg = c.none })
hi('FloatBorder', { fg = c.border, bg = c.none })
hi('FloatTitle', { fg = c.primary, bg = c.none, bold = true })

-- ── Git ───────────────────────────────────────────────────────────────────────
hi('DiffAdd', { fg = c.secondary, bg = '#1e2a1e' })
hi('DiffChange', { fg = c.primary, bg = '#221e2e' })
hi('DiffDelete', { fg = c.error, bg = '#2a1e1e' })
hi('DiffText', { fg = c.primary, bg = '#2e2240', bold = true })

hi('GitSignsAdd', { fg = c.secondary })
hi('GitSignsChange', { fg = c.primary })
hi('GitSignsDelete', { fg = c.error })

-- ── Telescope (if installed) ──────────────────────────────────────────────────
hi('TelescopeNormal', { fg = c.fg, bg = c.none })
hi('TelescopeBorder', { fg = c.border, bg = c.none })
hi('TelescopePromptBorder', { fg = c.primary, bg = c.none })
hi('TelescopeSelection', { fg = c.fg, bg = c.bg_sel, bold = true })
hi('TelescopeMatching', { fg = c.primary, bold = true })
hi('TelescopePromptPrefix', { fg = c.primary })
hi('TelescopePreviewNormal', { fg = c.fg, bg = c.none })
hi('TelescopeResultsNormal', { fg = c.fg, bg = c.none })
hi('TelescopePromptNormal', { fg = c.fg, bg = c.none })

-- ── nvim-cmp (if installed) ───────────────────────────────────────────────────
hi('CmpItemAbbr', { fg = c.fg })
hi('CmpItemAbbrMatch', { fg = c.primary, bold = true })
hi('CmpItemKind', { fg = c.secondary })
hi('CmpItemMenu', { fg = c.fg_muted })
hi('CmpItemKindKeyword', { fg = c.primary })
hi('CmpItemKindFunction', { fg = c.primary })
hi('CmpItemKindVariable', { fg = c.fg })
hi('CmpItemKindSnippet', { fg = c.tertiary })
