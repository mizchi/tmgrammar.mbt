///| Auto-generated grammar module for svelte
///  Generated from svelte.tmLanguage.json

///|
/// Get the svelte grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.svelte",
    name="svelte",
    file_types=["svelte"],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("(?<=>)(?!</)"),
    @lib.GrammarRule::simple("(?=</)"),
    @lib.GrammarRule::simple(
      "(?<![\"$'./_[:alnum:]])\\$(?=[_[:alpha:]][$_[:alnum:]]*)",
    ),
    @lib.GrammarRule::simple(
      "(?<![\"$'./_[:alnum:]])(\\$\\$)(?=props|restProps|slots)",
    ),
    @lib.GrammarRule::simple("(?<=>)\\s"),
    @lib.GrammarRule::simple("(?=</template)"),
    @lib.GrammarRule::simple("(?<![:=])\\s*(\\{@attach\\s)"),
    @lib.GrammarRule::simple("(})"),
    @lib.GrammarRule::simple(
      "(?<!<)(on|use|bind|transition|in|out|animate|let|class|style)(:)(?:((?:--)?[$_[:alpha:]][-$_[:alnum:]]*(?=\\s*=))|((?:--)?[$_[:alpha:]][-$_[:alnum:]]*))((\\|\\w+)*)",
    ),
    @lib.GrammarRule::simple("(?=\\s*+[^=\\s])"),
    @lib.GrammarRule::simple("\\w+"),
    @lib.GrammarRule::simple("\\|"),
    @lib.GrammarRule::simple("="),
    @lib.GrammarRule::simple("(?<=[^=\\s])(?!\\s*=)|(?=/?>)"),
    @lib.GrammarRule::simple("on|use|bind"),
    @lib.GrammarRule::simple("transition|in|out|animate"),
    @lib.GrammarRule::simple("let"),
    @lib.GrammarRule::simple("class|style"),
    @lib.GrammarRule::simple("(?<=(on):).*$"),
    @lib.GrammarRule::simple("(?<=(bind):).*$"),
    @lib.GrammarRule::simple("(?<=(use|transition|in|out|animate):).*$"),
    @lib.GrammarRule::simple("(?<=(let|class|style):).*$"),
    @lib.GrammarRule::simple("(?<=(bind):)this$"),
    @lib.GrammarRule::simple("(?<=(class):).*$"),
    @lib.GrammarRule::simple("(?<=(style):).*$"),
    @lib.GrammarRule::simple("(generics)(=)([\"'])"),
    @lib.GrammarRule::simple("(\\3)"),
    @lib.GrammarRule::simple("(?<![:=])\\s*(\\{)"),
    @lib.GrammarRule::simple("((?:--)?[$_[:alpha:]][-$_[:alnum:]]*)"),
    @lib.GrammarRule::simple("--.*"),
    @lib.GrammarRule::simple(".*"),
    @lib.GrammarRule::simple(
      "([\"'])([.0-9_]+[%\\w]{0,4})(\\1)|([.0-9_]+[%\\w]{0,4})(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple("([^\"'/<=>`\\s]|/(?!>))+"),
    @lib.GrammarRule::simple("([\"'])"),
    @lib.GrammarRule::simple("\\1"),
    @lib.GrammarRule::simple("<!--"),
    @lib.GrammarRule::simple("-->"),
    @lib.GrammarRule::simple("(@)(component)"),
    @lib.GrammarRule::simple("(?=-->)"),
    @lib.GrammarRule::simple(".*?(?=-->)"),
    @lib.GrammarRule::simple("\\G-?>|<!--(?!>)|<!-(?=-->)|--!>"),
    @lib.GrammarRule::simple("(?=\\{)"),
    @lib.GrammarRule::simple("(?<=})"),
    @lib.GrammarRule::simple("(?=\\[)"),
    @lib.GrammarRule::simple("(?<=])"),
    @lib.GrammarRule::simple("\\{"),
    @lib.GrammarRule::simple("}"),
    @lib.GrammarRule::simple("\\G\\s*(?=\\{)"),
    @lib.GrammarRule::simple("(?<=[>}])"),
    @lib.GrammarRule::simple("(?=[<{])"),
    @lib.GrammarRule::simple("(\\{)\\s*(#([a-z]*))"),
    @lib.GrammarRule::simple("(\\{)\\s*(/([a-z]*))"),
    @lib.GrammarRule::simple("([#/:@])(else\\s+if|[a-z]*)"),
    @lib.GrammarRule::simple("if|else\\s+if|else"),
    @lib.GrammarRule::simple("each|key"),
    @lib.GrammarRule::simple("await|then|catch"),
    @lib.GrammarRule::simple("snippet"),
    @lib.GrammarRule::simple("html"),
    @lib.GrammarRule::simple("render"),
    @lib.GrammarRule::simple("debug"),
    @lib.GrammarRule::simple("const"),
    @lib.GrammarRule::simple("(?<=(if|key|then|catch|html|render).*?)\\G"),
    @lib.GrammarRule::simple("(?=})"),
    @lib.GrammarRule::simple("(?<=snippet.*?)\\G"),
    @lib.GrammarRule::simple("\\G\\s*([$_[:alpha:]][$_[:alnum:]]*)\\s*(?=<)"),
    @lib.GrammarRule::simple("(?<=<)"),
    @lib.GrammarRule::simple("(?=>)"),
    @lib.GrammarRule::simple("(?<=>\\s*\\()"),
    @lib.GrammarRule::simple("\\G"),
    @lib.GrammarRule::simple("(?<=const.*?)\\G"),
    @lib.GrammarRule::simple("\\G\\s*([$_[:alpha:]][$_[:alnum:]]+)\\s*"),
    @lib.GrammarRule::simple("(?=[:=])"),
    @lib.GrammarRule::simple("(?=:)"),
    @lib.GrammarRule::simple("(?==)"),
    @lib.GrammarRule::simple("(?<=each.*?)\\G"),
    @lib.GrammarRule::simple("\\G\\s*?(?=\\S)"),
    @lib.GrammarRule::simple("(?=(?:^\\s*|\\s+)(as)|\\s*([,}]))"),
    @lib.GrammarRule::simple("(as)|(?=[,}])"),
    @lib.GrammarRule::simple("\\("),
    @lib.GrammarRule::simple("\\)|(?=})"),
    @lib.GrammarRule::simple("(\\s*([$_[:alpha:]][$_[:alnum:]]*)\\s*)"),
    @lib.GrammarRule::simple(","),
    @lib.GrammarRule::simple("(?<=await.*?)\\G"),
    @lib.GrammarRule::simple("\\s+(then)|(?=})"),
    @lib.GrammarRule::simple("(?<=then\\b)"),
    @lib.GrammarRule::simple("(?<=debug.*?)\\G"),
    @lib.GrammarRule::simple("[$_[:alpha:]][$_[:alnum:]]*"),
    @lib.GrammarRule::simple("(\\{)\\s*([:@](else\\s+if|[a-z]*))"),
    @lib.GrammarRule::simple("(</)(.*?)\\s*(>)|(/>)"),
    @lib.GrammarRule::simple("(</)([^/>\\s]*)"),
    @lib.GrammarRule::simple("(>)"),
    @lib.GrammarRule::simple("(<)([^/>\\s]*)"),
    @lib.GrammarRule::simple("(/?>)"),
    @lib.GrammarRule::simple("<(script|style|template)"),
    @lib.GrammarRule::simple("</\\1\\s*>|/>"),
    @lib.GrammarRule::simple(
      "\\G(?=\\s*[^>]*?(type|lang)\\s*=\\s*([\"']?)(?:text/)?(\\w+)\\2)",
    ),
    @lib.GrammarRule::simple("(?=</|/>)"),
    @lib.GrammarRule::simple("(?=/>)|>"),
    @lib.GrammarRule::simple("(svelte)(:)([a-z][-:\\w]*)"),
    @lib.GrammarRule::simple("slot"),
    @lib.GrammarRule::simple("(\\w+(?:\\.\\w+)+)|([A-Z]\\w*)"),
    @lib.GrammarRule::simple("\\."),
    @lib.GrammarRule::simple("[a-z][0-:\\w]*-[-0-:\\w]*"),
    @lib.GrammarRule::simple("[a-z][-0-:\\w]*"),
    @lib.GrammarRule::simple("(?=/?>)"),
    @lib.GrammarRule::simple(
      "(<)(area|base|br|col|embed|hr|img|input|link|meta|param|source|track|wbr)(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple("/?>"),
    @lib.GrammarRule::simple(
      "(?<![$_[:alnum:]])(?:(?<=\\.\\.\\.)|(?<!\\.))(extends|in|out|const)(?![$_[:alnum:]])(?:(?=\\.\\.\\.)|(?!\\.))",
    ),
    @lib.GrammarRule::simple("(=)(?!>)"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "(?<=>)(?!</)", "(?=</)", "(?<![\"$'./_[:alnum:]])\\$(?=[_[:alpha:]][$_[:alnum:]]*)",
    "(?<![\"$'./_[:alnum:]])(\\$\\$)(?=props|restProps|slots)", "(?<=>)\\s", "(?=</template)",
    "(?<![:=])\\s*(\\{@attach\\s)", "(})", "(?<!<)(on|use|bind|transition|in|out|animate|let|class|style)(:)(?:((?:--)?[$_[:alpha:]][-$_[:alnum:]]*(?=\\s*=))|((?:--)?[$_[:alpha:]][-$_[:alnum:]]*))((\\|\\w+)*)",
    "(?=\\s*+[^=\\s])", "\\w+", "\\|", "=", "(?<=[^=\\s])(?!\\s*=)|(?=/?>)", "on|use|bind",
    "transition|in|out|animate", "let", "class|style", "(?<=(on):).*$", "(?<=(bind):).*$",
    "(?<=(use|transition|in|out|animate):).*$", "(?<=(let|class|style):).*$", "(?<=(bind):)this$",
    "(?<=(class):).*$", "(?<=(style):).*$", "(generics)(=)([\"'])", "(\\3)", "(?<![:=])\\s*(\\{)",
    "((?:--)?[$_[:alpha:]][-$_[:alnum:]]*)", "--.*", ".*", "([\"'])([.0-9_]+[%\\w]{0,4})(\\1)|([.0-9_]+[%\\w]{0,4})(?=\\s|/?>)",
    "([^\"'/<=>`\\s]|/(?!>))+", "([\"'])", "\\1", "<!--", "-->", "(@)(component)",
    "(?=-->)", ".*?(?=-->)", "\\G-?>|<!--(?!>)|<!-(?=-->)|--!>", "(?=\\{)", "(?<=})",
    "(?=\\[)", "(?<=])", "\\{", "}", "\\G\\s*(?=\\{)", "(?<=[>}])", "(?=[<{])", "(\\{)\\s*(#([a-z]*))",
    "(\\{)\\s*(/([a-z]*))", "([#/:@])(else\\s+if|[a-z]*)", "if|else\\s+if|else",
    "each|key", "await|then|catch", "snippet", "html", "render", "debug", "const",
    "(?<=(if|key|then|catch|html|render).*?)\\G", "(?=})", "(?<=snippet.*?)\\G",
    "\\G\\s*([$_[:alpha:]][$_[:alnum:]]*)\\s*(?=<)", "(?<=<)", "(?=>)", "(?<=>\\s*\\()",
    "\\G", "(?<=const.*?)\\G", "\\G\\s*([$_[:alpha:]][$_[:alnum:]]+)\\s*", "(?=[:=])",
    "(?=:)", "(?==)", "(?<=each.*?)\\G", "\\G\\s*?(?=\\S)", "(?=(?:^\\s*|\\s+)(as)|\\s*([,}]))",
    "(as)|(?=[,}])", "\\(", "\\)|(?=})", "(\\s*([$_[:alpha:]][$_[:alnum:]]*)\\s*)",
    ",", "(?<=await.*?)\\G", "\\s+(then)|(?=})", "(?<=then\\b)", "(?<=debug.*?)\\G",
    "[$_[:alpha:]][$_[:alnum:]]*", "(\\{)\\s*([:@](else\\s+if|[a-z]*))", "(</)(.*?)\\s*(>)|(/>)",
    "(</)([^/>\\s]*)", "(>)", "(<)([^/>\\s]*)", "(/?>)", "<(script|style|template)",
    "</\\1\\s*>|/>", "\\G(?=\\s*[^>]*?(type|lang)\\s*=\\s*([\"']?)(?:text/)?(\\w+)\\2)",
    "(?=</|/>)", "(?=/>)|>", "(svelte)(:)([a-z][-:\\w]*)", "slot", "(\\w+(?:\\.\\w+)+)|([A-Z]\\w*)",
    "\\.", "[a-z][0-:\\w]*-[-0-:\\w]*", "[a-z][-0-:\\w]*", "(?=/?>)", "(<)(area|base|br|col|embed|hr|img|input|link|meta|param|source|track|wbr)(?=\\s|/?>)",
    "/?>", "(?<![$_[:alnum:]])(?:(?<=\\.\\.\\.)|(?<!\\.))(extends|in|out|const)(?![$_[:alnum:]])(?:(?=\\.\\.\\.)|(?!\\.))",
    "(=)(?!>)",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  109
}
