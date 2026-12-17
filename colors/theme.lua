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
    preproc  = "#c2c2c2",
    macro    = "#76582c",
    comment1 = "#979797",
    note     = "#8ca4b4",
    error    = "#b22f25",
    warn     = "#d19626",
    dtype    = "#214cc2",
    param    = "#214cc2",
    enum     = "#81961f",
    --
    grey1 = "#5c5c5c",
    grey2 = "#a8a8a8",
    grey3 = "#d6d6d6",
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

    --+ editor
    Background = { fg = colors.back },
    ColorColumn = { bg = colors.line },
    Conceal = { fg = colors.macro },
    CursorColumn = { bg = colors.line },
    CursorLine = { bg = colors.line },
    CursorLineNr = { fg = colors.keyword },
    CursorLineSign = { bg = colors.line },
    CursorLineFold = { bg = colors.line },
    Directory = { fg = colors.grey1, bold = true },
    EndOfBuffer = { fg = colors.back },
    Folded = { fg = "NONE", bg = colors.back },
    LineNr = { fg = colors.grey1 },
    LineNrAbove = { fg = colors.grey2 },
    LineNrBelow = { fg = colors.grey2 },
    Link = { fg = colors.grey1, bg = colors.back },
    MatchParen = { fg = colors.zfore, bg = colors.slate4 },
    NonText = { fg = colors.value2 },
    None = { fg = "NONE", bg = "NONE" },
    Normal = { fg = colors.fore, bg = colors.back },
    QuickFixLine = { fg = colors.value2, bg = colors.back },
    SignColumn = { fg = colors.grey1, bg = colors.back },
    SpecialKey = { fg = colors.value2 },
    Title = { fg = colors.grey1, bg = colors.back },
    Underlined = { fg = "NONE", underline = false },
    VertSplit = { fg = colors.grey3 },
    Whitespace = { fg = colors.back },
    WinBar = { fg = colors.fore, bg = colors.back },
    WinBarNC = { fg = colors.grey1, bg = colors.back },
    WinSeparator = { fg = colors.grey3 },
    --

    --+ search / selection
    CurSearch = { fg = colors.zfore, bg = colors.sel_bg },
    IncSearch = { fg = colors.zfore, bg = colors.sel_bg },
    Search = { fg = colors.zfore, bg = colors.grey3 },
    Visual = { bg = colors.zfore, fg = colors.zback },
    VM_Cursor = { fg = colors.zfore, bg = colors.vm_bg },
    VM_Extend = { fg = colors.zfore, bg = colors.sel_bg },
    VM_Insert = { fg = colors.zfore, bg = colors.vm_bg },
    VM_Mono = { fg = colors.zfore, bg = colors.sel_bg },
    --

    --+ ui
    FloatBorder = { fg = colors.grey2 },
    FloatNormal = { fg = colors.fore, bg = colors.back },
    FloatShadow = { bg = colors.line },
    FloatShadowThrough = { bg = colors.line },
    FloatTitle = { link = "FloatBorder" },
    helpCommand = { fg = colors.fore, bg = colors.grey3 },
    IndentLineColor = { fg = colors.grey3 },
    IndentScopeLineColor = { fg = colors.grey1 },
    ModeMsg = { link = "Question" },
    MoreMsg = { link = "Question" },
    MsgSeparator = { fg = colors.grey1 },
    NormalFloat = { fg = colors.fore, bg = colors.back },
    Pmenu = { fg = colors.fore, bg = colors.line },
    PmenuSel = { bg = colors.slate4 },
    PmenuShadow = { bg = colors.line },
    PmenuShadowThrough = { bg = colors.line },
    PmenuThumb = { bg = colors.grey3 },
    Question = { fg = colors.fore },
    StatusLine = { fg = colors.fore, bg = colors.back },
    StatusLineNC = { link = "StatusLine" },
    StatusLineRemote = { fg = colors.fore, bg = colors.sel_bg },
    TabLine = { fg = colors.grey1, bg = colors.line },
    TabLineFill = { bg = colors.back },
    TabLineSel = { fg = colors.fore, bg = colors.back, bold = true },
    WildMenu = { bg = colors.grey3 },
    --

    --+ diagnostics
    DiagnosticError = { fg = colors.error },
    DiagnosticHint = { fg = colors.note },
    DiagnosticInfo = { fg = colors.note },
    DiagnosticOk = { fg = colors.value1 },
    DiagnosticWarn = { fg = colors.warn },
    DiagnosticDeprecated = { sp = colors.comment1, underline = true },
    DiagnosticUnderlineError = { undercurl = true, sp = colors.error },
    DiagnosticUnderlineWarn = { undercurl = true, sp = colors.warn },
    DiagnosticUnderlineInfo = { undercurl = true, sp = colors.note },
    DiagnosticUnderlineHint = { undercurl = true, sp = colors.note },
    DiagnosticUnderlineOk = { undercurl = true, sp = colors.value1 },
    DiagnosticVirtualTextError = { fg = colors.error, bg = colors.line },
    DiagnosticVirtualTextWarn = { fg = colors.warn, bg = colors.line },
    DiagnosticVirtualTextInfo = { fg = colors.note, bg = colors.line },
    DiagnosticVirtualTextHint = { fg = colors.note, bg = colors.line },
    DiagnosticVirtualTextOk = { fg = colors.value1, bg = colors.line },
    DiagnosticSignError = { fg = colors.error },
    DiagnosticSignWarn = { fg = colors.warn },
    DiagnosticSignInfo = { fg = colors.note },
    DiagnosticSignHint = { fg = colors.note },
    DiagnosticSignOk = { fg = colors.value1 },
    Error = { fg = colors.zback, bg = colors.error },
    ErrorMsg = { fg = colors.error, bg = "none" },
    WarningMsg = { fg = colors.warn, bg = "none" },
    OkMsg = { fg = colors.value1 },
    --
    --+ diff / misc
    Added = { fg = colors.value1 },
    Changed = { fg = colors.note },
    Removed = { fg = colors.error },
    DiffAdd = { fg = colors.value1, bg = colors.line },
    DiffChange = { fg = colors.note, bg = colors.line },
    DiffDelete = { fg = colors.error, bg = colors.line },
    DiffText = { fg = colors.fore, bg = colors.grey4 },
    DiffTextAdd = { fg = colors.value1, bg = colors.grey4 },
    SpellBad = { undercurl = true, sp = colors.error },
    SpellCap = { undercurl = true, sp = colors.warn },
    SpellLocal = { undercurl = true, sp = colors.value1 },
    SpellRare = { undercurl = true, sp = colors.note },
    --

    --+ syntax
    Comment = { fg = colors.comment1 },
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
    Traits = { fg = colors.grey1 },
    -- C
    cIncluded = { fg = colors.path },
    cDefine = { link = "None" },
    -- zsh
    zshDeref = { fg = colors.grey2 },
    zshSubstDelim = { fg = colors.grey2 },
    zshSubstQuoted = { fg = colors.grey2 },
    --

    --+ treesitter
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
    -- cpp
    ["@keyword.operator.cpp"] = { link = "Keyword" },
    --

    --+ Semantic
    -- common
    ["@lsp.type.macro"] = { link = "Macro" },
    ["@lsp.type.namespace"] = { link = "Module" },
    ["@lsp.type.concept"] = { link = "Traits" },
    -- c++
    -- {} to highlight all preproc branches; dimmed color to snooze unactive ones
    ["@lsp.type.comment.cpp"] = {}, -- { fg = colors.grey4 },
    ["@lsp.type.operator.cpp"] = {},
    ["@lsp.type.typeParameter.cpp"] = { fg = colors.param },
    ["@lsp.type.templateParameter.cpp"] = { fg = colors.param },
    ["@lsp.mod.literal.cpp"] = { link = "Boolean" },

    -- markup
    ["@markup.heading.1"] = { fg = colors.slate1, bold = true },
    ["@markup.heading.2"] = { fg = colors.slate1, bold = true },
    ["@markup.heading.3"] = { fg = colors.slate2, bold = true },
    ["@markup.heading.4"] = { fg = colors.slate3, bold = true },
    ["@markup.heading.5"] = { fg = colors.slate3, bold = true },
    ["@markup.raw.block"] = { fg = colors.grey1 },
    ["@markup.raw.markdown_inline"] = { fg = colors.grey1 },
    --

    --+ telescope
    TelescopeBorder = { fg = colors.grey2 },
    TelescopeSelection = { bg = colors.line },
    TelescopeMatching = { fg = colors.value2 },
    TelescopeResultsDiffAdd = { fg = colors.value1, bg = colors.line },
    TelescopeResultsDiffChange = { fg = colors.note, bg = colors.line },
    TelescopeResultsDiffDelete = { fg = colors.error, bg = colors.line },
    --

    --+ nvim-tree
    NvimTreeFolderIcon = { link = "Directory" },
    NvimTreeWindowPicker = { fg = colors.fore, bg = colors.sel_bg },
    NvimTreeBookmarkHL = { sp = colors.value1 },
    NvimTreeCopiedHL = { sp = colors.note },
    NvimTreeCutHL = { sp = colors.error },
    NvimTreeDiagnosticErrorFileHL = { sp = colors.error },
    NvimTreeDiagnosticErrorFolderHL = { sp = colors.error },
    NvimTreeDiagnosticWarnFileHL = { sp = colors.warn },
    NvimTreeDiagnosticWarnFolderHL = { sp = colors.warn },
    NvimTreeDiagnosticInfoFileHL = { sp = colors.note },
    NvimTreeDiagnosticInfoFolderHL = { sp = colors.note },
    NvimTreeDiagnosticHintFileHL = { sp = colors.note },
    NvimTreeDiagnosticHintFolderHL = { sp = colors.note },
    --

    --+ Extmarks
    LspReferenceText = { fg = colors.fore, bg = colors.grey4 },
    Todo = { fg = colors.value2, bold = true },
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
    MasonHighlightBlockBold = { fg = colors.fore, bg = colors.slate4 },
    MasonMutedBlock = { fg = colors.fore, bg = colors.grey3 },
    MasonMuted = { fg = colors.value2 },
    MasonHighlight = { fg = colors.grey1 },
    --

    --+ Flash
    FlashBackdrop = { fg = colors.grey3, bg = "NONE" },
    FlashCurrent = { fg = colors.grey1, bg = "NONE" },
    FlashPromptIcon = { fg = "NONE", bg = "NONE" },
    --


    --+ RenderMarkdown
    RenderMarkdownH1Bg = { link = "markup.heading.1.markdown" },
    RenderMarkdownH2Bg = { link = "markup.heading.2.markdown" },
    RenderMarkdownH3Bg = { link = "markup.heading.3.markdown" },
    RenderMarkdownH4Bg = { link = "markup.heading.4.markdown" },
    RenderMarkdownH5Bg = { link = "markup.heading.5.markdown" },
    RenderMarkdownH6Bg = { link = "markup.heading.6.markdown" },
    RenderMarkdownSign = { fg = colors.comment1, bg = colors.back },
    --

    --+ Opencode
    OpencodeBorder = { fg = colors.grey2 },
    OpencodeToolBorder = { fg = colors.grey3, nocombine = true },
    OpencodeSessionTabPendingPermission = { fg = colors.warn, bg = colors.line, bold = true },
    OpencodeSessionTabPendingQuestion = { fg = colors.note, bg = colors.line, bold = true },
    OpencodeQueued = { fg = colors.warn, bold = true },
    OpencodeDiffAdd = { bg = colors.vm_bg },
    OpencodeDiffDelete = { bg = colors.sel_bg },
    OpencodeDiffGutter = { fg = colors.grey2, bg = colors.back },
    OpencodeDiffAddGutter = { fg = colors.value1, bg = colors.line },
    OpencodeDiffDeleteGutter = { fg = colors.error, bg = colors.line },
    OpencodeRevertBorder = { bg = colors.warn },
    OpencodePermissionBorder = { fg = colors.warn, nocombine = true },
    OpencodePermissionTitle = { fg = colors.warn },
    OpencodeAgentPlan = { bg = colors.param, fg = colors.zback, bold = true },
    OpencodeAgentBuild = { bg = colors.grey1, fg = colors.zback, bold = true },
    OpencodeAgentCustom = { bg = colors.grey2, fg = colors.zback, bold = true },
    OpencodeContextualActions = { bg = colors.grey3, fg = colors.fore, bold = true },
    OpencodeInputLegend = { bg = colors.grey1, fg = colors.back, bold = false },
    OpencodeGuardDenied = { fg = colors.error, bold = true },
    OpencodeContextBar = { fg = colors.param },
    OpencodeReference = { fg = colors.note },
    OpencodeDialogOptionHover = { bg = colors.sel_bg, fg = colors.param },
    OpencodeQuestionBorder = { fg = colors.grey3 },
    OpencodeQuestionTabActive = { bg = colors.sel_bg, fg = colors.param, bold = true },
    OpencodeQuestionTabDone = { fg = colors.value1, bold = true },
    OpencodeQuestionTabPending = { fg = colors.comment1 },
    OpencodeQuestionKeyHint = { fg = colors.param, bold = true },
    OpencodeChangedLines = { bg = colors.vm_bg },
    OpencodeBackgroundBadge = { fg = colors.grey1, bg = colors.grey4 },
    OpencodeBackgroundBadgeFailed = { fg = colors.error, bg = colors.line },
    --
  }

  -- apply highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

setup()
