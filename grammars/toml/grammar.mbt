///| Auto-generated grammar module for toml
///  Generated from toml.tmLanguage.json

///|
/// Get the toml grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.toml",
    name="toml",
    file_types=["toml"],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("(^[\\t ]+)?(?=#)"),
    @lib.GrammarRule::simple("(?!\\G)"),
    @lib.GrammarRule::simple("#"),
    @lib.GrammarRule::simple("\\n"),
    @lib.GrammarRule::simple("^\\s*(\\[)([^]\\[]*)(])"),
    @lib.GrammarRule::simple("[^.\\s]+"),
    @lib.GrammarRule::simple("^\\s*(\\[\\[)([^]\\[]*)(]])"),
    @lib.GrammarRule::simple("\\S+(\\s*(?=\\S))?"),
    @lib.GrammarRule::simple("([-0-9A-Z_a-z]+)\\s*(=)\\s*"),
    @lib.GrammarRule::simple("(?<=\\S)(?<!=)|$"),
    @lib.GrammarRule::simple("((\")(.*?)(\"))\\s*(=)\\s*"),
    @lib.GrammarRule::simple("\\\\([\"\\\\bfnrt]|u\\h{4}|U\\h{8})"),
    @lib.GrammarRule::simple("\\\\[^\"\\\\bfnrt]"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("((')([^']*)('))\\s*(=)\\s*"),
    @lib.GrammarRule::simple(
      "(((?:[-0-9A-Z_a-z]+|\"(?:[^\"\\\\]|\\\\.)*\"|'[^']*')(?:\\s*\\.\\s*|(?=\\s*=))){2,})\\s*(=)\\s*",
    ),
    @lib.GrammarRule::simple("\\."),
    @lib.GrammarRule::simple("(\")((?:[^\"\\\\]|\\\\.)*)(\")"),
    @lib.GrammarRule::simple("(')[^']*(')"),
    @lib.GrammarRule::simple("\\G\"\"\""),
    @lib.GrammarRule::simple("\"{3,5}"),
    @lib.GrammarRule::simple("\\\\[^\\n\"\\\\bfnrt]"),
    @lib.GrammarRule::simple("\\G\""),
    @lib.GrammarRule::simple("\\G'''"),
    @lib.GrammarRule::simple("'{3,5}"),
    @lib.GrammarRule::simple("\\G'"),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple(
      "\\G[0-9]{4}-(0[1-9]|1[012])-(?!00|3[2-9])[0-3][0-9]([ Tt](?!2[5-9])[012][0-9]:[0-5][0-9]:(?!6[1-9])[0-6][0-9](\\.[0-9]+)?(Z|[-+](?!2[5-9])[012][0-9]:[0-5][0-9])?)?",
    ),
    @lib.GrammarRule::simple(
      "\\G(?!2[5-9])[012][0-9]:[0-5][0-9]:(?!6[1-9])[0-6][0-9](\\.[0-9]+)?",
    ),
    @lib.GrammarRule::simple("\\G(true|false)"),
    @lib.GrammarRule::simple("\\G0x\\h(_??\\h)*"),
    @lib.GrammarRule::simple("\\G0o[0-7]([0-7]|_[0-7])*"),
    @lib.GrammarRule::simple("\\G0b[01]([01]|_[01])*"),
    @lib.GrammarRule::simple("\\G[-+]?(inf|nan)"),
    @lib.GrammarRule::simple(
      "\\G([-+]?(0|([1-9](([0-9]|_[0-9])+)?)))(?=[.Ee])(\\.([0-9](([0-9]|_[0-9])+)?))?([Ee]([-+]?[0-9](([0-9]|_[0-9])+)?))?",
    ),
    @lib.GrammarRule::simple("\\G([-+]?(0|([1-9](([0-9]|_[0-9])+)?)))"),
    @lib.GrammarRule::simple("\\G\\["),
    @lib.GrammarRule::simple("]"),
    @lib.GrammarRule::simple(
      "(?=[\"']|[-+]?[0-9]|[-+]?(inf|nan)|true|false|[\\[{])",
    ),
    @lib.GrammarRule::simple(",|(?=])"),
    @lib.GrammarRule::simple("\\G\\{"),
    @lib.GrammarRule::simple("}"),
    @lib.GrammarRule::simple("(?=\\S)"),
    @lib.GrammarRule::simple(",|(?=})"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "(^[\\t ]+)?(?=#)", "(?!\\G)", "#", "\\n", "^\\s*(\\[)([^]\\[]*)(])", "[^.\\s]+",
    "^\\s*(\\[\\[)([^]\\[]*)(]])", "\\S+(\\s*(?=\\S))?", "([-0-9A-Z_a-z]+)\\s*(=)\\s*",
    "(?<=\\S)(?<!=)|$", "((\")(.*?)(\"))\\s*(=)\\s*", "\\\\([\"\\\\bfnrt]|u\\h{4}|U\\h{8})",
    "\\\\[^\"\\\\bfnrt]", "\"", "((')([^']*)('))\\s*(=)\\s*", "(((?:[-0-9A-Z_a-z]+|\"(?:[^\"\\\\]|\\\\.)*\"|'[^']*')(?:\\s*\\.\\s*|(?=\\s*=))){2,})\\s*(=)\\s*",
    "\\.", "(\")((?:[^\"\\\\]|\\\\.)*)(\")", "(')[^']*(')", "\\G\"\"\"", "\"{3,5}",
    "\\\\[^\\n\"\\\\bfnrt]", "\\G\"", "\\G'''", "'{3,5}", "\\G'", "'", "\\G[0-9]{4}-(0[1-9]|1[012])-(?!00|3[2-9])[0-3][0-9]([ Tt](?!2[5-9])[012][0-9]:[0-5][0-9]:(?!6[1-9])[0-6][0-9](\\.[0-9]+)?(Z|[-+](?!2[5-9])[012][0-9]:[0-5][0-9])?)?",
    "\\G(?!2[5-9])[012][0-9]:[0-5][0-9]:(?!6[1-9])[0-6][0-9](\\.[0-9]+)?", "\\G(true|false)",
    "\\G0x\\h(_??\\h)*", "\\G0o[0-7]([0-7]|_[0-7])*", "\\G0b[01]([01]|_[01])*", "\\G[-+]?(inf|nan)",
    "\\G([-+]?(0|([1-9](([0-9]|_[0-9])+)?)))(?=[.Ee])(\\.([0-9](([0-9]|_[0-9])+)?))?([Ee]([-+]?[0-9](([0-9]|_[0-9])+)?))?",
    "\\G([-+]?(0|([1-9](([0-9]|_[0-9])+)?)))", "\\G\\[", "]", "(?=[\"']|[-+]?[0-9]|[-+]?(inf|nan)|true|false|[\\[{])",
    ",|(?=])", "\\G\\{", "}", "(?=\\S)", ",|(?=})",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  44
}
