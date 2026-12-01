///| Auto-generated grammar module for json
///  Generated from json.tmLanguage.json

///|
/// Get the json grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.json",
    name="json",
    file_types=[],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("\\["),
    @lib.GrammarRule::simple("]"),
    @lib.GrammarRule::simple(","),
    @lib.GrammarRule::simple("[^]\\s]"),
    @lib.GrammarRule::simple("/\\*\\*(?!/)"),
    @lib.GrammarRule::simple("\\*/"),
    @lib.GrammarRule::simple("/\\*"),
    @lib.GrammarRule::simple("(//).*$\\n?"),
    @lib.GrammarRule::simple("\\b(?:true|false|null)\\b"),
    @lib.GrammarRule::simple(
      "-?(?:0|[1-9]\\d*)(?:(?:\\.\\d+)?(?:[Ee][-+]?\\d+)?)?",
    ),
    @lib.GrammarRule::simple("\\{"),
    @lib.GrammarRule::simple("}"),
    @lib.GrammarRule::simple(":"),
    @lib.GrammarRule::simple("(,)|(?=})"),
    @lib.GrammarRule::simple("[^,\\s]"),
    @lib.GrammarRule::simple("[^}\\s]"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("\\\\(?:[\"/\\\\bfnrt]|u\\h{4})"),
    @lib.GrammarRule::simple("\\\\."),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "\\[", "]", ",", "[^]\\s]", "/\\*\\*(?!/)", "\\*/", "/\\*", "(//).*$\\n?", "\\b(?:true|false|null)\\b",
    "-?(?:0|[1-9]\\d*)(?:(?:\\.\\d+)?(?:[Ee][-+]?\\d+)?)?", "\\{", "}", ":", "(,)|(?=})",
    "[^,\\s]", "[^}\\s]", "\"", "\\\\(?:[\"/\\\\bfnrt]|u\\h{4})", "\\\\.",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  19
}
