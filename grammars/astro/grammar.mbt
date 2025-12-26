///| Auto-generated grammar module for Astro
///  Astro component syntax highlighting

///|
/// Get the astro grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.astro",
    name="Astro",
    file_types=["astro"],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    // Frontmatter (---...---)
    @lib.GrammarRule::simple("^---\\s*$"),
    // Comments
    @lib.GrammarRule::simple("<!--"),
    @lib.GrammarRule::simple("-->"),
    @lib.GrammarRule::simple("\\{/\\*"),
    @lib.GrammarRule::simple("\\*/\\}"),
    // Component tags
    @lib.GrammarRule::simple("<([A-Z][a-zA-Z0-9_]*)"),
    @lib.GrammarRule::simple("</([A-Z][a-zA-Z0-9_]*)>"),
    @lib.GrammarRule::simple("<([a-z][a-zA-Z0-9-]*)"),
    @lib.GrammarRule::simple("</([a-z][a-zA-Z0-9-]*)>"),
    // Self-closing tags
    @lib.GrammarRule::simple("/>"),
    @lib.GrammarRule::simple(">"),
    // Expressions
    @lib.GrammarRule::simple("\\{"),
    @lib.GrammarRule::simple("\\}"),
    // Attributes
    @lib.GrammarRule::simple("([a-zA-Z_][a-zA-Z0-9_-]*)\\s*="),
    @lib.GrammarRule::simple("\\b(class|id|style|href|src|alt|title|name|type|value)\\b"),
    // Directives
    @lib.GrammarRule::simple("([a-z]+):(\\w+)"),
    @lib.GrammarRule::simple("\\b(client:load|client:idle|client:visible|client:media|client:only)\\b"),
    @lib.GrammarRule::simple("\\b(set:html|set:text)\\b"),
    @lib.GrammarRule::simple("\\b(is:inline|is:raw|is:global)\\b"),
    @lib.GrammarRule::simple("\\b(transition:name|transition:animate|transition:persist)\\b"),
    // Script/Style tags
    @lib.GrammarRule::simple("<script[^>]*>"),
    @lib.GrammarRule::simple("</script>"),
    @lib.GrammarRule::simple("<style[^>]*>"),
    @lib.GrammarRule::simple("</style>"),
    // Slots
    @lib.GrammarRule::simple("<slot[^>]*/?>"),
    @lib.GrammarRule::simple("</slot>"),
    // Strings
    @lib.GrammarRule::simple("\"[^\"]*\""),
    @lib.GrammarRule::simple("'[^']*'"),
    @lib.GrammarRule::simple("`[^`]*`"),
    // Keywords in script
    @lib.GrammarRule::simple("\\b(import|export|from|const|let|var|function|async|await|return)\\b"),
    @lib.GrammarRule::simple("\\b(if|else|for|while|switch|case|break|continue)\\b"),
    // Types
    @lib.GrammarRule::simple("\\b(string|number|boolean|object|any|void|null|undefined)\\b"),
    // Constants
    @lib.GrammarRule::simple("\\b(true|false|null|undefined)\\b"),
    // Numbers
    @lib.GrammarRule::simple("\\b[0-9]+\\.?[0-9]*\\b"),
    // Operators
    @lib.GrammarRule::simple("(===|!==|==|!=|<=|>=|<|>|&&|\\|\\||\\?\\?|\\+|-|\\*|/|%)"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "^---\\s*$",
    "<!--",
    "-->",
    "\\{/\\*",
    "\\*/\\}",
    "<([A-Z][a-zA-Z0-9_]*)",
    "</([A-Z][a-zA-Z0-9_]*)>",
    "<([a-z][a-zA-Z0-9-]*)",
    "</([a-z][a-zA-Z0-9-]*)>",
    "/>",
    ">",
    "\\{",
    "\\}",
    "([a-zA-Z_][a-zA-Z0-9_-]*)\\s*=",
    "\\b(class|id|style|href|src|alt|title|name|type|value)\\b",
    "([a-z]+):(\\w+)",
    "\\b(client:load|client:idle|client:visible|client:media|client:only)\\b",
    "\\b(set:html|set:text)\\b",
    "\\b(is:inline|is:raw|is:global)\\b",
    "\\b(transition:name|transition:animate|transition:persist)\\b",
    "<script[^>]*>",
    "</script>",
    "<style[^>]*>",
    "</style>",
    "<slot[^>]*/?>",
    "</slot>",
    "\"[^\"]*\"",
    "'[^']*'",
    "`[^`]*`",
    "\\b(import|export|from|const|let|var|function|async|await|return)\\b",
    "\\b(if|else|for|while|switch|case|break|continue)\\b",
    "\\b(string|number|boolean|object|any|void|null|undefined)\\b",
    "\\b(true|false|null|undefined)\\b",
    "\\b[0-9]+\\.?[0-9]*\\b",
    "(===|!==|==|!=|<=|>=|<|>|&&|\\|\\||\\?\\?|\\+|-|\\*|/|%)",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int {
  35
}
