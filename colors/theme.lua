-- nvim/colors/theme.lua
local function setup()
  vim.o.background = "light"
  local colors = {
    zfore    = "#000000",
    zback    = "#ffffff",
    fore     = "#000000",
    back     = "#f3f3f3",
    line     = "#f0f0f0",
    sel_bg   = "#bed6e6",
    vm_bg    = "#d5d5d0",
    value1   = "#81961f",
    value2   = "#81961f",
    type     = "#565656",
    keyword  = "#565656",
    path     = "#81961f",
    preproc  = "#c5c5c5",
    macro    = "#7a6028",
    comment  = "#a1a1a1",
    note     = "#8ca4b4",
    error    = "#9a3a33",
    warn     = "#d19626",
    dtype    = "#624f9a",
    param    = "#624f9a",
    enum     = "#81961f",
    inactive = "#c5c5c5",
    --
    grey1 = "#5c5c5c",
    grey2 = "#a8a8a8",
    grey3 = "#cecece",
    grey4 = "#e6e6e6",
    --
    slate1 = "#3e5a6b",
    slate2 = "#557387",
    slate3 = "#7b95a6",
    slate4 = "#a8bcc9",
    --
    orange4 = "#d19626",
  }

  local highlights = {

    --+ Editor
    Background = { fg = colors.back },
    ColorColumn = { bg = colors.line },
    Conceal = { fg = colors.macro },
    CursorColumn = { bg = colors.line },
    CursorLine = { bg = colors.line },
    CursorLineNr = { fg = colors.keyword },
    Directory = { fg = colors.grey1, bold = true },
    EndOfBuffer = { fg = colors.back },
    Folded = { fg = "NONE", bg = colors.back },
    Inactive = { fg = colors.inactive, bg = "NONE" },
    LineNr = { fg = colors.grey1 },
    Link = { fg = colors.grey1, bg = colors.back },
    MatchParen = { fg = colors.zfore, bg = colors.sel_bg, bold = true},
    NonText = { fg = colors.value2 },
    None = { fg = "NONE", bg = "NONE" },
    Normal = { fg = colors.fore, bg = colors.back },
    QuickFixLine = { fg = colors.value2, bg = colors.back },
    SpecialKey = { fg = colors.value2 },
    Title = { fg = colors.grey1, bg = colors.back },
    Underlined = { fg = "NONE", underline = false },
    VertSplit = { fg = colors.grey3 },
    Whitespace = { fg = colors.back },
    WinSeparator = { fg = colors.grey3 },
    --

    --+ Search / Selection
    CurSearch = { fg = colors.zfore, bg = colors.sel_bg },
    IncSearch = { fg = colors.zfore, bg = colors.sel_bg },
    Search = { fg = colors.zfore, bg = colors.grey3 },
    Visual = { bg = colors.zfore, fg = colors.zback },
    VM_Cursor = { fg = colors.zfore, bg = colors.vm_bg },
    VM_Extend = { fg = colors.zfore, bg = colors.sel_bg },
    VM_Insert = { fg = colors.zfore, bg = colors.vm_bg },
    VM_Mono = { fg = colors.zfore, bg = colors.sel_bg },
    --

    --+ Ui
    FloatBorder = { fg = colors.grey2 },
    FloatNormal = { fg = colors.fore, bg = colors.back },
    FloatTitle = { link = "FloatBorder" },
    helpCommand = { fg = colors.fore, bg = colors.grey3 },
    IndentLineColor = { fg = colors.grey3 },
    IndentScopeLineColor = { fg = colors.grey1 },
    ModeMsg = { link = "Question" },
    MoreMsg = { link = "Question" },
    MsgSeparator = { fg = colors.grey1 },
    NormalFloat = { fg = colors.fore, bg = colors.back },
    Pmenu = { fg = colors.fore, bg = colors.line },
    PmenuSel = { bg = colors.sel_bg },
    PmenuThumb = { bg = colors.grey3 },
    Question = { fg = colors.fore },
    StatusLine = { fg = colors.fore, bg = colors.back },
    StatusLineNC = { link = "StatusLine" },
    WildMenu = { bg = colors.grey3 },
    --

    --+ Diagnostics
    DiagnosticError = { fg = colors.error },
    DiagnosticHint = { fg = colors.note },
    DiagnosticInfo = { fg = colors.note },
    DiagnosticOk = { fg = colors.value1 },
    DiagnosticWarn = { fg = colors.warn },
    Error = { fg = colors.zback, bg = colors.error },
    ErrorMsg = { fg = colors.error, bg = "none" },
    WarningMsg = { fg = colors.warn, bg = "none" },
    --

    --+ Syntax
    Comment = { fg = colors.comment },
    String = { fg = colors.value2 },
    Character = { fg = colors.value2 },
    Number = { fg = colors.value2 },
    Float = { fg = colors.value2 },
    Boolean = { fg = colors.value1 },
    Identifier = { fg = colors.fore },
    Function = { fg = colors.fore },
    Type = { fg = colors.type },
    Special = { fg = colors.value2 },
    SpecialChar = { fg = colors.value2 },
    Keyword = { fg = colors.keyword },
    Qualifier = { fg = colors.type },
    Constant = { fg = colors.value2 },
    Attribute = { link = "PreProc" },
    Statement = { fg = colors.grey1 },
    Conditional = { fg = colors.keyword },
    Repeat = { fg = colors.grey1 },
    Label = { fg = colors.grey1 },
    Operator = { fg = colors.fore },
    Delimiter = { fg = colors.fore },
    Variable = { fg = colors.fore },
    Macro = { fg = colors.macro },
    Module = { fg = colors.fore },
    PreProc = { fg = colors.preproc },
    Trait = { fg = colors.grey1 },
    Param = { fg = colors.param },
    -- c
    cIncluded = { fg = colors.path },
    cDefine = { link = "None" },
    -- zsh
    zshDeref = { fg = colors.grey2 },
    zshSubstDelim = { fg = colors.grey2 },
    zshSubstQuoted = { fg = colors.grey2 },
    --

    --+ Treesitter
    -- common
    ["@attribute"] = { link = "Attribute" },
    ["@constant"] = { link = "Variable" },
    ["@constant.macro"] = { link = "Macro" },
    ["@constant.builtin"] = { fg = colors.value1 },
    ["@constant.special"] = { fg = colors.value1 },
    ["@constructor"] = { link = "Type" },
    ["@decorator"] = { link = "PreProc" },
    ["@keyword"] = { link = "Keyword" },
    ["@keyword.directive"] = { link = "PreProc" },
    ["@keyword.import"] = { link = "PreProc" },
    ["@keyword.type"] = { link = "Type" },
    ["@keyword.modifier"] = { link = "Qualifier" },
    ["@keyword.operator"] = { link = "Function" },
    ["@type"] = { link = "Type" },
    ["@type.builtin"] = { link = "Type" },
    ["@function.builtin"] = { link = "Function" },
    ["@qualifier"] = { link = "Qualifier" },
    ["@module"] = { link = "Module" },
    ["@include.path"] = { link = "cIncluded" },
    ["@preproc"] = { link = "PreProc" },
    ["@punctuation.special"] = { fg = colors.fore },
    ["@punctuation.bracket"] = {},
    ["@spell"] = { link = "Spell" },
    ["@variable"] = { link = "Variable" },
    ["@variable.builtin"] = { link = "@constant.builtin" },
    -- doxygen
    ["@keyword.doxygen"] = { link = "PreProc"},
    -- markup
    ["@markup.link"] = { link = "Link" },
    ["@markup.math.latex"] = { fg = colors.grey1 },
    -- mojo
    ["@keyword.mojo"] = { fg = colors.keyword },
    ["@constant.mojo"] = { fg = colors.fore },
    ["@enum.mojo"] = { fg = colors.enum },
    ["@dtype.mojo"] = { fg = colors.dtype },
    --

    --+ Semantic
    -- common
    ["@lsp.mod.documentation"] = { link = "Comment" },
    ["@lsp.mod.inactive"] = { link = "Inactive" },
    ["@lsp.mod.literal"] = { link = "Boolean" },
    ["@lsp.type.attribute"] = { link = "PreProc" },
    ["@lsp.type.concept"] = { link = "Trait" },
    ["@lsp.type.header.cpp"] = { link = "String" },
    ["@lsp.type.macro"] = { link = "Macro" },
    ["@lsp.type.directive"] = { link = "PreProc" },
    ["@lsp.type.escape"] = { link = "String" },
    ["@lsp.type.formatSpecifier"] = { link = "String" },
    ["@lsp.type.primitive"] = { link = "Type" },
    ["@lsp.typemod.keyword.inactive"] = { link = "Inactive" },
    -- c++
    ["@lsp.type.namespace.cpp"] = { link = "Module" },
    ["@lsp.type.typeAlias.cpp"] = { link = "Type" },

    -- Markup
    ["@markup.heading.1"] = { fg = colors.slate1, bold = true },
    ["@markup.heading.2"] = { fg = colors.slate1, bold = true },
    ["@markup.heading.3"] = { fg = colors.slate2, bold = true },
    ["@markup.heading.4"] = { fg = colors.slate3, bold = true },
    ["@markup.heading.5"] = { fg = colors.slate3, bold = true },
    ["@markup.raw.block"] = { fg = colors.grey1 },
    ["@markup.raw.markdown_inline"] = { fg = colors.grey1 },
    --

    --+ Telescope
    TelescopeBorder = { fg = colors.grey2 },
    TelescopeSelection = { bg = colors.line },
    TelescopeMatching = { fg = colors.value2 },
    --

    --+ Nvim-Tree
    NvimTreeFolderIcon = { link = "Directory" },
    --

    --+ Extmarks
    LspReferenceText = { fg = colors.fore, bg = colors.grey4 },
    TodofgNOTE = { fg = colors.note },
    TodoBgNOTE = { fg = colors.zfore, bg = colors.note, bold = true },
    TodoSignNOTE = { fg = colors.note },
    TodofgTEST = { fg = colors.error },
    TodoBgTEST = { fg = colors.zback, bg = colors.error, bold = true },
    TodoSignTEST = { fg = colors.error },
    DiagnosticUnnecessary = {},
    --

    --+ Mason
    MasonHeader = { bg = colors.orange4 },
    MasonHighlightBlockBold = { fg = colors.fore, bg = colors.sel_bg },
    MasonMutedBlock = { fg = colors.fore, bg = colors.grey3 },
    MasonMuted = { fg = colors.value2 },
    MasonHighlight = { fg = colors.grey1 },
    --

    --+ RenderMarkdown
    RenderMarkdownH1Bg = { link = "markup.heading.1.markdown" },
    RenderMarkdownH2Bg = { link = "markup.heading.2.markdown" },
    RenderMarkdownH3Bg = { link = "markup.heading.3.markdown" },
    RenderMarkdownH4Bg = { link = "markup.heading.4.markdown" },
    RenderMarkdownH5Bg = { link = "markup.heading.5.markdown" },
    RenderMarkdownH6Bg = { link = "markup.heading.6.markdown" },
    --

  }

  -- Apply highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

setup()
