///| Auto-generated grammar module for graphql
///  Generated from graphql.tmLanguage.json

///|
/// Get the graphql grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.graphql",
    name="graphql",
    file_types=["graphql", "graphqls", "gql", "graphcool"],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("\\s*(&)"),
    @lib.GrammarRule::simple("\\s*(\\()"),
    @lib.GrammarRule::simple("\\s*(\\))"),
    @lib.GrammarRule::simple("\\s*([A-Z_a-z][0-9A-Z_a-z]*)\\s*(:)"),
    @lib.GrammarRule::simple(
      "(?=\\s*(?:([A-Z_a-z][0-9A-Z_a-z]*)\\s*(:)|\\)))|\\s*(,)",
    ),
    @lib.GrammarRule::simple("\\s*\\b(true|false)\\b"),
    @lib.GrammarRule::simple("\\s*(:)"),
    @lib.GrammarRule::simple("\\s*(,)"),
    @lib.GrammarRule::simple("(\\s*)(#).*"),
    @lib.GrammarRule::simple("(\"\"\")"),
    @lib.GrammarRule::simple("(\")"),
    @lib.GrammarRule::simple("\"\"\""),
    @lib.GrammarRule::simple("#(?=([^\"]*\"[^\"]*\")*[^\"]*$).*$"),
    @lib.GrammarRule::simple("\\s*((@)\\s*([A-Z_a-z][0-9A-Z_a-z]*))"),
    @lib.GrammarRule::simple("(?=.)"),
    @lib.GrammarRule::simple(
      "\\s*\\b(directive)\\b\\s*(@[A-Z_a-z][0-9A-Z_a-z]*)",
    ),
    @lib.GrammarRule::simple("\\s*\\b(on)\\b\\s*([A-Z_a-z]*)"),
    @lib.GrammarRule::simple("\\s*(\\|)\\s*([A-Z_a-z]*)"),
    @lib.GrammarRule::simple("\\s*+\\b(enum)\\b\\s*([A-Z_a-z][0-9A-Z_a-z]*)"),
    @lib.GrammarRule::simple("(?<=})"),
    @lib.GrammarRule::simple("\\s*(\\{)"),
    @lib.GrammarRule::simple("\\s*(})"),
    @lib.GrammarRule::simple(
      "\\s*(?!=\\b(true|false|null)\\b)([A-Z_a-z][0-9A-Z_a-z]*)",
    ),
    @lib.GrammarRule::simple("\\s*([A-Z_a-z][0-9A-Z_a-z]*)"),
    @lib.GrammarRule::simple(
      "\\s*(-?(0|[1-9][0-9]*)(\\.[0-9]+)?(([Ee])([-+])?[0-9]+)?)",
    ),
    @lib.GrammarRule::simple(
      "\\s*\\b(fragment)\\b\\s*([A-Z_a-z][0-9A-Z_a-z]*)?\\s*\\b(on)\\b\\s*([A-Z_a-z][0-9A-Z_a-z]*)",
    ),
    @lib.GrammarRule::simple(
      "\\s*(\\.\\.\\.)\\s*(?!\\bon\\b)([A-Z_a-z][0-9A-Z_a-z]*)",
    ),
    @lib.GrammarRule::simple("\\s*"),
    @lib.GrammarRule::simple(
      "\\s*(\\.\\.\\.)\\s*(?:\\b(on)\\b\\s*([A-Z_a-z][0-9A-Z_a-z]*))?",
    ),
    @lib.GrammarRule::simple("\\s*([A-Z_a-z][0-9A-Z_a-z]*)(?:\\s*(!))?"),
    @lib.GrammarRule::simple("\\s*(\\[)"),
    @lib.GrammarRule::simple("\\s*(])(?:\\s*(!))?"),
    @lib.GrammarRule::simple("\\s*+(\\[)"),
    @lib.GrammarRule::simple("\\s*(])"),
    @lib.GrammarRule::simple("\\s*\\b(null)\\b"),
    @lib.GrammarRule::simple("\\s*(([A-Z_a-z][0-9A-Z_a-z]*))\\s*(:)"),
    @lib.GrammarRule::simple("\\s*+(\\{)"),
    @lib.GrammarRule::simple("\\s*\\b(query|mutation)\\b"),
    @lib.GrammarRule::simple("\\s*\\b(scalar)\\b\\s*([A-Z_a-z][0-9A-Z_a-z]*)"),
    @lib.GrammarRule::simple(
      "\\s*\\b(Int|Float|String|Boolean|ID)\\b(?:\\s*(!))?",
    ),
    @lib.GrammarRule::simple("\\s*\\b(schema)\\b"),
    @lib.GrammarRule::simple("\\s*([A-Z_a-z][0-9A-Z_a-z]*)(?=\\s*\\(|:)"),
    @lib.GrammarRule::simple(
      "(?=\\s*(([A-Z_a-z][0-9A-Z_a-z]*)\\s*([(:])|(})))|\\s*(,)",
    ),
    @lib.GrammarRule::simple("\\s*\\n"),
    @lib.GrammarRule::simple("\\\\[\"'/\\\\bfnrt]"),
    @lib.GrammarRule::simple("\\\\u(\\h{4})"),
    @lib.GrammarRule::simple("\\s*+((\"))"),
    @lib.GrammarRule::simple("\\s*+(?:((\"))|(\\n))"),
    @lib.GrammarRule::simple(
      "\\s*\\b(?:(extends?)?\\b\\s*\\b(type)|(interface)|(input))\\b\\s*([A-Z_a-z][0-9A-Z_a-z]*)?",
    ),
    @lib.GrammarRule::simple("\\s*\\b(implements)\\b\\s*"),
    @lib.GrammarRule::simple("\\s*(?=\\{)"),
    @lib.GrammarRule::simple("\\s*\\b(union)\\b\\s*([A-Z_a-z][0-9A-Z_a-z]*)"),
    @lib.GrammarRule::simple("\\s*(=)\\s*([A-Z_a-z][0-9A-Z_a-z]*)"),
    @lib.GrammarRule::simple("\\s*(\\|)\\s*([A-Z_a-z][0-9A-Z_a-z]*)"),
    @lib.GrammarRule::simple("\\s*(\\|)"),
    @lib.GrammarRule::simple("\\s(=)"),
    @lib.GrammarRule::simple("(?=[\\n),])"),
    @lib.GrammarRule::simple("\\s*(\\$?[A-Z_a-z][0-9A-Z_a-z]*)(?=\\s*\\(|:)"),
    @lib.GrammarRule::simple(
      "(?=\\s*((\\$?[A-Z_a-z][0-9A-Z_a-z]*)\\s*([(:])|([)}])))|\\s*(,)",
    ),
    @lib.GrammarRule::simple("\\s*(\\$[A-Z_a-z][0-9A-Z_a-z]*)"),
    @lib.GrammarRule::simple("\\s*(\\$\\{)"),
    @lib.GrammarRule::simple("(})"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "\\s*(&)", "\\s*(\\()", "\\s*(\\))", "\\s*([A-Z_a-z][0-9A-Z_a-z]*)\\s*(:)", "(?=\\s*(?:([A-Z_a-z][0-9A-Z_a-z]*)\\s*(:)|\\)))|\\s*(,)",
    "\\s*\\b(true|false)\\b", "\\s*(:)", "\\s*(,)", "(\\s*)(#).*", "(\"\"\")", "(\")",
    "\"\"\"", "#(?=([^\"]*\"[^\"]*\")*[^\"]*$).*$", "\\s*((@)\\s*([A-Z_a-z][0-9A-Z_a-z]*))",
    "(?=.)", "\\s*\\b(directive)\\b\\s*(@[A-Z_a-z][0-9A-Z_a-z]*)", "\\s*\\b(on)\\b\\s*([A-Z_a-z]*)",
    "\\s*(\\|)\\s*([A-Z_a-z]*)", "\\s*+\\b(enum)\\b\\s*([A-Z_a-z][0-9A-Z_a-z]*)",
    "(?<=})", "\\s*(\\{)", "\\s*(})", "\\s*(?!=\\b(true|false|null)\\b)([A-Z_a-z][0-9A-Z_a-z]*)",
    "\\s*([A-Z_a-z][0-9A-Z_a-z]*)", "\\s*(-?(0|[1-9][0-9]*)(\\.[0-9]+)?(([Ee])([-+])?[0-9]+)?)",
    "\\s*\\b(fragment)\\b\\s*([A-Z_a-z][0-9A-Z_a-z]*)?\\s*\\b(on)\\b\\s*([A-Z_a-z][0-9A-Z_a-z]*)",
    "\\s*(\\.\\.\\.)\\s*(?!\\bon\\b)([A-Z_a-z][0-9A-Z_a-z]*)", "\\s*", "\\s*(\\.\\.\\.)\\s*(?:\\b(on)\\b\\s*([A-Z_a-z][0-9A-Z_a-z]*))?",
    "\\s*([A-Z_a-z][0-9A-Z_a-z]*)(?:\\s*(!))?", "\\s*(\\[)", "\\s*(])(?:\\s*(!))?",
    "\\s*+(\\[)", "\\s*(])", "\\s*\\b(null)\\b", "\\s*(([A-Z_a-z][0-9A-Z_a-z]*))\\s*(:)",
    "\\s*+(\\{)", "\\s*\\b(query|mutation)\\b", "\\s*\\b(scalar)\\b\\s*([A-Z_a-z][0-9A-Z_a-z]*)",
    "\\s*\\b(Int|Float|String|Boolean|ID)\\b(?:\\s*(!))?", "\\s*\\b(schema)\\b",
    "\\s*([A-Z_a-z][0-9A-Z_a-z]*)(?=\\s*\\(|:)", "(?=\\s*(([A-Z_a-z][0-9A-Z_a-z]*)\\s*([(:])|(})))|\\s*(,)",
    "\\s*\\n", "\\\\[\"'/\\\\bfnrt]", "\\\\u(\\h{4})", "\\s*+((\"))", "\\s*+(?:((\"))|(\\n))",
    "\\s*\\b(?:(extends?)?\\b\\s*\\b(type)|(interface)|(input))\\b\\s*([A-Z_a-z][0-9A-Z_a-z]*)?",
    "\\s*\\b(implements)\\b\\s*", "\\s*(?=\\{)", "\\s*\\b(union)\\b\\s*([A-Z_a-z][0-9A-Z_a-z]*)",
    "\\s*(=)\\s*([A-Z_a-z][0-9A-Z_a-z]*)", "\\s*(\\|)\\s*([A-Z_a-z][0-9A-Z_a-z]*)",
    "\\s*(\\|)", "\\s(=)", "(?=[\\n),])", "\\s*(\\$?[A-Z_a-z][0-9A-Z_a-z]*)(?=\\s*\\(|:)",
    "(?=\\s*((\\$?[A-Z_a-z][0-9A-Z_a-z]*)\\s*([(:])|([)}])))|\\s*(,)", "\\s*(\\$[A-Z_a-z][0-9A-Z_a-z]*)",
    "\\s*(\\$\\{)", "(})",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  62
}
