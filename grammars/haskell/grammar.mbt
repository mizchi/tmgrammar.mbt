///| Auto-generated grammar module for Haskell
///  Haskell syntax highlighting

///|
/// Get the haskell grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.haskell",
    name="Haskell",
    file_types=["hs", "lhs"],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    // Comments
    @lib.GrammarRule::simple("--.*$"),
    @lib.GrammarRule::simple("\\{-"),
    @lib.GrammarRule::simple("-\\}"),
    // Pragmas
    @lib.GrammarRule::simple("\\{-#.*#-\\}"),
    // Strings
    @lib.GrammarRule::simple("\"(?:[^\"\\\\]|\\\\.)*\""),
    // Characters
    @lib.GrammarRule::simple("'(?:[^'\\\\]|\\\\.)+'"),
    // Keywords
    @lib.GrammarRule::simple("\\b(as|case|class|data|default|deriving|do|else|family|forall|foreign|hiding|if|import|in|infix|infixl|infixr|instance|let|mdo|module|newtype|of|proc|qualified|rec|then|type|where)\\b"),
    // GHC extensions keywords
    @lib.GrammarRule::simple("\\b(pattern|role|stock|anyclass|via)\\b"),
    // Type classes and constructors (capitalized)
    @lib.GrammarRule::simple("\\b([A-Z][a-zA-Z0-9_']*)\\b"),
    // Module names
    @lib.GrammarRule::simple("\\b([A-Z][a-zA-Z0-9_']*\\.)+[A-Z][a-zA-Z0-9_']*\\b"),
    // Type signatures
    @lib.GrammarRule::simple("::"),
    // Arrow operators
    @lib.GrammarRule::simple("(->|<-|=>)"),
    // Lambda
    @lib.GrammarRule::simple("\\\\"),
    // Operators
    @lib.GrammarRule::simple("([+\\-*/<>=!&|^~@#$%?.:]+)"),
    // Function application
    @lib.GrammarRule::simple("\\b([a-z_][a-zA-Z0-9_']*)\\s+"),
    // Infix operators
    @lib.GrammarRule::simple("`[a-z_][a-zA-Z0-9_']*`"),
    // Numbers
    @lib.GrammarRule::simple("\\b0[xX][0-9a-fA-F]+\\b"),
    @lib.GrammarRule::simple("\\b0[oO][0-7]+\\b"),
    @lib.GrammarRule::simple("\\b0[bB][01]+\\b"),
    @lib.GrammarRule::simple("\\b[0-9]+\\.[0-9]+([eE][+-]?[0-9]+)?\\b"),
    @lib.GrammarRule::simple("\\b[0-9]+\\b"),
    // Special syntax
    @lib.GrammarRule::simple("\\[\\|"),
    @lib.GrammarRule::simple("\\|\\]"),
    @lib.GrammarRule::simple("\\(#"),
    @lib.GrammarRule::simple("#\\)"),
    // List comprehension
    @lib.GrammarRule::simple("\\["),
    @lib.GrammarRule::simple("\\]"),
    @lib.GrammarRule::simple("\\|"),
    // Tuple and unit
    @lib.GrammarRule::simple("\\(\\)"),
    @lib.GrammarRule::simple("\\("),
    @lib.GrammarRule::simple("\\)"),
    // Record syntax
    @lib.GrammarRule::simple("\\{"),
    @lib.GrammarRule::simple("\\}"),
    // Punctuation
    @lib.GrammarRule::simple("[,;]"),
    // Type operators
    @lib.GrammarRule::simple("(\\*|~|!)"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "--.*$",
    "\\{-",
    "-\\}",
    "\\{-#.*#-\\}",
    "\"(?:[^\"\\\\]|\\\\.)*\"",
    "'(?:[^'\\\\]|\\\\.)+'",
    "\\b(as|case|class|data|default|deriving|do|else|family|forall|foreign|hiding|if|import|in|infix|infixl|infixr|instance|let|mdo|module|newtype|of|proc|qualified|rec|then|type|where)\\b",
    "\\b(pattern|role|stock|anyclass|via)\\b",
    "\\b([A-Z][a-zA-Z0-9_']*)\\b",
    "\\b([A-Z][a-zA-Z0-9_']*\\.)+[A-Z][a-zA-Z0-9_']*\\b",
    "::",
    "(->|<-|=>)",
    "\\\\",
    "([+\\-*/<>=!&|^~@#$%?.:]+)",
    "\\b([a-z_][a-zA-Z0-9_']*)\\s+",
    "`[a-z_][a-zA-Z0-9_']*`",
    "\\b0[xX][0-9a-fA-F]+\\b",
    "\\b0[oO][0-7]+\\b",
    "\\b0[bB][01]+\\b",
    "\\b[0-9]+\\.[0-9]+([eE][+-]?[0-9]+)?\\b",
    "\\b[0-9]+\\b",
    "\\[\\|",
    "\\|\\]",
    "\\(#",
    "#\\)",
    "\\[",
    "\\]",
    "\\|",
    "\\(\\)",
    "\\(",
    "\\)",
    "\\{",
    "\\}",
    "[,;]",
    "(\\*|~|!)",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int {
  35
}
