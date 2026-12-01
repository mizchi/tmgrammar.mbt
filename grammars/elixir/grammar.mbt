///| Auto-generated grammar module for Elixir
///  Elixir syntax highlighting

///|
/// Get the elixir grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.elixir",
    name="Elixir",
    file_types=["ex", "exs"],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    // Comments
    @lib.GrammarRule::simple("#.*$"),
    // Documentation
    @lib.GrammarRule::simple(
      "@(moduledoc|doc|typedoc|spec|callback|macrocallback|type|typep|opaque)\\b",
    ),
    // Module attributes
    @lib.GrammarRule::simple("@[a-z_][a-zA-Z0-9_]*"),
    // Sigils
    @lib.GrammarRule::simple(
      "~[rRsSwWcC](?:\"\"\"[\\s\\S]*?\"\"\"|'''[\\s\\S]*?'''|\"[^\"]*\"|'[^']*'|\\([^)]*\\)|\\[[^\\]]*\\]|\\{[^}]*\\}|<[^>]*>|/[^/]*/|\\|[^|]*\\|)",
    ),
    // Strings
    @lib.GrammarRule::simple("\"\"\"[\\s\\S]*?\"\"\""),
    @lib.GrammarRule::simple("'''[\\s\\S]*?'''"),
    @lib.GrammarRule::simple("\"(?:[^\"\\\\]|\\\\.)*\""),
    @lib.GrammarRule::simple("'(?:[^'\\\\]|\\\\.)*'"),
    // String interpolation
    @lib.GrammarRule::simple("#\\{[^}]*\\}"),
    // Atoms
    @lib.GrammarRule::simple(":[a-zA-Z_][a-zA-Z0-9_]*[?!]?"),
    @lib.GrammarRule::simple(":\"[^\"]+\""),
    // Keywords
    @lib.GrammarRule::simple(
      "\\b(def|defp|defmacro|defmacrop|defmodule|defprotocol|defimpl|defstruct|defguard|defguardp|defdelegate|defexception|defoverridable)\\b",
    ),
    @lib.GrammarRule::simple(
      "\\b(do|end|case|cond|if|unless|else|when|quote|unquote|unquote_splicing|try|catch|rescue|after|raise|reraise|throw|receive|for|with|fn|and|or|not|in)\\b",
    ),
    @lib.GrammarRule::simple("\\b(import|require|use|alias)\\b"),
    // Boolean and nil
    @lib.GrammarRule::simple("\\b(true|false|nil)\\b"),
    // Module names
    @lib.GrammarRule::simple("\\b([A-Z][a-zA-Z0-9_]*)\\b"),
    // Function definitions
    @lib.GrammarRule::simple(
      "\\b(def|defp|defmacro|defmacrop)\\s+([a-z_][a-zA-Z0-9_]*[?!]?)",
    ),
    // Function calls
    @lib.GrammarRule::simple("\\b([a-z_][a-zA-Z0-9_]*[?!]?)\\s*\\("),
    // Numbers
    @lib.GrammarRule::simple("\\b0[xX][0-9a-fA-F]+\\b"),
    @lib.GrammarRule::simple("\\b0[oO][0-7]+\\b"),
    @lib.GrammarRule::simple("\\b0[bB][01]+\\b"),
    @lib.GrammarRule::simple("\\b[0-9]+\\.[0-9]+([eE][+-]?[0-9]+)?\\b"),
    @lib.GrammarRule::simple("\\b[0-9]+(_[0-9]+)*\\b"),
    // Operators
    @lib.GrammarRule::simple(
      "(\\|>|<>|<~>|~>>|<<~|~>|<~|<<<|>>>|\\|\\|\\||&&&|\\|\\||&&|==|!=|=~|===|!==|<=|>=|<|>|=|\\+\\+|--|\\+|-|\\*|/|\\^|\\|)",
    ),
    // Arrow operators
    @lib.GrammarRule::simple("(->|<-|=>|\\\\\\\\)"),
    // Punctuation
    @lib.GrammarRule::simple("[{}\\[\\]();,.|]"),
    // Special variables
    @lib.GrammarRule::simple(
      "\\b(__MODULE__|__DIR__|__ENV__|__CALLER__|__STACKTRACE__)\\b",
    ),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "#.*$", "@(moduledoc|doc|typedoc|spec|callback|macrocallback|type|typep|opaque)\\b",
    "@[a-z_][a-zA-Z0-9_]*", "\"\"\"[\\s\\S]*?\"\"\"", "'''[\\s\\S]*?'''", "\"(?:[^\"\\\\]|\\\\.)*\"",
    "'(?:[^'\\\\]|\\\\.)*'", "#\\{[^}]*\\}", ":[a-zA-Z_][a-zA-Z0-9_]*[?!]?", ":\"[^\"]+\"",
    "\\b(def|defp|defmacro|defmacrop|defmodule|defprotocol|defimpl|defstruct|defguard|defguardp|defdelegate|defexception|defoverridable)\\b",
    "\\b(do|end|case|cond|if|unless|else|when|quote|unquote|unquote_splicing|try|catch|rescue|after|raise|reraise|throw|receive|for|with|fn|and|or|not|in)\\b",
    "\\b(import|require|use|alias)\\b", "\\b(true|false|nil)\\b", "\\b([A-Z][a-zA-Z0-9_]*)\\b",
    "\\b(def|defp|defmacro|defmacrop)\\s+([a-z_][a-zA-Z0-9_]*[?!]?)", "\\b([a-z_][a-zA-Z0-9_]*[?!]?)\\s*\\(",
    "\\b0[xX][0-9a-fA-F]+\\b", "\\b0[oO][0-7]+\\b", "\\b0[bB][01]+\\b", "\\b[0-9]+\\.[0-9]+([eE][+-]?[0-9]+)?\\b",
    "\\b[0-9]+(_[0-9]+)*\\b", "(\\|>|<>|<~>|~>>|<<~|~>|<~|<<<|>>>|\\|\\|\\||&&&|\\|\\||&&|==|!=|=~|===|!==|<=|>=|<|>|=|\\+\\+|--|\\+|-|\\*|/|\\^|\\|)",
    "(->|<-|=>|\\\\\\\\)", "[{}\\[\\]();,.|]", "\\b(__MODULE__|__DIR__|__ENV__|__CALLER__|__STACKTRACE__)\\b",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  26
}
