///| Auto-generated grammar module for vue
///  Generated from vue.tmLanguage.json

///|
/// Get the vue grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.vue",
    name="vue",
    file_types=[],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("(<)"),
    @lib.GrammarRule::simple("(>)"),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)md\\b\\2)",
    ),
    @lib.GrammarRule::simple("(</)(\\1)\\s*(?=>)"),
    @lib.GrammarRule::simple("(?<=>)"),
    @lib.GrammarRule::simple("(?=</)"),
    @lib.GrammarRule::simple(
      "(?!template(?![-0-:A-Za-z]))([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)html\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)pug\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)stylus\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)postcss\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)sass\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)css\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)scss\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)less\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)js\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)ts\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)jsx\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)tsx\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)coffee\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)json\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)jsonc\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)json5\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)yaml\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)toml\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)(g(?:ql|raphql))\\b\\2)",
    ),
    @lib.GrammarRule::simple(
      "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)vue\\b\\2)",
    ),
    @lib.GrammarRule::simple("(template)(?=\\s|/?>)"),
    @lib.GrammarRule::simple("(?=</template[>\\s])"),
    @lib.GrammarRule::simple("(script)(?=\\s|/?>)"),
    @lib.GrammarRule::simple("(?=</script[>\\s])"),
    @lib.GrammarRule::simple("(style)(?=\\s|/?>)"),
    @lib.GrammarRule::simple("(?=</style[>\\s])"),
    @lib.GrammarRule::simple("([-0-:A-Za-z]+)"),
    @lib.GrammarRule::simple("(<)([-0-:A-Za-z]+)(?=([^>]+/>))"),
    @lib.GrammarRule::simple("(/>)"),
    @lib.GrammarRule::simple("\\G"),
    @lib.GrammarRule::simple("(?=/>)|(>)"),
    @lib.GrammarRule::simple("(<)(template)\\b(>)"),
    @lib.GrammarRule::simple("(/?>)"),
    @lib.GrammarRule::simple("(?=/>)|((</)(template)(?=[>\\s]))"),
    @lib.GrammarRule::simple("(<)(template)(?=\\s|/?>)"),
    @lib.GrammarRule::simple("<!--"),
    @lib.GrammarRule::simple("-->"),
    @lib.GrammarRule::simple("(<!--)\\s*(@)([$\\w]+)(?=\\s)"),
    @lib.GrammarRule::simple("(-->)"),
    @lib.GrammarRule::simple("(?:(v-for)|(v-(?:if|else-if|else)))(?=[)/=>\\s])"),
    @lib.GrammarRule::simple("(?=\\s*[^=\\s])"),
    @lib.GrammarRule::simple("(=)\\s*([\"'`])"),
    @lib.GrammarRule::simple("(\\2)"),
    @lib.GrammarRule::simple("(?<=([\"'`]))"),
    @lib.GrammarRule::simple("(?=\\1)"),
    @lib.GrammarRule::simple("(=)\\s*(?=[^\"'`])"),
    @lib.GrammarRule::simple("(?=([>\\s]|/>))"),
    @lib.GrammarRule::simple("(?=[^\"'`])"),
    @lib.GrammarRule::simple("\\b(generic)\\s*(=)"),
    @lib.GrammarRule::simple("(?<=[\"'])"),
    @lib.GrammarRule::simple("([\"'])"),
    @lib.GrammarRule::simple("(\\1)"),
    @lib.GrammarRule::simple(
      "(?<![$_[:alnum:]])(?:(?<=\\.\\.\\.)|(?<!\\.))(extends|in|out)(?![$_[:alnum:]])(?:(?=\\.\\.\\.)|(?!\\.))",
    ),
    @lib.GrammarRule::simple("(=)(?!>)"),
    @lib.GrammarRule::simple(
      "(?:(v-[-\\w]+)(:)?|([.:])|(@)|(#))(?:(\\[)([^]]*)(])|([-\\w]+))?",
    ),
    @lib.GrammarRule::simple("(\\.)([-\\w]*)"),
    @lib.GrammarRule::simple("\\b(style)\\s*(=)"),
    @lib.GrammarRule::simple(
      "(?<![-\\w])--[-A-Z_a-z[^\\x00-\\x7F]](?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*",
    ),
    @lib.GrammarRule::simple("(?<![-A-Za-z])(?=[-A-Za-z])"),
    @lib.GrammarRule::simple("$|(?![-A-Za-z])"),
    @lib.GrammarRule::simple("(:)\\s*"),
    @lib.GrammarRule::simple("\\s*(;)|\\s*(?=[\"'])"),
    @lib.GrammarRule::simple(";"),
    @lib.GrammarRule::simple("(\\{\\{)"),
    @lib.GrammarRule::simple("(}})"),
    @lib.GrammarRule::simple("(?=}})"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "(<)", "(>)", "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)md\\b\\2)",
    "(</)(\\1)\\s*(?=>)", "(?<=>)", "(?=</)", "(?!template(?![-0-:A-Za-z]))([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)html\\b\\2)",
    "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)pug\\b\\2)", "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)stylus\\b\\2)",
    "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)postcss\\b\\2)", "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)sass\\b\\2)",
    "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)css\\b\\2)", "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)scss\\b\\2)",
    "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)less\\b\\2)", "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)js\\b\\2)",
    "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)ts\\b\\2)", "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)jsx\\b\\2)",
    "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)tsx\\b\\2)", "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)coffee\\b\\2)",
    "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)json\\b\\2)", "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)jsonc\\b\\2)",
    "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)json5\\b\\2)", "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)yaml\\b\\2)",
    "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)toml\\b\\2)", "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)(g(?:ql|raphql))\\b\\2)",
    "([-0-:A-Za-z]+)\\b(?=[^>]*\\blang\\s*=\\s*([\"']?)vue\\b\\2)", "(template)(?=\\s|/?>)",
    "(?=</template[>\\s])", "(script)(?=\\s|/?>)", "(?=</script[>\\s])", "(style)(?=\\s|/?>)",
    "(?=</style[>\\s])", "([-0-:A-Za-z]+)", "(<)([-0-:A-Za-z]+)(?=([^>]+/>))", "(/>)",
    "\\G", "(?=/>)|(>)", "(<)(template)\\b(>)", "(/?>)", "(?=/>)|((</)(template)(?=[>\\s]))",
    "(<)(template)(?=\\s|/?>)", "<!--", "-->", "(<!--)\\s*(@)([$\\w]+)(?=\\s)", "(-->)",
    "(?:(v-for)|(v-(?:if|else-if|else)))(?=[)/=>\\s])", "(?=\\s*[^=\\s])", "(=)\\s*([\"'`])",
    "(\\2)", "(?<=([\"'`]))", "(?=\\1)", "(=)\\s*(?=[^\"'`])", "(?=([>\\s]|/>))",
    "(?=[^\"'`])", "\\b(generic)\\s*(=)", "(?<=[\"'])", "([\"'])", "(\\1)", "(?<![$_[:alnum:]])(?:(?<=\\.\\.\\.)|(?<!\\.))(extends|in|out)(?![$_[:alnum:]])(?:(?=\\.\\.\\.)|(?!\\.))",
    "(=)(?!>)", "(?:(v-[-\\w]+)(:)?|([.:])|(@)|(#))(?:(\\[)([^]]*)(])|([-\\w]+))?",
    "(\\.)([-\\w]*)", "\\b(style)\\s*(=)", "(?<![-\\w])--[-A-Z_a-z[^\\x00-\\x7F]](?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*",
    "(?<![-A-Za-z])(?=[-A-Za-z])", "$|(?![-A-Za-z])", "(:)\\s*", "\\s*(;)|\\s*(?=[\"'])",
    ";", "(\\{\\{)", "(}})", "(?=}})",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  72
}
