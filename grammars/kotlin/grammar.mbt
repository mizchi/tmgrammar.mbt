///| Auto-generated grammar module for kotlin
///  Generated from kotlin.tmLanguage.json

///|
/// Get the kotlin grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.kotlin",
    name="kotlin",
    file_types=["kt", "kts"],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("(?<!\\w)@[.\\w]+\\b(?!:)"),
    @lib.GrammarRule::simple("(?<!\\w)(@\\w+):\\s*(?!\\[)"),
    @lib.GrammarRule::simple("$"),
    @lib.GrammarRule::simple("(?<!\\w)(@\\w+):\\s*\\["),
    @lib.GrammarRule::simple("]"),
    @lib.GrammarRule::simple("0([Bb])[01][01_]*"),
    @lib.GrammarRule::simple("\\b(true|false)\\b"),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple("\\\\."),
    @lib.GrammarRule::simple(
      "\\b(class|(?:fun\\s+)?interface)\\s+(\\b\\w+\\b|`[^`]+`)\\s*(?<GROUP><([^<>]|\\g<GROUP>)+>)?",
    ),
    @lib.GrammarRule::simple("/\\*(?!\\*)"),
    @lib.GrammarRule::simple("\\*/"),
    @lib.GrammarRule::simple("/\\*\\*"),
    @lib.GrammarRule::simple(
      "@(return|constructor|receiver|sample|see|author|since|suppress)\\b",
    ),
    @lib.GrammarRule::simple("(@p(?:aram|roperty))\\s+(\\S+)"),
    @lib.GrammarRule::simple("(@param)\\[(\\S+)]"),
    @lib.GrammarRule::simple("(@(?:exception|throws))\\s+(\\S+)"),
    @lib.GrammarRule::simple(
      "\\{(@link)\\s+(\\S+)?#([$\\w]+\\s*\\([^()]*\\)).*}",
    ),
    @lib.GrammarRule::simple("//"),
    @lib.GrammarRule::simple(
      "\\b(if|else|while|do|when|try|throw|break|continue|return|for)\\b",
    ),
    @lib.GrammarRule::simple(
      "\\b\\d[_\\d]*(\\.[_\\d]+)?(([Ee])\\d+)?([Uu])?([FLf])?\\b",
    ),
    @lib.GrammarRule::simple(
      "\\b(fun)\\b\\s*(?<GROUP><([^<>]|\\g<GROUP>)+>)?\\s*(?:(?:(\\w+)\\.)?(\\b\\w+\\b|`[^`]+`))?",
    ),
    @lib.GrammarRule::simple(
      "\\??\\.?(\\b\\w+\\b|`[^`]+`)\\s*(?<GROUP><([^<>]|\\g<GROUP>)+>)?\\s*(?=[({])",
    ),
    @lib.GrammarRule::simple("\\b(as|typeof|is|in)\\b"),
    @lib.GrammarRule::simple("0([Xx])\\h[_\\h]*([Uu])?"),
    @lib.GrammarRule::simple("\\b(import)\\b\\s*"),
    @lib.GrammarRule::simple(";|$"),
    @lib.GrammarRule::simple("\\*"),
    @lib.GrammarRule::simple("\\b(\\w=)\\s*(=)"),
    @lib.GrammarRule::simple("->"),
    @lib.GrammarRule::simple("\\??::(\\b\\w+\\b|`[^`]+`)"),
    @lib.GrammarRule::simple("\\bnull\\b"),
    @lib.GrammarRule::simple("\\b(object)(?:\\s+(\\b\\w+\\b|`[^`]+`))?"),
    @lib.GrammarRule::simple("(===?|!==?|<=|>=|[<>])"),
    @lib.GrammarRule::simple("([-%*+/]=)"),
    @lib.GrammarRule::simple("(=)"),
    @lib.GrammarRule::simple("([-%*+/])"),
    @lib.GrammarRule::simple("(!|&&|\\|\\|)"),
    @lib.GrammarRule::simple("(--|\\+\\+)"),
    @lib.GrammarRule::simple("(\\.\\.)"),
    @lib.GrammarRule::simple("\\b(package)\\b\\s*"),
    @lib.GrammarRule::simple("\\b(where|by|get|set)\\b"),
    @lib.GrammarRule::simple(
      "\\b(abstract|final|enum|open|annotation|sealed|data|override|final|lateinit|private|protected|public|internal|inner|companion|noinline|crossinline|vararg|reified|tailrec|operator|infix|inline|external|const|suspend|value)\\b",
    ),
    @lib.GrammarRule::simple("\\b(this|super)(@\\w+)?\\b"),
    @lib.GrammarRule::simple("\\b(init|catch|finally|field)\\b"),
    @lib.GrammarRule::simple("(?<!\")\"(?!\")"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("(?<!\")\"\"(?!\")"),
    @lib.GrammarRule::simple("(?<!\\\\)(\\$\\{)"),
    @lib.GrammarRule::simple("(})"),
    @lib.GrammarRule::simple("(?<!\\\\)\\$\\w+\\b"),
    @lib.GrammarRule::simple("\"\"\""),
    @lib.GrammarRule::simple(
      "\\b(typealias)\\s+(\\b\\w+\\b|`[^`]+`)\\s*(?<GROUP><([^<>]|\\g<GROUP>)+>)?",
    ),
    @lib.GrammarRule::simple(
      "(?<![:?]):\\s*([?\\w\\s]|->|(?<GROUP>[(<]([^\"'()<>]|\\g<GROUP>)+[)>]))+",
    ),
    @lib.GrammarRule::simple("\\b\\w+\\b"),
    @lib.GrammarRule::simple("\\b(in|out)\\b"),
    @lib.GrammarRule::simple("\\b[.\\w]+\\b"),
    @lib.GrammarRule::simple(
      "\\b(va[lr])\\b\\s*(?<GROUP><([^<>]|\\g<GROUP>)+>)?",
    ),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "(?<!\\w)@[.\\w]+\\b(?!:)", "(?<!\\w)(@\\w+):\\s*(?!\\[)", "$", "(?<!\\w)(@\\w+):\\s*\\[",
    "]", "0([Bb])[01][01_]*", "\\b(true|false)\\b", "'", "\\\\.", "\\b(class|(?:fun\\s+)?interface)\\s+(\\b\\w+\\b|`[^`]+`)\\s*(?<GROUP><([^<>]|\\g<GROUP>)+>)?",
    "/\\*(?!\\*)", "\\*/", "/\\*\\*", "@(return|constructor|receiver|sample|see|author|since|suppress)\\b",
    "(@p(?:aram|roperty))\\s+(\\S+)", "(@param)\\[(\\S+)]", "(@(?:exception|throws))\\s+(\\S+)",
    "\\{(@link)\\s+(\\S+)?#([$\\w]+\\s*\\([^()]*\\)).*}", "//", "\\b(if|else|while|do|when|try|throw|break|continue|return|for)\\b",
    "\\b\\d[_\\d]*(\\.[_\\d]+)?(([Ee])\\d+)?([Uu])?([FLf])?\\b", "\\b(fun)\\b\\s*(?<GROUP><([^<>]|\\g<GROUP>)+>)?\\s*(?:(?:(\\w+)\\.)?(\\b\\w+\\b|`[^`]+`))?",
    "\\??\\.?(\\b\\w+\\b|`[^`]+`)\\s*(?<GROUP><([^<>]|\\g<GROUP>)+>)?\\s*(?=[({])",
    "\\b(as|typeof|is|in)\\b", "0([Xx])\\h[_\\h]*([Uu])?", "\\b(import)\\b\\s*",
    ";|$", "\\*", "\\b(\\w=)\\s*(=)", "->", "\\??::(\\b\\w+\\b|`[^`]+`)", "\\bnull\\b",
    "\\b(object)(?:\\s+(\\b\\w+\\b|`[^`]+`))?", "(===?|!==?|<=|>=|[<>])", "([-%*+/]=)",
    "(=)", "([-%*+/])", "(!|&&|\\|\\|)", "(--|\\+\\+)", "(\\.\\.)", "\\b(package)\\b\\s*",
    "\\b(where|by|get|set)\\b", "\\b(abstract|final|enum|open|annotation|sealed|data|override|final|lateinit|private|protected|public|internal|inner|companion|noinline|crossinline|vararg|reified|tailrec|operator|infix|inline|external|const|suspend|value)\\b",
    "\\b(this|super)(@\\w+)?\\b", "\\b(init|catch|finally|field)\\b", "(?<!\")\"(?!\")",
    "\"", "(?<!\")\"\"(?!\")", "(?<!\\\\)(\\$\\{)", "(})", "(?<!\\\\)\\$\\w+\\b",
    "\"\"\"", "\\b(typealias)\\s+(\\b\\w+\\b|`[^`]+`)\\s*(?<GROUP><([^<>]|\\g<GROUP>)+>)?",
    "(?<![:?]):\\s*([?\\w\\s]|->|(?<GROUP>[(<]([^\"'()<>]|\\g<GROUP>)+[)>]))+", "\\b\\w+\\b",
    "\\b(in|out)\\b", "\\b[.\\w]+\\b", "\\b(va[lr])\\b\\s*(?<GROUP><([^<>]|\\g<GROUP>)+>)?",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  58
}
