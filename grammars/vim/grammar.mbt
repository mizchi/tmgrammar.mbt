///| Auto-generated grammar module for vim
///  Generated from vim.tmLanguage.json

///|
/// Get the vim grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.viml",
    name="viml",
    file_types=[],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("\\bcom([!\\s])"),
    @lib.GrammarRule::simple("\\bau([!\\s])"),
    @lib.GrammarRule::simple("-bang"),
    @lib.GrammarRule::simple("-nargs=[*+0-9]+"),
    @lib.GrammarRule::simple("-complete=\\S+"),
    @lib.GrammarRule::simple("(aug(roup)?)"),
    @lib.GrammarRule::simple("(augroup\\sEND|$)"),
    @lib.GrammarRule::simple("((\\s+)?\"\"\")"),
    @lib.GrammarRule::simple("^(?!\")"),
    @lib.GrammarRule::simple("^\"\\svim:.*"),
    @lib.GrammarRule::simple("(\\s+\"\\s+)(?!\")"),
    @lib.GrammarRule::simple("$"),
    @lib.GrammarRule::simple("\\{\\{\\{\\d?$"),
    @lib.GrammarRule::simple("}}}\\d?"),
    @lib.GrammarRule::simple("^(\\s+)?\""),
    @lib.GrammarRule::simple("\\b(true|false)\\b"),
    @lib.GrammarRule::simple("\\b([0-9]+)\\b"),
    @lib.GrammarRule::simple("(([abgs]:)?[#.0-9A-Z_a-z]{2,})\\b(?=\\()"),
    @lib.GrammarRule::simple(
      "\\b(if|while|for|return|au(g(?:|roup))|else(if|)?|do|in)\\b",
    ),
    @lib.GrammarRule::simple("\\b(end(?:|if|for|while))\\s|$"),
    @lib.GrammarRule::simple(
      "\\b(break|continue|try|catch|endtry|finally|finish|throw|range)\\b",
    ),
    @lib.GrammarRule::simple("\\b(func??|function|endfunction|endfunc)\\b"),
    @lib.GrammarRule::simple("\\b(normal|silent)\\b"),
    @lib.GrammarRule::simple("(<)"),
    @lib.GrammarRule::simple("([>\\s])"),
    @lib.GrammarRule::simple("(?<=:\\s)(.+)"),
    @lib.GrammarRule::simple("(?i:(bang|buffer|expr|nop|plug|sid|silent))"),
    @lib.GrammarRule::simple("(?i:([acdms]-\\w))"),
    @lib.GrammarRule::simple("(?i:(F[0-9]+))"),
    @lib.GrammarRule::simple(
      "(?i:(bs|bar|cr|del|down|esc|left|right|space|tab|up|leader))",
    ),
    @lib.GrammarRule::simple("\\b(([cinostvx]?(nore)?map))\\b"),
    @lib.GrammarRule::simple("([!#+=?\\\\~])"),
    @lib.GrammarRule::simple(" ([-.:]|[\\&|]{2})( |$)"),
    @lib.GrammarRule::simple("(\\.{3})"),
    @lib.GrammarRule::simple("( [<>] )"),
    @lib.GrammarRule::simple("(>=)"),
    @lib.GrammarRule::simple("([()])"),
    @lib.GrammarRule::simple("(,)"),
    @lib.GrammarRule::simple("\\b(call|let|unlet)\\b"),
    @lib.GrammarRule::simple("\\b(a(?:bort|utocmd))\\b"),
    @lib.GrammarRule::simple("\\b(set(l(?:|ocal))?)\\b"),
    @lib.GrammarRule::simple("\\b(com(mand)?)\\b"),
    @lib.GrammarRule::simple("\\b(color(scheme)?)\\b"),
    @lib.GrammarRule::simple("\\b(Plug(?:|in))\\b"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("(\"|$)"),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple("('|$)"),
    @lib.GrammarRule::simple("/(\\\\\\\\|\\\\/|[^\\n/])*/"),
    @lib.GrammarRule::simple(
      "(add|call|delete|empty|extend|get|has|isdirectory|join|printf)(?=\\()",
    ),
    @lib.GrammarRule::simple(
      "\\b(echo(m|hl)?|exe(cute)?|redir|redraw|sleep|so(urce)?|wincmd|setf)\\b",
    ),
    @lib.GrammarRule::simple(
      "(&(cpo|isk|omnifunc|paste|previewwindow|rtp|tags|term|wrap))",
    ),
    @lib.GrammarRule::simple("(&(shell(cmdflag|redir)?))"),
    @lib.GrammarRule::simple("<args>"),
    @lib.GrammarRule::simple("\\b(None|ErrorMsg|WarningMsg)\\b"),
    @lib.GrammarRule::simple(
      "\\b(Comment|Constant|String|Character|Number|Boolean|Float|Identifier|Function|Statement|Conditional|Repeat|Label|Operator|Keyword|Exception|PreProc|Include|Define|Macro|PreCondit|Type|StorageClass|Structure|Typedef|Special|SpecialChar|Tag|Delimiter|SpecialComment|Debug|Underlined|Ignore|Error|Todo)\\b",
    ),
    @lib.GrammarRule::simple("syn(tax)? case (ignore|match)"),
    @lib.GrammarRule::simple(
      "syn(tax)? (clear|enable|include|off|on|manual|sync)",
    ),
    @lib.GrammarRule::simple(
      "\\b(contained|display|excludenl|fold|keepend|oneline|skipnl|skipwhite|transparent)\\b",
    ),
    @lib.GrammarRule::simple(
      "\\b(add|containedin|contains|matchgroup|nextgroup)=",
    ),
    @lib.GrammarRule::simple("((start|skip|end)=)(\\+\\S+\\+\\s)?"),
    @lib.GrammarRule::simple(
      "(syn(?:|tax))\\s+(cluster|keyword|match|region)(\\s+\\w+\\s+)(contained)?",
    ),
    @lib.GrammarRule::simple(
      "(hi(?:|ghlight))\\s+(def(?:|ault))\\s+(link)\\s+(\\w+)\\s+(\\w+)",
    ),
    @lib.GrammarRule::simple("https?://\\S+"),
    @lib.GrammarRule::simple("(?<=\\()([A-Za-z]+)(?=\\))"),
    @lib.GrammarRule::simple("\\b([abgls]:[#.0-9A-Z_a-z]+)\\b(?!\\()"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "\\bcom([!\\s])", "\\bau([!\\s])", "-bang", "-nargs=[*+0-9]+", "-complete=\\S+",
    "(aug(roup)?)", "(augroup\\sEND|$)", "((\\s+)?\"\"\")", "^(?!\")", "^\"\\svim:.*",
    "(\\s+\"\\s+)(?!\")", "$", "\\{\\{\\{\\d?$", "}}}\\d?", "^(\\s+)?\"", "\\b(true|false)\\b",
    "\\b([0-9]+)\\b", "(([abgs]:)?[#.0-9A-Z_a-z]{2,})\\b(?=\\()", "\\b(if|while|for|return|au(g(?:|roup))|else(if|)?|do|in)\\b",
    "\\b(end(?:|if|for|while))\\s|$", "\\b(break|continue|try|catch|endtry|finally|finish|throw|range)\\b",
    "\\b(func??|function|endfunction|endfunc)\\b", "\\b(normal|silent)\\b", "(<)",
    "([>\\s])", "(?<=:\\s)(.+)", "(?i:(bang|buffer|expr|nop|plug|sid|silent))", "(?i:([acdms]-\\w))",
    "(?i:(F[0-9]+))", "(?i:(bs|bar|cr|del|down|esc|left|right|space|tab|up|leader))",
    "\\b(([cinostvx]?(nore)?map))\\b", "([!#+=?\\\\~])", " ([-.:]|[\\&|]{2})( |$)",
    "(\\.{3})", "( [<>] )", "(>=)", "([()])", "(,)", "\\b(call|let|unlet)\\b", "\\b(a(?:bort|utocmd))\\b",
    "\\b(set(l(?:|ocal))?)\\b", "\\b(com(mand)?)\\b", "\\b(color(scheme)?)\\b", "\\b(Plug(?:|in))\\b",
    "\"", "(\"|$)", "'", "('|$)", "/(\\\\\\\\|\\\\/|[^\\n/])*/", "(add|call|delete|empty|extend|get|has|isdirectory|join|printf)(?=\\()",
    "\\b(echo(m|hl)?|exe(cute)?|redir|redraw|sleep|so(urce)?|wincmd|setf)\\b", "(&(cpo|isk|omnifunc|paste|previewwindow|rtp|tags|term|wrap))",
    "(&(shell(cmdflag|redir)?))", "<args>", "\\b(None|ErrorMsg|WarningMsg)\\b", "\\b(Comment|Constant|String|Character|Number|Boolean|Float|Identifier|Function|Statement|Conditional|Repeat|Label|Operator|Keyword|Exception|PreProc|Include|Define|Macro|PreCondit|Type|StorageClass|Structure|Typedef|Special|SpecialChar|Tag|Delimiter|SpecialComment|Debug|Underlined|Ignore|Error|Todo)\\b",
    "syn(tax)? case (ignore|match)", "syn(tax)? (clear|enable|include|off|on|manual|sync)",
    "\\b(contained|display|excludenl|fold|keepend|oneline|skipnl|skipwhite|transparent)\\b",
    "\\b(add|containedin|contains|matchgroup|nextgroup)=", "((start|skip|end)=)(\\+\\S+\\+\\s)?",
    "(syn(?:|tax))\\s+(cluster|keyword|match|region)(\\s+\\w+\\s+)(contained)?",
    "(hi(?:|ghlight))\\s+(def(?:|ault))\\s+(link)\\s+(\\w+)\\s+(\\w+)", "https?://\\S+",
    "(?<=\\()([A-Za-z]+)(?=\\))", "\\b([abgls]:[#.0-9A-Z_a-z]+)\\b(?!\\()",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  66
}
