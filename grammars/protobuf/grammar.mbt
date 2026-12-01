///| Auto-generated grammar module for protobuf
///  Protocol Buffer 3 syntax highlighting

///|
/// Get the protobuf grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.proto",
    name="Protocol Buffer 3",
    file_types=["proto"],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("/\\*"),
    @lib.GrammarRule::simple("\\*/"),
    @lib.GrammarRule::simple("//"),
    @lib.GrammarRule::simple("$\\n?"),
    @lib.GrammarRule::simple("\\s*(syntax)\\s*(=)\\s*(\"proto[23]\")\\s*(;)"),
    @lib.GrammarRule::simple("\\s*(package)\\s+([\\w.]+)\\s*(;)"),
    @lib.GrammarRule::simple(
      "\\s*(import)\\s+(weak|public)?\\s*(\"[^\"]+\")\\s*(;)",
    ),
    @lib.GrammarRule::simple(
      "(option)\\s+(\\w+|\\(\\w+(\\.\\w+)*\\))(\\.\\w+)*\\s*(=)",
    ),
    @lib.GrammarRule::simple("(;)"),
    @lib.GrammarRule::simple("\\{"),
    @lib.GrammarRule::simple("\\}"),
    @lib.GrammarRule::simple("(\\w+)\\s*(:)"),
    @lib.GrammarRule::simple("(;)|,|(?=[}/_a-zA-Z])"),
    @lib.GrammarRule::simple("\\["),
    @lib.GrammarRule::simple("\\]"),
    @lib.GrammarRule::simple("(\\w+|\\(\\w+(\\.\\w+)*\\))(\\.\\w+)*"),
    @lib.GrammarRule::simple(
      "(message|extend)(\\s+)([A-Za-z_][A-Za-z0-9_.]*)(\\s*)(\\{)?",
    ),
    @lib.GrammarRule::simple("(reserved)\\s+"),
    @lib.GrammarRule::simple("(\\d+)(\\s+(to)\\s+(\\d+))?"),
    @lib.GrammarRule::simple(
      "\\s*(optional|repeated|required)?\\s*(\\.?[\\w.]+)\\s+(\\w+)\\s*(=)\\s*(0[xX][0-9a-fA-F]+|[0-9]+)",
    ),
    @lib.GrammarRule::simple(
      "\\s*(map)\\s*(<)\\s*(\\.?[\\w.]+)\\s*,\\s*(\\.?[\\w.]+)\\s*(>)\\s+(\\w+)\\s*(=)\\s*(\\d+)",
    ),
    @lib.GrammarRule::simple("(oneof)\\s+([A-Za-z][A-Za-z0-9_]*)\\s*\\{?"),
    @lib.GrammarRule::simple("(enum)(\\s+)([A-Za-z][A-Za-z0-9_]*)(\\s*)(\\{)?"),
    @lib.GrammarRule::simple(
      "([A-Za-z][A-Za-z0-9_]*)\\s*(=)\\s*(-?0[xX][0-9a-fA-F]+|-?[0-9]+)",
    ),
    @lib.GrammarRule::simple("(service)\\s+([A-Za-z][A-Za-z0-9_.]*)\\s*\\{?"),
    @lib.GrammarRule::simple("(rpc)\\s+([A-Za-z][A-Za-z0-9_]*)"),
    @lib.GrammarRule::simple("\\}|(;)"),
    @lib.GrammarRule::simple("\\b(stream|returns)\\b"),
    @lib.GrammarRule::simple("\\.?[A-Za-z][A-Za-z0-9_.]*"),
    @lib.GrammarRule::simple("\\b(true|false|max|[A-Z_]+)\\b"),
    @lib.GrammarRule::simple(
      "\\b(double|float|int32|int64|uint32|uint64|sint32|sint64|fixed32|fixed64|sfixed32|sfixed64|bool|string|bytes)\\b",
    ),
    @lib.GrammarRule::simple("([\"'])(?:\\\\.|[^\\\\])*?\\1"),
    @lib.GrammarRule::simple(
      "\\b((0(x|X)[0-9a-fA-F]*)|(([0-9]+\\.?[0-9]*)|(\\.[0-9]+))((e|E)(\\+|-)?[0-9]+)?)\\b",
    ),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "/\\*", "\\*/", "//", "$\\n?", "\\s*(syntax)\\s*(=)\\s*(\"proto[23]\")\\s*(;)",
    "\\s*(package)\\s+([\\w.]+)\\s*(;)", "\\s*(import)\\s+(weak|public)?\\s*(\"[^\"]+\")\\s*(;)",
    "(option)\\s+(\\w+|\\(\\w+(\\.\\w+)*\\))(\\.\\w+)*\\s*(=)", "(;)", "\\{", "\\}",
    "(\\w+)\\s*(:)", "(;)|,|(?=[}/_a-zA-Z])", "\\[", "\\]", "(\\w+|\\(\\w+(\\.\\w+)*\\))(\\.\\w+)*",
    "(message|extend)(\\s+)([A-Za-z_][A-Za-z0-9_.]*)(\\s*)(\\{)?", "(reserved)\\s+",
    "(\\d+)(\\s+(to)\\s+(\\d+))?", "\\s*(optional|repeated|required)?\\s*(\\.?[\\w.]+)\\s+(\\w+)\\s*(=)\\s*(0[xX][0-9a-fA-F]+|[0-9]+)",
    "\\s*(map)\\s*(<)\\s*(\\.?[\\w.]+)\\s*,\\s*(\\.?[\\w.]+)\\s*(>)\\s+(\\w+)\\s*(=)\\s*(\\d+)",
    "(oneof)\\s+([A-Za-z][A-Za-z0-9_]*)\\s*\\{?", "(enum)(\\s+)([A-Za-z][A-Za-z0-9_]*)(\\s*)(\\{)?",
    "([A-Za-z][A-Za-z0-9_]*)\\s*(=)\\s*(-?0[xX][0-9a-fA-F]+|-?[0-9]+)", "(service)\\s+([A-Za-z][A-Za-z0-9_.]*)\\s*\\{?",
    "(rpc)\\s+([A-Za-z][A-Za-z0-9_]*)", "\\}|(;)", "\\b(stream|returns)\\b", "\\.?[A-Za-z][A-Za-z0-9_.]*",
    "\\b(true|false|max|[A-Z_]+)\\b", "\\b(double|float|int32|int64|uint32|uint64|sint32|sint64|fixed32|fixed64|sfixed32|sfixed64|bool|string|bytes)\\b",
    "([\"'])(?:\\\\.|[^\\\\])*?\\1", "\\b((0(x|X)[0-9a-fA-F]*)|(([0-9]+\\.?[0-9]*)|(\\.[0-9]+))((e|E)(\\+|-)?[0-9]+)?)\\b",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  33
}
