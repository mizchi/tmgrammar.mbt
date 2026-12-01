///| Auto-generated grammar module for C#
///  C# syntax highlighting

///|
/// Get the csharp grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.cs",
    name="C#",
    file_types=["cs", "csx"],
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
    @lib.GrammarRule::simple("@\"(?:[^\"]|\"\")*\""),
    @lib.GrammarRule::simple("\"(?:[^\"\\\\]|\\\\.)*\""),
    @lib.GrammarRule::simple("'(?:[^'\\\\]|\\\\.)'"),
    @lib.GrammarRule::simple("\\$\"(?:[^\"{]|\\{\\{|\\{[^}]*\\})*\""),
    // Keywords
    @lib.GrammarRule::simple(
      "\\b(abstract|as|base|bool|break|byte|case|catch|char|checked|class|const|continue|decimal|default|delegate|do|double|else|enum|event|explicit|extern|false|finally|fixed|float|for|foreach|goto|if|implicit|in|int|interface|internal|is|lock|long|namespace|new|null|object|operator|out|override|params|private|protected|public|readonly|ref|return|sbyte|sealed|short|sizeof|stackalloc|static|string|struct|switch|this|throw|true|try|typeof|uint|ulong|unchecked|unsafe|ushort|using|virtual|void|volatile|while)\\b",
    ),
    // LINQ keywords
    @lib.GrammarRule::simple(
      "\\b(from|where|select|group|into|orderby|join|let|in|on|equals|by|ascending|descending)\\b",
    ),
    // Contextual keywords
    @lib.GrammarRule::simple(
      "\\b(add|alias|async|await|dynamic|get|global|nameof|partial|remove|set|value|var|when|yield|record|init|with|required)\\b",
    ),
    // Types
    @lib.GrammarRule::simple(
      "\\b(Boolean|Byte|Char|DateTime|Decimal|Double|Guid|Int16|Int32|Int64|Object|SByte|Single|String|TimeSpan|UInt16|UInt32|UInt64|Void)\\b",
    ),
    // Generic types
    @lib.GrammarRule::simple("\\b([A-Z][a-zA-Z0-9_]*)<"),
    // Attributes
    @lib.GrammarRule::simple("\\[([A-Z][a-zA-Z0-9_]*)\\]"),
    @lib.GrammarRule::simple("\\[([A-Z][a-zA-Z0-9_]*)\\("),
    // Class/Interface/Struct declaration
    @lib.GrammarRule::simple(
      "\\b(class|interface|struct|enum|record)\\s+([A-Z][a-zA-Z0-9_]*)",
    ),
    // Method declaration
    @lib.GrammarRule::simple(
      "\\b(public|private|protected|internal|static|virtual|override|abstract|sealed|async)?\\s*(void|[A-Z][a-zA-Z0-9_<>\\[\\],\\s]*)\\s+([A-Z][a-zA-Z0-9_]*)\\s*\\(",
    ),
    // Property access
    @lib.GrammarRule::simple("\\.([A-Z][a-zA-Z0-9_]*)"),
    // Numbers
    @lib.GrammarRule::simple("\\b[0-9]+[uUlLfFdDmM]?\\b"),
    @lib.GrammarRule::simple("\\b0[xX][0-9a-fA-F]+[uUlL]?\\b"),
    @lib.GrammarRule::simple("\\b0[bB][01]+[uUlL]?\\b"),
    @lib.GrammarRule::simple("\\b[0-9]+\\.[0-9]+([eE][+-]?[0-9]+)?[fFdDmM]?\\b"),
    // Operators
    @lib.GrammarRule::simple(
      "(\\+\\+|--|\\+|-|\\*|/|%|&|\\||\\^|~|<<|>>|&&|\\|\\||!|==|!=|<=|>=|<|>|=|\\+=|-=|\\*=|/=|%=|&=|\\|=|\\^=|<<=|>>=|\\?\\?|\\?\\?=|=>|\\?)",
    ),
    // Punctuation
    @lib.GrammarRule::simple("[{}\\[\\]();,.]"),
    // Preprocessor directives
    @lib.GrammarRule::simple(
      "^\\s*#(if|else|elif|endif|define|undef|warning|error|line|region|endregion|pragma|nullable)\\b",
    ),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "/\\*", "\\*/", "//.*$", "///.*$", "@\"(?:[^\"]|\"\")*\"", "\"(?:[^\"\\\\]|\\\\.)*\"",
    "'(?:[^'\\\\]|\\\\.)'", "\\$\"(?:[^\"{]|\\{\\{|\\{[^}]*\\})*\"", "\\b(abstract|as|base|bool|break|byte|case|catch|char|checked|class|const|continue|decimal|default|delegate|do|double|else|enum|event|explicit|extern|false|finally|fixed|float|for|foreach|goto|if|implicit|in|int|interface|internal|is|lock|long|namespace|new|null|object|operator|out|override|params|private|protected|public|readonly|ref|return|sbyte|sealed|short|sizeof|stackalloc|static|string|struct|switch|this|throw|true|try|typeof|uint|ulong|unchecked|unsafe|ushort|using|virtual|void|volatile|while)\\b",
    "\\b(from|where|select|group|into|orderby|join|let|in|on|equals|by|ascending|descending)\\b",
    "\\b(add|alias|async|await|dynamic|get|global|nameof|partial|remove|set|value|var|when|yield|record|init|with|required)\\b",
    "\\b(Boolean|Byte|Char|DateTime|Decimal|Double|Guid|Int16|Int32|Int64|Object|SByte|Single|String|TimeSpan|UInt16|UInt32|UInt64|Void)\\b",
    "\\b([A-Z][a-zA-Z0-9_]*)<", "\\[([A-Z][a-zA-Z0-9_]*)\\]", "\\[([A-Z][a-zA-Z0-9_]*)\\(",
    "\\b(class|interface|struct|enum|record)\\s+([A-Z][a-zA-Z0-9_]*)", "\\b(public|private|protected|internal|static|virtual|override|abstract|sealed|async)?\\s*(void|[A-Z][a-zA-Z0-9_<>\\[\\],\\s]*)\\s+([A-Z][a-zA-Z0-9_]*)\\s*\\(",
    "\\.([A-Z][a-zA-Z0-9_]*)", "\\b[0-9]+[uUlLfFdDmM]?\\b", "\\b0[xX][0-9a-fA-F]+[uUlL]?\\b",
    "\\b0[bB][01]+[uUlL]?\\b", "\\b[0-9]+\\.[0-9]+([eE][+-]?[0-9]+)?[fFdDmM]?\\b",
    "(\\+\\+|--|\\+|-|\\*|/|%|&|\\||\\^|~|<<|>>|&&|\\|\\||!|==|!=|<=|>=|<|>|=|\\+=|-=|\\*=|/=|%=|&=|\\|=|\\^=|<<=|>>=|\\?\\?|\\?\\?=|=>|\\?)",
    "[{}\\[\\]();,.]", "^\\s*#(if|else|elif|endif|define|undef|warning|error|line|region|endregion|pragma|nullable)\\b",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  24
}
