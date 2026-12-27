local colors = {
  -- stylua: ignore start
  text               = "#e7ecf9",
  type               = "#a7b8e2",
  keyword            = "#cccccc",
  blue               = "#7fb4ff",
  orange             = "#d6aa78",
  string             = "#99cc99",
  comment            = "#c9b58c",
  dim                = "#6c78a3",

  red                = "#bf616a",
  brick              = "#875f5f",
  yellow_light       = "#f0d49c",
  gray               = "#949494",
  dark_dark          = "#0f1a23",
  gray_dark          = "#6b6b6b",
  light_gray_dark    = "#555555",
  lighter_gray_dark  = "#4a4a4a",
  cursor_col         = "#303030",
  ml_bg              = "#2f313f",
  ml_git_branch      = "#d9d9d9",
  white              = "#ffffff",
  -- stylua: ignore end
}

--- @param name string
--- @param val vim.api.keyset.highlight
local function h(name, val)
  vim.api.nvim_set_hl(0, name, val)
end

-- stylua: ignore start
local c = {
  text               = colors.text,
  fn                 = colors.text,
  keyword            = colors.keyword,
  operator           = colors.type,
  noise              = colors.type,
  type               = colors.type,
  string             = colors.string,
  number             = colors.orange,
  orange             = colors.orange,
  comment            = colors.comment,
  dim                = colors.dim,
  diff_text          = colors.white,
  error              = colors.red,
  warning            = colors.orange,
  hint               = colors.blue,
  blue               = colors.blue,
  deprecated         = colors.brick,

  -- Popup menu
  search_fg          = colors.white,
  pmenu_fg           = colors.text,
  pmenu_sel_bg       = colors.gray_dark,
  pmenu_thumb_bg     = colors.dark_dark,

  diff_change_fg     = colors.yellow_light,
  visual_bg          = colors.light_gray_dark,
  cursor_col_bg      = colors.lighter_gray_dark,
  color_col_bg       = colors.cursor_col,
  diff_add_bg        = colors.gray,
  diff_del_bg        = colors.brick,
  diff_line_fg       = colors.dark_dark,
  diff_line_bg       = colors.light_gray_dark,
  linenr             = colors.dim,

  ml_bg              = colors.ml_bg,
  ml_fg              = colors.ml_git_branch,
  ml_secondary_fg    = colors.white,

  float_bg           = nil,
}

h("Normal",                             { fg = c.text,               bg = "none" })
h("NormalFloat",                        { bg = c.float_bg })

h("Function",                           { fg = c.fn })
h("Keyword",                            { fg = c.keyword,            bold = false })
h("Error",                              { fg = c.error,              italic = true })
h("Warning",                            { fg = c.warning,            italic = true })
h("Hint",                               { fg = c.hint })
h("Special",                            { fg = c.orange })
h("String",                             { fg = c.string })
h("Search",                             { fg = c.search_fg,          reverse = true })
h("IncSearch",                          { reverse = true })
h("MatchParen",                         {})
h("Type",                               { fg = c.type })
h("TypeDef",                            { fg = c.type })
h("Pmenu",                              { fg = c.pmenu_fg })
h("PmenuSel",                           { fg = c.pmenu_fg,           bg = c.pmenu_sel_bg, bold = true })
h("PmenuThumb",                         { fg = c.orange,             bg = c.pmenu_thumb_bg })
h("Operator",                           { fg = c.operator })
h("Visual",                             { bg = c.visual_bg })
h("Conditional",                        { fg = c.keyword,            bold = true })
h("Macro",                              { fg = c.orange })
h("Define",                             { fg = c.keyword,            bold = true })
h("Structure",                          { fg = c.type,               italic = true })
h("Mute",                               { fg = c.dim })

h("Title",                              { fg = c.blue,               bold = true })
h("URI",                                {})
h("LineNr",                             { fg = c.linenr })

h("Noise",                              { fg = c.noise })
h("NonText",                            { fg = c.dim,                italic = true })
h("NotNormal",                          { fg = c.text })
h("CursorLineNr",                       { fg = c.orange })
h("ColorCol",                           { bg = c.color_col_bg })
h("CursorCol",                          { bg = c.cursor_col_bg })
h("Builtin",                            { fg = c.orange })
h("NetrwDir",                           { fg = c.orange,             bold = true })
h("Number",                             { fg = c.number })
h("SpecialChar",                        { fg = c.orange,             italic = true })

h("Directory",                          { fg = c.orange,             bold = true })

h("Tag",                                { fg = c.orange,             bold = true })
h("SecondaryTag",                       { fg = c.type,               italic = true })
h("TSMember",                           { fg = c.text })
h("MDmeta",                             { fg = c.dim })
h("MDlabel",                            { fg = c.type,               bold = true })
h("MDlink",                             { fg = c.dim,                italic = true })

h("DiffAdd",                            { bg = c.diff_add_bg,        bold = true })
h("DiffAdded",                          { bg = c.diff_add_bg })
h("DiffChange",                         { fg = c.diff_change_fg,     italic = true })
h("DiffDelete",                         { bg = c.diff_del_bg })
h("DiffLine",                           { fg = c.diff_line_fg,       bg = c.diff_line_bg, underline = true })
h("DiffRemoved",                        { bg = c.diff_del_bg })
h("DiffText",                           { fg = c.diff_text })

h("MinLineMode",                        { fg = c.hint,               bg = c.ml_bg,        bold = true })
h("MinLineGitBranch",                   { fg = c.ml_fg,              bg = c.ml_bg,        bold = true })
h("MinLinePrimaryText",                 { fg = c.ml_fg,              bg = c.ml_bg,        bold = true })
h("MinLineSecondaryText",               { fg = c.ml_secondary_fg,    bg = c.ml_bg })

h("Deprecated",                         { fg = c.deprecated,         italic = true })

h("TodoComment",                        { fg = c.orange,             italic = true, bold = true })
h("TodoWarn",                           { fg = c.orange,             italic = true, bold = true })

h("Comment",                            { fg = c.comment,            italic = true })
h("EndOfBuffer",                        { link = "Mute" })
h("Delimiter",                          { link = "NotNormal" })
h("Identifier",                         { link = "Normal" })
h("Statement",                          { link = "Keyword" })
h("SignColumn",                         { link = "Mute" })
h("FoldColumn",                         { link = "LineNr" })
h("Folded",                             { link = "NonText" })
h("ColorColumn",                        { link = "ColorCol" })
h("PreProc",                            { link = "Macro" })

h("helpHeader",                         { link = "Normal" })
h("helpHeadline",                       { link = "Title" })
h("helpHyperTextEntry",                 { link = "Normal" })
h("helpIgnore",                         { link = "NonText" })
h("helpOption",                         { link = "String" })
h("helpSectionDelim",                   { link = "Noise" })

h("ErrorMsg",                           { link = "Error" })
h("ModeMsg",                            { link = "Normal" })
h("@string.docstring",                  { link = "Comment" })
h("@function.builtin",                  { link = "Builtin" })
h("@namespace",                         { link = "Normal" })
h("@lsp.type.namespace",                { link = "Normal" })
h("Whitespace",                         { link = "NonText" })
h("NvimInternalError",                  { link = "Error" })
h("FloatBorder",                        { link = "NonText" })
h("Include",                            { link = "Keyword" })
h("Conceal",                            { link = "NonText" })

h("@variable.member.typescript",        { link = "TSMember" })
h("@keyword.directive.markdown",        { link = "MDmeta" })
h("@markup.link.label.markdown_inline", { link = "MDlabel" })
h("@markup.link.markdown_inline",       { link = "URI" })
h("@markup.link.url.markdown_inline",   { link = "MDlink" })

h("@build_tag",                         { link = "Macro" })

h("@comment.error",                     { link = "DiagnosticError" })
h("@comment.warning",                   { link = "TodoComment" })
h("@comment.todo",                      { link = "TodoWarn" })

h("@constructor",                       { link = "Delimiter" })
h("@lsp.type.builtin",                  { link = "Keyword" })
h("@lsp.type.macro.rust",               { link = "Macro" })
h("@lsp.typemod.derive.macro.rust",     { link = "Macro" })
h("@lsp.type.enumMember.rust",          { link = "Special" })

h("@keyword.function.odin",             { link = "Function" })

h("BlinkCmpMenu",                       { link = "Pmenu" })
h("BlinkCmpMenuBorder",                 { link = "Pmenu" })
h("BlinkCmpMenuSelection",              { link = "PmenuSel" })
h("BlinkCmpScrollBarThumb",             { link = "PmenuThumb" })
h("BlinkCmpLabelDeprecated",            { link = "Deprecated" })

-- stylua: ignore end
