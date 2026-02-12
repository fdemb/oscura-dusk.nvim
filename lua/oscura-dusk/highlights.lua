local M = {}

---@param palette table
---@param config OscuraDuskConfig
---@return table<string, table>
function M.generate(palette, config)
  local p = palette
  local c = config

  local transparent = c.transparent_background_level
  local italic_comments = not c.disable_italic_comments and c.italics
  local italic = c.italics

  local bg = transparent >= 2 and p.none or p.bg0
  local bg_sidebar = transparent >= 1 and p.none or p.bg0
  local bg_float = transparent >= 1 and p.none or p.bg3

  local hl = {}

  -- ───────────────────────── Editor ─────────────────────────
  hl.Normal = { fg = p.fg, bg = bg }
  hl.NormalNC = c.dim_inactive_windows and { fg = p.fg, bg = p.bg1 } or { link = "Normal" }
  hl.NormalFloat = { fg = p.fg, bg = bg_float }
  hl.FloatBorder = { fg = p.grey3, bg = bg_float }
  hl.FloatTitle = { fg = p.yellow, bg = bg_float, bold = true }
  hl.Terminal = { fg = p.fg, bg = bg }
  hl.EndOfBuffer = { fg = c.show_eob and p.grey1 or bg, bg = bg }
  hl.FoldColumn = { fg = p.grey2, bg = bg }
  hl.Folded = { fg = p.grey4, bg = p.bg2 }
  hl.SignColumn = { fg = p.fg, bg = bg }
  hl.ToolbarLine = { fg = p.fg }
  hl.Cursor = { reverse = true }
  hl.vCursor = { link = "Cursor" }
  hl.iCursor = { link = "Cursor" }
  hl.lCursor = { link = "Cursor" }
  hl.CursorIM = { link = "Cursor" }
  hl.CursorLine = { bg = p.bg1 }
  hl.CursorColumn = { link = "CursorLine" }
  hl.LineNr = { fg = p.grey0 }
  hl.CursorLineNr = { fg = p.fg, bold = true }
  hl.ColorColumn = { bg = p.bg1 }
  hl.Conceal = { fg = p.grey3 }
  hl.DiffAdd = { bg = p.dim_green }
  hl.DiffChange = { bg = p.bg2 }
  hl.DiffDelete = { bg = p.dim_red }
  hl.DiffText = { fg = p.bg0, bg = p.yellow }
  hl.Directory = { fg = p.yellow }
  hl.ErrorMsg = { fg = p.pink, bold = true }
  hl.WarningMsg = { fg = p.dim_yellow, bold = true }
  hl.ModeMsg = { fg = p.fg, bold = true }
  hl.MoreMsg = { fg = p.green }
  hl.IncSearch = { fg = p.bg0, bg = p.orange }
  hl.Search = { bg = p.bg_search }
  hl.CurSearch = { fg = p.bg0, bg = p.yellow }
  hl.Substitute = { fg = p.bg0, bg = p.orange }
  hl.MatchParen = { fg = p.yellow, bold = true }
  hl.NonText = { fg = p.grey1 }
  hl.Whitespace = { fg = p.grey0 }
  hl.SpecialKey = { fg = p.grey2 }
  hl.Pmenu = { fg = p.grey6, bg = p.bg3 }
  hl.PmenuSel = { fg = p.fg, bg = "#27282C" }
  hl.PmenuSbar = { bg = p.bg3 }
  hl.PmenuThumb = { bg = p.grey2 }
  hl.WildMenu = { link = "PmenuSel" }
  hl.Question = { fg = p.green }
  hl.SpellBad = { undercurl = true, sp = p.pink }
  hl.SpellCap = { undercurl = true, sp = p.blue }
  hl.SpellLocal = { undercurl = true, sp = p.teal }
  hl.SpellRare = { undercurl = true, sp = p.purple }
  hl.StatusLine = { fg = p.statusline_fg, bg = p.statusline_bg }
  hl.StatusLineNC = { fg = p.grey2, bg = p.bg0 }
  hl.TabLine = { fg = p.grey4, bg = p.bg0 }
  hl.TabLineFill = { bg = p.bg0 }
  hl.TabLineSel = { fg = p.fg, bg = p.bg0, bold = true }
  hl.VertSplit = { fg = p.grey0 }
  hl.WinSeparator = { fg = p.grey0 }
  hl.Visual = { bg = p.bg_visual }
  hl.VisualNOS = { link = "Visual" }
  hl.QuickFixLine = { fg = p.yellow, bold = true }
  hl.Debug = { fg = p.orange }
  hl.debugPC = { bg = p.bg2 }
  hl.debugBreakpoint = { fg = p.pink, bg = p.bg1 }
  hl.ToolbarButton = { fg = p.bg0, bg = p.yellow }
  hl.Title = { fg = p.yellow, bold = true }

  -- ───────────────────────── Syntax ─────────────────────────
  hl.Boolean = { fg = p.orange }
  hl.Number = { fg = p.orange }
  hl.Float = { link = "Number" }
  hl.Character = { fg = p.orange }
  hl.String = { fg = p.fg }
  hl.Comment = { fg = p.grey1, italic = italic_comments }
  hl.Conditional = { fg = p.grey5 }
  hl.Constant = { fg = p.orange }
  hl.Define = { fg = p.grey5 }
  hl.Delimiter = { fg = p.grey2 }
  hl.Exception = { fg = p.grey5 }
  hl.Function = { fg = p.yellow }
  hl.Identifier = { fg = p.fg }
  hl.Include = { fg = p.grey5 }
  hl.Keyword = { fg = p.grey5 }
  hl.Label = { fg = p.orange }
  hl.Macro = { fg = p.yellow }
  hl.Operator = { fg = p.grey5 }
  hl.PreCondit = { fg = p.grey5 }
  hl.PreProc = { fg = p.grey5 }
  hl.Repeat = { fg = p.grey5 }
  hl.Special = { fg = p.orange }
  hl.SpecialChar = { fg = p.grey4 }
  hl.SpecialComment = { fg = p.grey4, italic = italic_comments }
  hl.Statement = { fg = p.grey5 }
  hl.StorageClass = { fg = p.grey5 }
  hl.Structure = { fg = p.yellow }
  hl.Tag = { fg = p.yellow }
  hl.Todo = { fg = p.yellow, bold = true }
  hl.Type = { fg = p.yellow }
  hl.Typedef = { fg = p.yellow }
  hl.Underlined = { fg = p.blue, underline = true }

  -- ───────────────────────── Treesitter ─────────────────────
  hl["@variable"] = { fg = p.fg }
  hl["@variable.builtin"] = { fg = p.grey4 }
  hl["@variable.parameter"] = { fg = p.fg, italic = italic }
  hl["@variable.member"] = { fg = p.fg }
  hl["@constant"] = { fg = p.orange }
  hl["@constant.builtin"] = { fg = p.orange, italic = italic }
  hl["@constant.macro"] = { fg = p.orange }
  hl["@module"] = { fg = p.fg }
  hl["@module.builtin"] = { fg = p.yellow }
  hl["@label"] = { fg = p.orange }
  hl["@string"] = { fg = p.fg }
  hl["@string.documentation"] = { fg = p.grey4, italic = italic }
  hl["@string.regexp"] = { fg = p.grey4 }
  hl["@string.escape"] = { fg = p.grey4 }
  hl["@string.special"] = { fg = p.orange }
  hl["@string.special.symbol"] = { fg = p.fg }
  hl["@string.special.url"] = { fg = p.blue, underline = true }
  hl["@character"] = { fg = p.orange }
  hl["@character.special"] = { fg = p.orange }
  hl["@boolean"] = { fg = p.orange }
  hl["@number"] = { fg = p.orange }
  hl["@number.float"] = { fg = p.orange }
  hl["@type"] = { fg = p.yellow }
  hl["@type.builtin"] = { fg = p.yellow }
  hl["@type.definition"] = { fg = p.yellow }
  hl["@type.qualifier"] = { fg = p.grey5 }
  hl["@attribute"] = { fg = p.teal }
  hl["@attribute.builtin"] = { fg = p.teal }
  hl["@property"] = { fg = p.fg }
  hl["@function"] = { fg = p.yellow }
  hl["@function.builtin"] = { fg = p.yellow, bold = true }
  hl["@function.call"] = { fg = p.yellow }
  hl["@function.macro"] = { fg = p.yellow }
  hl["@function.method"] = { fg = p.yellow }
  hl["@function.method.call"] = { fg = p.yellow }
  hl["@constructor"] = { fg = p.yellow }
  hl["@operator"] = { fg = p.grey5 }
  hl["@keyword"] = { fg = p.grey5 }
  hl["@keyword.coroutine"] = { fg = p.grey5 }
  hl["@keyword.function"] = { fg = p.grey5 }
  hl["@keyword.operator"] = { fg = p.grey5 }
  hl["@keyword.import"] = { fg = p.grey5 }
  hl["@keyword.type"] = { fg = p.grey5 }
  hl["@keyword.modifier"] = { fg = p.grey5 }
  hl["@keyword.repeat"] = { fg = p.grey5 }
  hl["@keyword.return"] = { fg = p.grey5 }
  hl["@keyword.debug"] = { fg = p.grey5 }
  hl["@keyword.exception"] = { fg = p.grey5 }
  hl["@keyword.conditional"] = { fg = p.grey5 }
  hl["@keyword.conditional.ternary"] = { fg = p.grey5 }
  hl["@keyword.directive"] = { fg = p.grey5 }
  hl["@keyword.directive.define"] = { fg = p.grey5 }
  hl["@punctuation.delimiter"] = { fg = p.grey2 }
  hl["@punctuation.bracket"] = { fg = p.grey2 }
  hl["@punctuation.special"] = { fg = p.grey2 }
  hl["@comment"] = { link = "Comment" }
  hl["@comment.documentation"] = { fg = p.grey4, italic = italic_comments }
  hl["@comment.error"] = { fg = p.pink, bold = true }
  hl["@comment.warning"] = { fg = p.dim_yellow, bold = true }
  hl["@comment.todo"] = { fg = p.yellow, bold = true }
  hl["@comment.note"] = { fg = p.blue, bold = true }
  hl["@markup.strong"] = { bold = true }
  hl["@markup.italic"] = { italic = true }
  hl["@markup.strikethrough"] = { strikethrough = true }
  hl["@markup.underline"] = { underline = true }
  hl["@markup.heading"] = { fg = p.yellow, bold = true }
  hl["@markup.heading.1"] = { fg = p.yellow, bold = true }
  hl["@markup.heading.2"] = { fg = p.yellow, bold = true }
  hl["@markup.heading.3"] = { fg = p.yellow, bold = true }
  hl["@markup.heading.4"] = { fg = p.yellow, bold = true }
  hl["@markup.heading.5"] = { fg = p.yellow, bold = true }
  hl["@markup.heading.6"] = { fg = p.yellow, bold = true }
  hl["@markup.quote"] = { fg = p.fg }
  hl["@markup.math"] = { fg = p.orange }
  hl["@markup.environment"] = { fg = p.grey5 }
  hl["@markup.link"] = { fg = p.blue, underline = true }
  hl["@markup.link.label"] = { fg = p.fg }
  hl["@markup.link.url"] = { fg = p.blue, underline = true }
  hl["@markup.raw"] = { fg = p.grey4 }
  hl["@markup.raw.block"] = { fg = p.grey4 }
  hl["@markup.list"] = { fg = p.fg }
  hl["@markup.list.checked"] = { fg = p.green }
  hl["@markup.list.unchecked"] = { fg = p.grey3 }
  hl["@diff.plus"] = { link = "DiffAdd" }
  hl["@diff.minus"] = { link = "DiffDelete" }
  hl["@diff.delta"] = { link = "DiffChange" }
  hl["@tag"] = { fg = p.yellow }
  hl["@tag.attribute"] = { fg = p.teal }
  hl["@tag.builtin"] = { fg = p.yellow }
  hl["@tag.delimiter"] = { fg = p.grey5 }

  -- ─────────────── Language-specific overrides ──────────────
  -- TypeScript / JavaScript
  hl["@string.javascript"] = { fg = p.fg }
  hl["@string.typescript"] = { fg = p.fg }
  hl["@lsp.type.enumMember.typescriptreact"] = { fg = p.orange }
  hl["@lsp.type.enumMember.typescript"] = { fg = p.orange }

  -- Vue
  hl["@tag.vue"] = { fg = p.yellow }
  hl["@tag.attribute.vue"] = { fg = p.teal }

  -- Python
  hl["@function.builtin.python"] = { fg = p.yellow, bold = true }
  hl["@type.builtin.python"] = { fg = p.yellow, bold = true }
  hl["@variable.parameter.python"] = { fg = p.grey4, italic = italic }
  hl["@variable.builtin.python"] = { fg = p.grey4 }
  hl["@string.python"] = { fg = p.orange }
  hl["@string.documentation.python"] = { fg = p.grey4, italic = true }
  hl["@constant.builtin.python"] = { fg = p.orange, italic = italic }
  hl["@operator.python"] = { fg = p.orange }

  -- PHP
  hl["@function.php"] = { fg = p.yellow }
  hl["@type.php"] = { fg = p.yellow }

  -- CSS/SCSS
  hl["@property.css"] = { fg = p.fg }
  hl["@property.scss"] = { fg = p.fg }
  hl["@string.css"] = { fg = p.fg }
  hl["@number.css"] = { fg = p.orange }
  hl["@type.css"] = { fg = p.fg }
  hl["@tag.css"] = { fg = p.yellow }

  -- JSON
  hl["@label.json"] = { fg = p.yellow }
  hl["@string.json"] = { fg = p.fg }

  -- Markdown
  hl["@markup.raw.markdown_inline"] = { fg = p.grey4 }

  -- Lua
  hl["@constructor.lua"] = { fg = p.grey2 }

  -- ───────────────────────── LSP ────────────────────────────
  hl["@lsp.type.class"] = { link = "@type" }
  hl["@lsp.type.decorator"] = { link = "@attribute" }
  hl["@lsp.type.enum"] = { link = "@type" }
  hl["@lsp.type.enumMember"] = { fg = p.orange }
  hl["@lsp.type.function"] = { link = "@function" }
  hl["@lsp.type.interface"] = { link = "@type" }
  hl["@lsp.type.macro"] = { link = "@function.macro" }
  hl["@lsp.type.method"] = { link = "@function.method" }
  hl["@lsp.type.namespace"] = { link = "@module" }
  hl["@lsp.type.parameter"] = { link = "@variable.parameter" }
  hl["@lsp.type.property"] = { link = "@property" }
  hl["@lsp.type.struct"] = { link = "@type" }
  hl["@lsp.type.type"] = { link = "@type" }
  hl["@lsp.type.typeParameter"] = { link = "@type" }
  hl["@lsp.type.variable"] = { link = "@variable" }
  hl["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" }
  hl["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" }
  hl["@lsp.typemod.variable.readonly"] = { fg = p.orange }

  hl.LspReferenceRead = { bg = "#252622" }
  hl.LspReferenceWrite = { bg = "#252622" }
  hl.LspReferenceText = { bg = "#252622" }
  hl.LspSignatureActiveParameter = { fg = p.yellow, bold = true }
  hl.LspCodeLens = { fg = p.grey2 }
  hl.LspCodeLensSeparator = { fg = p.grey0 }

  -- Inlay hints
  if c.inlay_hints_background == "dimmed" then
    hl.LspInlayHint = { fg = p.grey2, bg = p.bg1 }
  else
    hl.LspInlayHint = { fg = p.grey2 }
  end

  -- ───────────────────────── Diagnostics ────────────────────
  hl.DiagnosticError = { fg = p.pink }
  hl.DiagnosticWarn = { fg = p.dim_yellow }
  hl.DiagnosticInfo = { fg = p.blue }
  hl.DiagnosticHint = { fg = p.green }
  hl.DiagnosticOk = { fg = p.green }

  hl.DiagnosticUnderlineError = { undercurl = true, sp = p.pink }
  hl.DiagnosticUnderlineWarn = { undercurl = true, sp = p.dim_yellow }
  hl.DiagnosticUnderlineInfo = { undercurl = true, sp = p.blue }
  hl.DiagnosticUnderlineHint = { undercurl = true, sp = p.green }
  hl.DiagnosticUnderlineOk = { undercurl = true, sp = p.green }

  if c.diagnostic_virtual_text == "coloured" then
    hl.DiagnosticVirtualTextError = { fg = p.pink, bg = "#21181D" }
    hl.DiagnosticVirtualTextWarn = { fg = p.dim_yellow, bg = "#1E2018" }
    hl.DiagnosticVirtualTextInfo = { fg = p.blue, bg = "#161C27" }
    hl.DiagnosticVirtualTextHint = { fg = p.green, bg = "#161E20" }
  else
    hl.DiagnosticVirtualTextError = { fg = p.grey2 }
    hl.DiagnosticVirtualTextWarn = { fg = p.grey2 }
    hl.DiagnosticVirtualTextInfo = { fg = p.grey2 }
    hl.DiagnosticVirtualTextHint = { fg = p.grey2 }
  end

  if c.diagnostic_text_highlight then
    hl.DiagnosticUnnecessary = { fg = p.grey2, undercurl = true, sp = p.grey3 }
  end

  hl.DiagnosticSignError = { fg = p.pink }
  hl.DiagnosticSignWarn = { fg = p.dim_yellow }
  hl.DiagnosticSignInfo = { fg = p.blue }
  hl.DiagnosticSignHint = { fg = p.green }

  -- ───────────────────────── Git signs ──────────────────────
  hl.GitSignsAdd = { fg = p.fg }
  hl.GitSignsChange = { fg = p.yellow }
  hl.GitSignsDelete = { fg = p.red }
  hl.GitSignsCurrentLineBlame = { fg = p.grey2 }

  -- ───────────────────────── Gitsigns (staged) ──────────────
  hl.GitSignsStagedAdd = { fg = p.grey3 }
  hl.GitSignsStagedChange = { fg = p.grey3 }
  hl.GitSignsStagedDelete = { fg = p.grey3 }

  -- ───────────────────────── Fugitive / Git ─────────────────
  hl.gitcommitSelectedFile = { fg = p.yellow }
  hl.gitcommitDiscardedFile = { fg = p.pink }

  -- ───────────────────────── Telescope ──────────────────────
  hl.TelescopeNormal = { fg = p.grey6, bg = bg_float }
  hl.TelescopeBorder = { fg = p.grey2, bg = bg_float }
  hl.TelescopeTitle = { fg = p.yellow, bold = true }
  hl.TelescopePromptNormal = { fg = p.fg, bg = bg_float }
  hl.TelescopePromptBorder = { fg = p.grey2, bg = bg_float }
  hl.TelescopePromptTitle = { fg = p.yellow, bold = true }
  hl.TelescopePromptPrefix = { fg = p.yellow }
  hl.TelescopePreviewNormal = { fg = p.fg, bg = bg_float }
  hl.TelescopePreviewBorder = { fg = p.grey2, bg = bg_float }
  hl.TelescopePreviewTitle = { fg = p.yellow, bold = true }
  hl.TelescopeResultsNormal = { fg = p.grey6, bg = bg_float }
  hl.TelescopeResultsBorder = { fg = p.grey2, bg = bg_float }
  hl.TelescopeMatching = { fg = p.yellow, bold = true }
  hl.TelescopeSelection = { fg = p.fg, bg = "#27282C" }
  hl.TelescopeSelectionCaret = { fg = p.yellow }
  hl.TelescopeMultiSelection = { fg = p.green }
  hl.TelescopeMultiIcon = { fg = p.green }

  -- ───────────────────────── NvimTree ───────────────────────
  hl.NvimTreeNormal = { fg = p.grey6, bg = bg_sidebar }
  hl.NvimTreeEndOfBuffer = { fg = bg_sidebar, bg = bg_sidebar }
  hl.NvimTreeVertSplit = { fg = p.bg0, bg = bg_sidebar }
  hl.NvimTreeWinSeparator = { fg = p.grey0, bg = bg_sidebar }
  hl.NvimTreeCursorLine = { bg = p.bg2 }
  hl.NvimTreeFolderName = { fg = p.grey6 }
  hl.NvimTreeOpenedFolderName = { fg = p.fg, bold = true }
  hl.NvimTreeEmptyFolderName = { fg = p.grey3 }
  hl.NvimTreeRootFolder = { fg = p.grey4 }
  hl.NvimTreeSpecialFile = { fg = p.yellow }
  hl.NvimTreeFolderIcon = { fg = p.grey4 }
  hl.NvimTreeIndentMarker = { fg = p.grey0 }
  hl.NvimTreeGitDirty = { fg = p.yellow }
  hl.NvimTreeGitStaged = { fg = p.green }
  hl.NvimTreeGitNew = { fg = p.green }
  hl.NvimTreeGitDeleted = { fg = p.pink }
  hl.NvimTreeGitMerge = { fg = p.orange }
  hl.NvimTreeGitRenamed = { fg = p.orange }

  -- ───────────────────────── Neo-tree ───────────────────────
  hl.NeoTreeNormal = { fg = p.grey6, bg = bg_sidebar }
  hl.NeoTreeNormalNC = { fg = p.grey6, bg = bg_sidebar }
  hl.NeoTreeEndOfBuffer = { fg = bg_sidebar, bg = bg_sidebar }
  hl.NeoTreeWinSeparator = { fg = p.grey0, bg = bg_sidebar }
  hl.NeoTreeCursorLine = { bg = p.bg2 }
  hl.NeoTreeDirectoryName = { fg = p.grey6 }
  hl.NeoTreeDirectoryIcon = { fg = p.grey4 }
  hl.NeoTreeRootName = { fg = p.grey4, bold = true }
  hl.NeoTreeFileName = { fg = p.grey6 }
  hl.NeoTreeFileIcon = { fg = p.grey4 }
  hl.NeoTreeModified = { fg = p.yellow }
  hl.NeoTreeGitAdded = { fg = p.green }
  hl.NeoTreeGitConflict = { fg = p.pink }
  hl.NeoTreeGitDeleted = { fg = p.pink }
  hl.NeoTreeGitModified = { fg = p.yellow }
  hl.NeoTreeGitUntracked = { fg = p.grey4 }
  hl.NeoTreeIndentMarker = { fg = p.grey0 }
  hl.NeoTreeTitleBar = { fg = p.bg0, bg = p.yellow }

  -- ───────────────────────── nvim-cmp ───────────────────────
  hl.CmpItemAbbr = { fg = p.grey6 }
  hl.CmpItemAbbrMatch = { fg = p.yellow, bold = true }
  hl.CmpItemAbbrMatchFuzzy = { fg = p.yellow, bold = true }
  hl.CmpItemAbbrDeprecated = { fg = p.grey2, strikethrough = true }
  hl.CmpItemKind = { fg = p.grey4 }
  hl.CmpItemMenu = { fg = p.grey2 }
  hl.CmpItemKindSnippet = { fg = p.orange }
  hl.CmpItemKindKeyword = { fg = p.grey5 }
  hl.CmpItemKindVariable = { fg = p.fg }
  hl.CmpItemKindText = { fg = p.fg }
  hl.CmpItemKindFunction = { fg = p.yellow }
  hl.CmpItemKindMethod = { fg = p.yellow }
  hl.CmpItemKindClass = { fg = p.yellow }
  hl.CmpItemKindInterface = { fg = p.yellow }
  hl.CmpItemKindModule = { fg = p.fg }
  hl.CmpItemKindProperty = { fg = p.fg }
  hl.CmpItemKindField = { fg = p.fg }
  hl.CmpItemKindUnit = { fg = p.orange }
  hl.CmpItemKindValue = { fg = p.orange }
  hl.CmpItemKindEnum = { fg = p.yellow }
  hl.CmpItemKindEnumMember = { fg = p.orange }
  hl.CmpItemKindConstant = { fg = p.orange }
  hl.CmpItemKindStruct = { fg = p.yellow }
  hl.CmpItemKindTypeParameter = { fg = p.yellow }
  hl.CmpItemKindColor = { fg = p.teal }
  hl.CmpItemKindFile = { fg = p.grey4 }
  hl.CmpItemKindFolder = { fg = p.grey4 }
  hl.CmpItemKindEvent = { fg = p.orange }
  hl.CmpItemKindOperator = { fg = p.grey5 }
  hl.CmpItemKindReference = { fg = p.fg }

  -- ───────────────────────── blink.cmp ──────────────────────
  hl.BlinkCmpMenu = { link = "Pmenu" }
  hl.BlinkCmpMenuBorder = { link = "FloatBorder" }
  hl.BlinkCmpMenuSelection = { link = "PmenuSel" }
  hl.BlinkCmpLabel = { fg = p.grey6 }
  hl.BlinkCmpLabelMatch = { fg = p.yellow, bold = true }
  hl.BlinkCmpLabelDeprecated = { fg = p.grey2, strikethrough = true }
  hl.BlinkCmpKind = { fg = p.grey4 }
  hl.BlinkCmpKindFunction = { fg = p.yellow }
  hl.BlinkCmpKindMethod = { fg = p.yellow }
  hl.BlinkCmpKindVariable = { fg = p.fg }
  hl.BlinkCmpKindClass = { fg = p.yellow }
  hl.BlinkCmpKindInterface = { fg = p.yellow }
  hl.BlinkCmpKindModule = { fg = p.fg }
  hl.BlinkCmpKindProperty = { fg = p.fg }
  hl.BlinkCmpKindKeyword = { fg = p.grey5 }
  hl.BlinkCmpKindSnippet = { fg = p.orange }
  hl.BlinkCmpKindText = { fg = p.fg }
  hl.BlinkCmpKindEnum = { fg = p.yellow }
  hl.BlinkCmpKindEnumMember = { fg = p.orange }
  hl.BlinkCmpKindConstant = { fg = p.orange }
  hl.BlinkCmpDoc = { fg = p.fg, bg = bg_float }
  hl.BlinkCmpDocBorder = { fg = p.grey2, bg = bg_float }

  -- ───────────────────────── Indent Blankline ───────────────
  hl.IblIndent = { fg = p.grey0 }
  hl.IblScope = { fg = p.grey2 }
  hl.IndentBlanklineChar = { fg = p.grey0 }
  hl.IndentBlanklineContextChar = { fg = p.grey2 }

  -- ───────────────────────── Which-key ──────────────────────
  hl.WhichKey = { fg = p.yellow }
  hl.WhichKeyGroup = { fg = p.teal }
  hl.WhichKeySeparator = { fg = p.grey2 }
  hl.WhichKeyDesc = { fg = p.fg }
  hl.WhichKeyFloat = { bg = bg_float }
  hl.WhichKeyBorder = { fg = p.grey2, bg = bg_float }
  hl.WhichKeyValue = { fg = p.grey4 }

  -- ───────────────────────── Dashboard / Alpha ──────────────
  hl.DashboardHeader = { fg = p.yellow }
  hl.DashboardCenter = { fg = p.fg }
  hl.DashboardShortcut = { fg = p.grey4 }
  hl.DashboardFooter = { fg = p.grey2 }
  hl.AlphaHeader = { fg = p.yellow }
  hl.AlphaButtons = { fg = p.fg }
  hl.AlphaShortcut = { fg = p.grey4 }
  hl.AlphaFooter = { fg = p.grey2 }

  -- ───────────────────────── Lazy ───────────────────────────
  hl.LazyNormal = { fg = p.fg, bg = bg_float }
  hl.LazyButton = { fg = p.fg, bg = p.bg2 }
  hl.LazyButtonActive = { fg = p.bg0, bg = p.yellow }
  hl.LazyH1 = { fg = p.bg0, bg = p.yellow, bold = true }
  hl.LazySpecial = { fg = p.yellow }
  hl.LazyCommit = { fg = p.grey4 }
  hl.LazyReasonPlugin = { fg = p.yellow }
  hl.LazyReasonEvent = { fg = p.orange }
  hl.LazyReasonStart = { fg = p.green }
  hl.LazyReasonFt = { fg = p.teal }
  hl.LazyReasonCmd = { fg = p.grey5 }
  hl.LazyReasonKeys = { fg = p.blue }
  hl.LazyReasonImport = { fg = p.fg }
  hl.LazyReasonSource = { fg = p.grey4 }
  hl.LazyReasonRuntime = { fg = p.grey4 }

  -- ───────────────────────── Mason ──────────────────────────
  hl.MasonNormal = { fg = p.fg, bg = bg_float }
  hl.MasonHeader = { fg = p.bg0, bg = p.yellow, bold = true }
  hl.MasonHighlight = { fg = p.yellow }
  hl.MasonHighlightBlock = { fg = p.bg0, bg = p.yellow }
  hl.MasonHighlightBlockBold = { fg = p.bg0, bg = p.yellow, bold = true }
  hl.MasonMutedBlock = { fg = p.grey4, bg = p.bg2 }

  -- ───────────────────────── Noice ──────────────────────────
  hl.NoiceCmdline = { fg = p.fg }
  hl.NoiceCmdlineIcon = { fg = p.yellow }
  hl.NoiceCmdlinePopup = { fg = p.fg, bg = bg_float }
  hl.NoiceCmdlinePopupBorder = { fg = p.grey2, bg = bg_float }
  hl.NoiceConfirm = { fg = p.fg, bg = bg_float }
  hl.NoiceConfirmBorder = { fg = p.grey2, bg = bg_float }
  hl.NoiceMini = { fg = p.fg, bg = p.bg1 }
  hl.NoiceFormatProgressDone = { fg = p.bg0, bg = p.yellow }
  hl.NoiceFormatProgressTodo = { fg = p.grey4, bg = p.bg2 }

  -- ───────────────────────── Notify ─────────────────────────
  hl.NotifyERRORBorder = { fg = p.pink }
  hl.NotifyERRORIcon = { fg = p.pink }
  hl.NotifyERRORTitle = { fg = p.pink, bold = true }
  hl.NotifyWARNBorder = { fg = p.dim_yellow }
  hl.NotifyWARNIcon = { fg = p.dim_yellow }
  hl.NotifyWARNTitle = { fg = p.dim_yellow, bold = true }
  hl.NotifyINFOBorder = { fg = p.blue }
  hl.NotifyINFOIcon = { fg = p.blue }
  hl.NotifyINFOTitle = { fg = p.blue, bold = true }
  hl.NotifyDEBUGBorder = { fg = p.grey3 }
  hl.NotifyDEBUGIcon = { fg = p.grey3 }
  hl.NotifyDEBUGTitle = { fg = p.grey3, bold = true }
  hl.NotifyTRACEBorder = { fg = p.purple }
  hl.NotifyTRACEIcon = { fg = p.purple }
  hl.NotifyTRACETitle = { fg = p.purple, bold = true }

  -- ───────────────────────── Mini ───────────────────────────
  hl.MiniStatuslineFilename = { fg = p.grey4, bg = p.bg2 }
  hl.MiniStatuslineFileinfo = { fg = p.grey4, bg = p.bg2 }
  hl.MiniStatuslineDevinfo = { fg = p.grey4, bg = p.bg2 }
  hl.MiniStatuslineModeNormal = { fg = p.bg0, bg = p.yellow, bold = true }
  hl.MiniStatuslineModeInsert = { fg = p.bg0, bg = p.green, bold = true }
  hl.MiniStatuslineModeVisual = { fg = p.bg0, bg = p.blue, bold = true }
  hl.MiniStatuslineModeReplace = { fg = p.bg0, bg = p.orange, bold = true }
  hl.MiniStatuslineModeCommand = { fg = p.bg0, bg = p.teal, bold = true }
  hl.MiniStatuslineModeOther = { fg = p.bg0, bg = p.grey4, bold = true }
  hl.MiniCursorword = { underline = true }
  hl.MiniCursorwordCurrent = { underline = true }
  hl.MiniIndentscopeSymbol = { fg = p.grey2 }
  hl.MiniSurround = { fg = p.bg0, bg = p.orange }
  hl.MiniJump = { fg = p.bg0, bg = p.yellow }
  hl.MiniJump2dSpot = { fg = p.yellow, bold = true }
  hl.MiniFilesNormal = { link = "NeoTreeNormal" }
  hl.MiniFilesBorder = { link = "NeoTreeWinSeparator" }
  hl.MiniFilesCursorLine = { link = "NeoTreeCursorLine" }

  -- ───────────────────────── Trouble ────────────────────────
  hl.TroubleNormal = { fg = p.fg, bg = bg_sidebar }
  hl.TroubleText = { fg = p.fg }
  hl.TroubleCount = { fg = p.bg0, bg = p.yellow }
  hl.TroubleIndent = { fg = p.grey0 }

  -- ───────────────────────── Navic / Breadcrumbs ────────────
  hl.NavicText = { fg = p.grey4 }
  hl.NavicSeparator = { fg = p.grey2 }
  hl.NavicIconsFile = { fg = p.grey4 }
  hl.NavicIconsModule = { fg = p.fg }
  hl.NavicIconsNamespace = { fg = p.fg }
  hl.NavicIconsPackage = { fg = p.fg }
  hl.NavicIconsClass = { fg = p.yellow }
  hl.NavicIconsMethod = { fg = p.yellow }
  hl.NavicIconsProperty = { fg = p.fg }
  hl.NavicIconsField = { fg = p.fg }
  hl.NavicIconsConstructor = { fg = p.yellow }
  hl.NavicIconsEnum = { fg = p.yellow }
  hl.NavicIconsInterface = { fg = p.yellow }
  hl.NavicIconsFunction = { fg = p.yellow }
  hl.NavicIconsVariable = { fg = p.fg }
  hl.NavicIconsConstant = { fg = p.orange }
  hl.NavicIconsString = { fg = p.fg }
  hl.NavicIconsNumber = { fg = p.orange }
  hl.NavicIconsBoolean = { fg = p.orange }
  hl.NavicIconsArray = { fg = p.grey2 }
  hl.NavicIconsObject = { fg = p.grey2 }
  hl.NavicIconsKey = { fg = p.yellow }
  hl.NavicIconsNull = { fg = p.orange }
  hl.NavicIconsEnumMember = { fg = p.orange }
  hl.NavicIconsStruct = { fg = p.yellow }
  hl.NavicIconsEvent = { fg = p.orange }
  hl.NavicIconsOperator = { fg = p.grey5 }
  hl.NavicIconsTypeParameter = { fg = p.yellow }

  -- ───────────────────────── Flash ──────────────────────────
  hl.FlashLabel = { fg = p.bg0, bg = p.yellow, bold = true }
  hl.FlashMatch = { fg = p.fg, bg = p.bg_search }
  hl.FlashCurrent = { fg = p.bg0, bg = p.orange }
  hl.FlashBackdrop = { fg = p.grey2 }

  -- ───────────────────────── Illuminate ─────────────────────
  hl.IlluminatedWordText = { bg = "#252622" }
  hl.IlluminatedWordRead = { bg = "#252622" }
  hl.IlluminatedWordWrite = { bg = "#252622" }

  -- ───────────────────────── TreesitterContext ──────────────
  hl.TreesitterContext = { bg = p.bg1 }
  hl.TreesitterContextBottom = { underline = true, sp = p.grey0 }
  hl.TreesitterContextLineNumber = { fg = p.grey3, bg = p.bg1 }

  -- ───────────────────────── Bufferline ─────────────────────
  hl.BufferLineIndicatorSelected = { fg = p.yellow }
  hl.BufferLineFill = { bg = p.bg0 }

  -- ───────────────────────── Fidget ─────────────────────────
  hl.FidgetTask = { fg = p.grey4 }
  hl.FidgetTitle = { fg = p.yellow, bold = true }

  -- ───────────────────────── Aerial ─────────────────────────
  hl.AerialLine = { fg = p.yellow, bold = true }

  -- ───────────────────────── Snacks ─────────────────────────
  hl.SnacksIndent = { fg = p.grey0 }
  hl.SnacksIndentScope = { fg = p.grey2 }
  hl.SnacksDashboardHeader = { fg = p.yellow }
  hl.SnacksDashboardFooter = { fg = p.grey2 }
  hl.SnacksDashboardDesc = { fg = p.fg }
  hl.SnacksDashboardIcon = { fg = p.yellow }
  hl.SnacksDashboardKey = { fg = p.orange }
  hl.SnacksDashboardSpecial = { fg = p.teal }
  hl.SnacksNotifierInfo = { fg = p.blue }
  hl.SnacksNotifierWarn = { fg = p.dim_yellow }
  hl.SnacksNotifierError = { fg = p.pink }
  hl.SnacksNotifierDebug = { fg = p.grey3 }
  hl.SnacksNotifierTrace = { fg = p.purple }

  return hl
end

return M
