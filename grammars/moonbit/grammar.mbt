///| Auto-generated grammar module for moonbit
///  Generated from moonbit.tmLanguage.json

///|
/// Get the moonbit grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.moonbit",
    name="moonbit",
    file_types=["mbt"],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple(
      "\\b(Eq|Compare|Hash|Show|Default|ToJson|FromJson)\\b",
    ),
    @lib.GrammarRule::simple("\\b(async)\\b"),
    @lib.GrammarRule::simple(
      "\\b(guard|if|while|break|continue|return|try|catch|except|raise|noraise|match|lexmatch|using|else|as|in|is|loop|for|async|defer)\\b",
    ),
    @lib.GrammarRule::simple(
      "\\b(type!|lexmatch\\?|(type|typealias|let|const|enum|struct|import|trait|traitalias|derive|test|impl|with|fnalias|recur|suberror|letrec|and)\\b)",
    ),
    @lib.GrammarRule::simple("\\b(mut|pub|priv|readonly|extern)\\b"),
    @lib.GrammarRule::simple("->"),
    @lib.GrammarRule::simple("=>"),
    @lib.GrammarRule::simple("="),
    @lib.GrammarRule::simple("\\|>"),
    @lib.GrammarRule::simple("(===|==|!=|>=|<=|(?<!-)(?<!\\|)>(?!>)|<(?!<))"),
    @lib.GrammarRule::simple("(\\bnot\\b|&&|\\|\\|)"),
    @lib.GrammarRule::simple("(\\|(?!\\|)(?!>)|&(?!&)|\\^|<<|>>)"),
    @lib.GrammarRule::simple("(\\+|-(?!>)|\\*|%|/)"),
    @lib.GrammarRule::simple("//[^/].*"),
    @lib.GrammarRule::simple("///"),
    @lib.GrammarRule::simple("\\s*```"),
    @lib.GrammarRule::simple(".*"),
    @lib.GrammarRule::simple("\\\\{"),
    @lib.GrammarRule::simple("}"),
    @lib.GrammarRule::simple("\\\\[0\\\\tnrb\"']"),
    @lib.GrammarRule::simple("\\\\x[0-9a-fA-F]{2}"),
    @lib.GrammarRule::simple("\\\\o[0-3][0-7]{2}"),
    @lib.GrammarRule::simple("\\\\u[0-9a-fA-F]{4}"),
    @lib.GrammarRule::simple("\\\\u{[0-9a-fA-F]*}"),
    @lib.GrammarRule::simple("(#\\|).*"),
    @lib.GrammarRule::simple("(\\$\\|)(.*)"),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("(#[a-z][A-Za-z0-9_. ]*)(.*)"),
    @lib.GrammarRule::simple("[a-zA-Z0-9_. ]+"),
    @lib.GrammarRule::simple("\\b\\d(\\d|_)*(?!\\.)((U)?(L)?|N?)\\b"),
    @lib.GrammarRule::simple("(?<=\\.)\\d((?=\\.)|\\b)"),
    @lib.GrammarRule::simple("\\b\\d+(?=\\.\\.)"),
    @lib.GrammarRule::simple("\\b\\d[\\d_]*\\.[\\d_]*([Ee][+-]?\\d[\\d_]*\\b)?"),
    @lib.GrammarRule::simple("\\b0[Oo][0-7][0-7]*((U)?(L)?|N?)\\b"),
    @lib.GrammarRule::simple(
      "\\b0[Xx][\\dAaBbCcDdEeFf][\\dAaBbCcDdEeFf_]*((U|L|UL|N)\\b|\\.[\\da-fA-F_]*([Pp][+-]?[\\da-fA-F_]+\\b)?)?",
    ),
    @lib.GrammarRule::simple("\\b(true|false)\\b"),
    @lib.GrammarRule::simple("@[A-Za-z][A-Za-z0-9_/]*"),
    @lib.GrammarRule::simple("\\b(?<!\\.|::)[a-z_][a-zA-Z0-9_]*\\b"),
    @lib.GrammarRule::simple("\\b(?<!@)[A-Z][A-Za-z0-9_]*((\\?)+|\\b)"),
    @lib.GrammarRule::simple(
      "\\b(fn)\\b\\s*(?:([A-Z][A-Za-z0-9_]*)::)?([a-z0-9_][A-Za-z0-9_]*)?\\b",
    ),
    @lib.GrammarRule::simple(
      "(?!\\bfn\\s+)(?:\\.|::)?([a-z0-9_][A-Za-z0-9_]*(\\!|\\?|\\!\\!)?)\\s*(\\()",
    ),
    @lib.GrammarRule::simple("\\)"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "\\b(Eq|Compare|Hash|Show|Default|ToJson|FromJson)\\b", "\\b(async)\\b", "\\b(guard|if|while|break|continue|return|try|catch|except|raise|noraise|match|lexmatch|using|else|as|in|is|loop|for|async|defer)\\b",
    "\\b(type!|lexmatch\\?|(type|typealias|let|const|enum|struct|import|trait|traitalias|derive|test|impl|with|fnalias|recur|suberror|letrec|and)\\b)",
    "\\b(mut|pub|priv|readonly|extern)\\b", "->", "=>", "=", "\\|>", "(===|==|!=|>=|<=|(?<!-)(?<!\\|)>(?!>)|<(?!<))",
    "(\\bnot\\b|&&|\\|\\|)", "(\\|(?!\\|)(?!>)|&(?!&)|\\^|<<|>>)", "(\\+|-(?!>)|\\*|%|/)",
    "//[^/].*", "///", "\\s*```", ".*", "\\\\{", "}", "\\\\[0\\\\tnrb\"']", "\\\\x[0-9a-fA-F]{2}",
    "\\\\o[0-3][0-7]{2}", "\\\\u[0-9a-fA-F]{4}", "\\\\u{[0-9a-fA-F]*}", "(#\\|).*",
    "(\\$\\|)(.*)", "'", "\"", "(#[a-z][A-Za-z0-9_. ]*)(.*)", "[a-zA-Z0-9_. ]+",
    "\\b\\d(\\d|_)*(?!\\.)((U)?(L)?|N?)\\b", "(?<=\\.)\\d((?=\\.)|\\b)", "\\b\\d+(?=\\.\\.)",
    "\\b\\d[\\d_]*\\.[\\d_]*([Ee][+-]?\\d[\\d_]*\\b)?", "\\b0[Oo][0-7][0-7]*((U)?(L)?|N?)\\b",
    "\\b0[Xx][\\dAaBbCcDdEeFf][\\dAaBbCcDdEeFf_]*((U|L|UL|N)\\b|\\.[\\da-fA-F_]*([Pp][+-]?[\\da-fA-F_]+\\b)?)?",
    "\\b(true|false)\\b", "@[A-Za-z][A-Za-z0-9_/]*", "\\b(?<!\\.|::)[a-z_][a-zA-Z0-9_]*\\b",
    "\\b(?<!@)[A-Z][A-Za-z0-9_]*((\\?)+|\\b)", "\\b(fn)\\b\\s*(?:([A-Z][A-Za-z0-9_]*)::)?([a-z0-9_][A-Za-z0-9_]*)?\\b",
    "(?!\\bfn\\s+)(?:\\.|::)?([a-z0-9_][A-Za-z0-9_]*(\\!|\\?|\\!\\!)?)\\s*(\\()",
    "\\)",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  43
}
