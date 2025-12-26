///| Auto-generated grammar module for Dart
///  Dart syntax highlighting

///|
/// Get the dart grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.dart",
    name="Dart",
    file_types=["dart"],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    // Comments
    @lib.GrammarRule::simple("/\\*"),
    @lib.GrammarRule::simple("\\*/"),
    @lib.GrammarRule::simple("//.*$"),
    @lib.GrammarRule::simple("///.*$"),
    // Strings
    @lib.GrammarRule::simple("r\"[^\"]*\""),
    @lib.GrammarRule::simple("r'[^']*'"),
    @lib.GrammarRule::simple("\"\"\"(?:[^\"]|\"(?!\"\"))*\"\"\""),
    @lib.GrammarRule::simple("'''(?:[^']|'(?!''))*'''"),
    @lib.GrammarRule::simple("\"(?:[^\"\\\\]|\\\\.)*\""),
    @lib.GrammarRule::simple("'(?:[^'\\\\]|\\\\.)*'"),
    // String interpolation
    @lib.GrammarRule::simple("\\$\\{[^}]*\\}"),
    @lib.GrammarRule::simple("\\$[a-zA-Z_][a-zA-Z0-9_]*"),
    // Keywords
    @lib.GrammarRule::simple("\\b(abstract|as|assert|async|await|break|case|catch|class|const|continue|covariant|default|deferred|do|dynamic|else|enum|export|extends|extension|external|factory|false|final|finally|for|Function|get|hide|if|implements|import|in|interface|is|late|library|mixin|new|null|on|operator|part|required|rethrow|return|set|show|static|super|switch|sync|this|throw|true|try|typedef|var|void|while|with|yield)\\b"),
    // Built-in identifiers
    @lib.GrammarRule::simple("\\b(abstract|as|covariant|deferred|dynamic|export|external|factory|Function|get|hide|implements|import|interface|late|library|mixin|on|operator|part|required|set|show|static|typedef)\\b"),
    // Types
    @lib.GrammarRule::simple("\\b(bool|double|int|num|String|List|Map|Set|Future|Stream|Iterable|Object|dynamic|void|Never|Null)\\b"),
    // Class names (capitalized identifiers)
    @lib.GrammarRule::simple("\\b([A-Z][a-zA-Z0-9_]*)\\b"),
    // Annotations
    @lib.GrammarRule::simple("@[a-zA-Z_][a-zA-Z0-9_]*"),
    // Numbers
    @lib.GrammarRule::simple("\\b[0-9]+\\.[0-9]+([eE][+-]?[0-9]+)?\\b"),
    @lib.GrammarRule::simple("\\b0[xX][0-9a-fA-F]+\\b"),
    @lib.GrammarRule::simple("\\b[0-9]+\\b"),
    // Operators
    @lib.GrammarRule::simple("(\\+\\+|--|\\+|-|\\*|/|~/|%|&|\\||\\^|~|<<|>>>?|&&|\\|\\||!|==|!=|<=|>=|<|>|=|\\+=|-=|\\*=|/=|~/=|%=|&=|\\|=|\\^=|<<=|>>=|>>>=|\\?\\?|\\?\\?=|=>|\\?|\\.\\.\\?|\\.\\.|\\.\\?|\\?)"),
    // Punctuation
    @lib.GrammarRule::simple("[{}\\[\\]();,.]"),
    // Function call
    @lib.GrammarRule::simple("\\b([a-z_][a-zA-Z0-9_]*)\\s*\\("),
    // Arrow function
    @lib.GrammarRule::simple("=>"),
    // Null-aware operators
    @lib.GrammarRule::simple("\\?\\.|\\?\\.\\.|\\?\\?|\\?\\?="),
    // Cascade
    @lib.GrammarRule::simple("\\.\\."),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "/\\*",
    "\\*/",
    "//.*$",
    "///.*$",
    "r\"[^\"]*\"",
    "r'[^']*'",
    "\"\"\"(?:[^\"]|\"(?!\"\"))*\"\"\"",
    "'''(?:[^']|'(?!''))*'''",
    "\"(?:[^\"\\\\]|\\\\.)*\"",
    "'(?:[^'\\\\]|\\\\.)*'",
    "\\$\\{[^}]*\\}",
    "\\$[a-zA-Z_][a-zA-Z0-9_]*",
    "\\b(abstract|as|assert|async|await|break|case|catch|class|const|continue|covariant|default|deferred|do|dynamic|else|enum|export|extends|extension|external|factory|false|final|finally|for|Function|get|hide|if|implements|import|in|interface|is|late|library|mixin|new|null|on|operator|part|required|rethrow|return|set|show|static|super|switch|sync|this|throw|true|try|typedef|var|void|while|with|yield)\\b",
    "\\b(abstract|as|covariant|deferred|dynamic|export|external|factory|Function|get|hide|implements|import|interface|late|library|mixin|on|operator|part|required|set|show|static|typedef)\\b",
    "\\b(bool|double|int|num|String|List|Map|Set|Future|Stream|Iterable|Object|dynamic|void|Never|Null)\\b",
    "\\b([A-Z][a-zA-Z0-9_]*)\\b",
    "@[a-zA-Z_][a-zA-Z0-9_]*",
    "\\b[0-9]+\\.[0-9]+([eE][+-]?[0-9]+)?\\b",
    "\\b0[xX][0-9a-fA-F]+\\b",
    "\\b[0-9]+\\b",
    "(\\+\\+|--|\\+|-|\\*|/|~/|%|&|\\||\\^|~|<<|>>>?|&&|\\|\\||!|==|!=|<=|>=|<|>|=|\\+=|-=|\\*=|/=|~/=|%=|&=|\\|=|\\^=|<<=|>>=|>>>=|\\?\\?|\\?\\?=|=>|\\?|\\.\\.\\?|\\.\\.|\\.\\?|\\?)",
    "[{}\\[\\]();,.]",
    "\\b([a-z_][a-zA-Z0-9_]*)\\s*\\(",
    "=>",
    "\\?\\.|\\?\\.\\.|\\?\\?|\\?\\?=",
    "\\.\\.\\.",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int {
  26
}
