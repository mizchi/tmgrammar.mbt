///| Auto-generated grammar module for scss
///  Generated from scss.tmLanguage.json

///|
/// Get the scss grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.css.scss",
    name="scss",
    file_types=[],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple(";"),
    @lib.GrammarRule::simple("\\s*((@)(at-root))(\\s+|$)"),
    @lib.GrammarRule::simple("\\s*(?=\\{)"),
    @lib.GrammarRule::simple("\\s*((@)charset)\\b\\s*"),
    @lib.GrammarRule::simple("\\s*((?=;|$))"),
    @lib.GrammarRule::simple("\\s*((@)content)\\b\\s*"),
    @lib.GrammarRule::simple("\\s*((?=;))"),
    @lib.GrammarRule::simple("\\s*((@)each)\\b\\s*"),
    @lib.GrammarRule::simple("\\s*((?=}))"),
    @lib.GrammarRule::simple("\\b(in|,)\\b"),
    @lib.GrammarRule::simple("\\s*((@)else(\\s*(if)?))\\s*"),
    @lib.GrammarRule::simple("\\s*((@)extend)\\b\\s*"),
    @lib.GrammarRule::simple("\\s*(?=;)"),
    @lib.GrammarRule::simple("^\\s*((@)font-face)\\b"),
    @lib.GrammarRule::simple("\\s*((@)for)\\b\\s*"),
    @lib.GrammarRule::simple("(==|!=|<=|>=|[<>]|from|to|through)"),
    @lib.GrammarRule::simple("\\s*((@)forward)\\b\\s*"),
    @lib.GrammarRule::simple("\\b(as|hide|show)\\b"),
    @lib.GrammarRule::simple("\\b([-\\w]+)(\\*)"),
    @lib.GrammarRule::simple("\\b[-\\w]+\\b"),
    @lib.GrammarRule::simple("\\s*((@)function)\\b\\s*"),
    @lib.GrammarRule::simple("\\s*((@)if)\\b\\s*"),
    @lib.GrammarRule::simple("\\s*((@)import)\\b\\s*"),
    @lib.GrammarRule::simple("\\s*((?=;)|(?=}))"),
    @lib.GrammarRule::simple(
      "(?<=@include)\\s+(?:([-\\w]+)\\s*(\\.))?([-\\w]+)\\s*(\\()",
    ),
    @lib.GrammarRule::simple("\\)"),
    @lib.GrammarRule::simple(
      "(?<=@include)\\s+(?:([-\\w]+)\\s*(\\.))?([-\\w]+)",
    ),
    @lib.GrammarRule::simple("((@)include)\\b"),
    @lib.GrammarRule::simple("(?<=^|\\s)(@)(?:-(?:webkit|moz)-)?keyframes\\b"),
    @lib.GrammarRule::simple("(?<=})"),
    @lib.GrammarRule::simple(
      "(?<=@keyframes)\\s+((?:[A-Z_a-z][-\\w]|-[A-Z_a-z])[-\\w]*)",
    ),
    @lib.GrammarRule::simple("(?<=@keyframes)\\s+(\")"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("\\\\(\\h{1,6}|.)"),
    @lib.GrammarRule::simple("(?<=@keyframes)\\s+(')"),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple("\\{"),
    @lib.GrammarRule::simple("}"),
    @lib.GrammarRule::simple("\\b(?:(?:100|[1-9]\\d|\\d)%|from|to)(?=\\s*\\{)"),
    @lib.GrammarRule::simple("^\\s*((@)media)\\b"),
    @lib.GrammarRule::simple("\\b(only)\\b"),
    @lib.GrammarRule::simple("\\("),
    @lib.GrammarRule::simple("(?<![-a-z])(?=[-a-z])"),
    @lib.GrammarRule::simple("$|(?![-a-z])"),
    @lib.GrammarRule::simple("(:)\\s*(?!(\\s*\\{))"),
    @lib.GrammarRule::simple("\\s*(;|(?=[)}]))"),
    @lib.GrammarRule::simple("(?<=@mixin)\\s+([-\\w]+)\\s*(\\()"),
    @lib.GrammarRule::simple("(?<=@mixin)\\s+([-\\w]+)"),
    @lib.GrammarRule::simple("((@)mixin)\\b"),
    @lib.GrammarRule::simple("(?<=@namespace)\\s+(?=url)"),
    @lib.GrammarRule::simple("(?=;|$)"),
    @lib.GrammarRule::simple("(?<=@namespace)\\s+([-\\w]*)"),
    @lib.GrammarRule::simple("((@)namespace)\\b"),
    @lib.GrammarRule::simple("^\\s*((@)option)\\b\\s*"),
    @lib.GrammarRule::simple("^\\s*((@)page)(?=[:\\s])\\s*([-:\\w]*)"),
    @lib.GrammarRule::simple("\\s*((@)(return))\\b"),
    @lib.GrammarRule::simple("(?<=^|\\s)(@)supports\\b"),
    @lib.GrammarRule::simple("(?=\\{)|$"),
    @lib.GrammarRule::simple("\\s*((@)use)\\b\\s*"),
    @lib.GrammarRule::simple("\\b(as|with)\\b"),
    @lib.GrammarRule::simple("\\*"),
    @lib.GrammarRule::simple("\\s*((@)(warn|debug|error))\\b\\s*"),
    @lib.GrammarRule::simple("\\s*((@)while)\\b\\s*"),
    @lib.GrammarRule::simple("\\s*(?=})"),
    @lib.GrammarRule::simple("/\\*"),
    @lib.GrammarRule::simple("\\*/"),
    @lib.GrammarRule::simple("///"),
    @lib.GrammarRule::simple("(?=$)"),
    @lib.GrammarRule::simple("//"),
    @lib.GrammarRule::simple("\\n"),
    @lib.GrammarRule::simple("==|!=|<=|>=|[<>]"),
    @lib.GrammarRule::simple("!default"),
    @lib.GrammarRule::simple("(?:([-\\w]+)(\\.))?([-\\w]+)(\\()"),
    @lib.GrammarRule::simple("(\\))"),
    @lib.GrammarRule::simple("!important"),
    @lib.GrammarRule::simple("\\b([-*+/])\\b"),
    @lib.GrammarRule::simple("!optional"),
    @lib.GrammarRule::simple(":"),
    @lib.GrammarRule::simple("[;=?@{}]"),
    @lib.GrammarRule::simple("([-\\w]+)(\\()\\s*"),
    @lib.GrammarRule::simple("([-\\w]+)"),
    @lib.GrammarRule::simple("#\\{"),
    @lib.GrammarRule::simple("\\b(not|or|and)\\b"),
    @lib.GrammarRule::simple("\\b([-\\w]+)\\s*(:)"),
    @lib.GrammarRule::simple(","),
    @lib.GrammarRule::simple("[-*+/](?!\\s*[-*+/])"),
    @lib.GrammarRule::simple("[^\\t \"'),]+"),
    @lib.GrammarRule::simple(
      "(?<=&)((?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.)|#\\{|[$}])+)(?=$|[#)+,.:>\\[{|~\\s]|/\\*)",
    ),
    @lib.GrammarRule::simple("[$}]"),
    @lib.GrammarRule::simple(
      "(?i)(\\[)\\s*((?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.)|#\\{|\\.?\\$|})+?)(?:\\s*([$*^|~]?=)\\s*(?:((?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.)|#\\{|\\.?\\$|})+)|((\")(.*?)(\"))|((')(.*?)('))))?\\s*(])",
    ),
    @lib.GrammarRule::simple(
      "(\\.)((?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.)|#\\{|\\.?\\$|})+)(?=$|[#)+,:>\\[{|~\\s]|\\.[^$]|/\\*|;)",
    ),
    @lib.GrammarRule::simple(
      "\\b([0-9A-Za-z]+(-[0-9A-Za-z]+)+)(?=\\.|\\s++[^:]|\\s*[,\\[{]|:(link|visited|hover|active|focus|target|lang|disabled|enabled|checked|indeterminate|root|nth-((?:|last-)(?:child|of-type))|first-child|last-child|first-of-type|last-of-type|only-child|only-of-type|empty|not|valid|invalid)(\\([0-9A-Za-z]*\\))?)",
    ),
    @lib.GrammarRule::simple(
      "(#)((?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.)|#\\{|\\.?\\$|})+)(?=$|[#)+,:>\\[{|~\\s]|\\.[^$]|/\\*)",
    ),
    @lib.GrammarRule::simple(
      "(%)((?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.)|#\\{|\\.\\$|[$}])+)(?=;|$|[#)+,:>\\[{|~\\s]|\\.[^$]|/\\*)",
    ),
    @lib.GrammarRule::simple("((:)\\bnth-(?:|last-)(?:child|of-type))(\\()"),
    @lib.GrammarRule::simple("\\d+"),
    @lib.GrammarRule::simple("(?:(?<=\\d)n|\\b(n|even|odd))\\b"),
    @lib.GrammarRule::simple("\\w+"),
    @lib.GrammarRule::simple("&"),
    @lib.GrammarRule::simple("(?=\\$[-\\w]+\\s*:)"),
    @lib.GrammarRule::simple("\\$[-\\w]+(?=\\s*:)"),
    @lib.GrammarRule::simple("(?=;)"),
    @lib.GrammarRule::simple("\\b([-\\w]+)(\\.)(\\$[-\\w]+)\\b"),
    @lib.GrammarRule::simple("(\\$|--)[-0-9A-Z_a-z]+\\b"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    ";", "\\s*((@)(at-root))(\\s+|$)", "\\s*(?=\\{)", "\\s*((@)charset)\\b\\s*",
    "\\s*((?=;|$))", "\\s*((@)content)\\b\\s*", "\\s*((?=;))", "\\s*((@)each)\\b\\s*",
    "\\s*((?=}))", "\\b(in|,)\\b", "\\s*((@)else(\\s*(if)?))\\s*", "\\s*((@)extend)\\b\\s*",
    "\\s*(?=;)", "^\\s*((@)font-face)\\b", "\\s*((@)for)\\b\\s*", "(==|!=|<=|>=|[<>]|from|to|through)",
    "\\s*((@)forward)\\b\\s*", "\\b(as|hide|show)\\b", "\\b([-\\w]+)(\\*)", "\\b[-\\w]+\\b",
    "\\s*((@)function)\\b\\s*", "\\s*((@)if)\\b\\s*", "\\s*((@)import)\\b\\s*", "\\s*((?=;)|(?=}))",
    "(?<=@include)\\s+(?:([-\\w]+)\\s*(\\.))?([-\\w]+)\\s*(\\()", "\\)", "(?<=@include)\\s+(?:([-\\w]+)\\s*(\\.))?([-\\w]+)",
    "((@)include)\\b", "(?<=^|\\s)(@)(?:-(?:webkit|moz)-)?keyframes\\b", "(?<=})",
    "(?<=@keyframes)\\s+((?:[A-Z_a-z][-\\w]|-[A-Z_a-z])[-\\w]*)", "(?<=@keyframes)\\s+(\")",
    "\"", "\\\\(\\h{1,6}|.)", "(?<=@keyframes)\\s+(')", "'", "\\{", "}", "\\b(?:(?:100|[1-9]\\d|\\d)%|from|to)(?=\\s*\\{)",
    "^\\s*((@)media)\\b", "\\b(only)\\b", "\\(", "(?<![-a-z])(?=[-a-z])", "$|(?![-a-z])",
    "(:)\\s*(?!(\\s*\\{))", "\\s*(;|(?=[)}]))", "(?<=@mixin)\\s+([-\\w]+)\\s*(\\()",
    "(?<=@mixin)\\s+([-\\w]+)", "((@)mixin)\\b", "(?<=@namespace)\\s+(?=url)", "(?=;|$)",
    "(?<=@namespace)\\s+([-\\w]*)", "((@)namespace)\\b", "^\\s*((@)option)\\b\\s*",
    "^\\s*((@)page)(?=[:\\s])\\s*([-:\\w]*)", "\\s*((@)(return))\\b", "(?<=^|\\s)(@)supports\\b",
    "(?=\\{)|$", "\\s*((@)use)\\b\\s*", "\\b(as|with)\\b", "\\*", "\\s*((@)(warn|debug|error))\\b\\s*",
    "\\s*((@)while)\\b\\s*", "\\s*(?=})", "/\\*", "\\*/", "///", "(?=$)", "//", "\\n",
    "==|!=|<=|>=|[<>]", "!default", "(?:([-\\w]+)(\\.))?([-\\w]+)(\\()", "(\\))",
    "!important", "\\b([-*+/])\\b", "!optional", ":", "[;=?@{}]", "([-\\w]+)(\\()\\s*",
    "([-\\w]+)", "#\\{", "\\b(not|or|and)\\b", "\\b([-\\w]+)\\s*(:)", ",", "[-*+/](?!\\s*[-*+/])",
    "[^\\t \"'),]+", "(?<=&)((?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.)|#\\{|[$}])+)(?=$|[#)+,.:>\\[{|~\\s]|/\\*)",
    "[$}]", "(?i)(\\[)\\s*((?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.)|#\\{|\\.?\\$|})+?)(?:\\s*([$*^|~]?=)\\s*(?:((?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.)|#\\{|\\.?\\$|})+)|((\")(.*?)(\"))|((')(.*?)('))))?\\s*(])",
    "(\\.)((?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.)|#\\{|\\.?\\$|})+)(?=$|[#)+,:>\\[{|~\\s]|\\.[^$]|/\\*|;)",
    "\\b([0-9A-Za-z]+(-[0-9A-Za-z]+)+)(?=\\.|\\s++[^:]|\\s*[,\\[{]|:(link|visited|hover|active|focus|target|lang|disabled|enabled|checked|indeterminate|root|nth-((?:|last-)(?:child|of-type))|first-child|last-child|first-of-type|last-of-type|only-child|only-of-type|empty|not|valid|invalid)(\\([0-9A-Za-z]*\\))?)",
    "(#)((?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.)|#\\{|\\.?\\$|})+)(?=$|[#)+,:>\\[{|~\\s]|\\.[^$]|/\\*)",
    "(%)((?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.)|#\\{|\\.\\$|[$}])+)(?=;|$|[#)+,:>\\[{|~\\s]|\\.[^$]|/\\*)",
    "((:)\\bnth-(?:|last-)(?:child|of-type))(\\()", "\\d+", "(?:(?<=\\d)n|\\b(n|even|odd))\\b",
    "\\w+", "&", "(?=\\$[-\\w]+\\s*:)", "\\$[-\\w]+(?=\\s*:)", "(?=;)", "\\b([-\\w]+)(\\.)(\\$[-\\w]+)\\b",
    "(\\$|--)[-0-9A-Z_a-z]+\\b",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  104
}
