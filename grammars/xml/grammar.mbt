///| Auto-generated grammar module for xml
///  Generated from xml.tmLanguage.json

///|
/// Get the xml grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new("text.xml", name="xml", file_types=[], patterns=patterns())
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("(<\\?)\\s*([-0-9A-Z_a-z]+)"),
    @lib.GrammarRule::simple("(\\?>)"),
    @lib.GrammarRule::simple(" ([-A-Za-z]+)"),
    @lib.GrammarRule::simple("(<!)(DOCTYPE)\\s+([:A-Z_a-z][-.0-:A-Z_a-z]*)"),
    @lib.GrammarRule::simple("\\s*(>)"),
    @lib.GrammarRule::simple(
      "(<)((?:([-0-9A-Z_a-z]+)(:))?([-0-:A-Z_a-z]+))(?=(\\s[^>]*)?></\\2>)",
    ),
    @lib.GrammarRule::simple(
      "(>)(</)((?:([-0-9A-Z_a-z]+)(:))?([-0-:A-Z_a-z]+))(>)",
    ),
    @lib.GrammarRule::simple("(</?)(?:([-.\\w]+)((:)))?([-.:\\w]+)"),
    @lib.GrammarRule::simple("(/?>)"),
    @lib.GrammarRule::simple("<%@"),
    @lib.GrammarRule::simple("%>"),
    @lib.GrammarRule::simple("page|include|taglib"),
    @lib.GrammarRule::simple("<%[!=]?(?!--)"),
    @lib.GrammarRule::simple("(?!--)%>"),
    @lib.GrammarRule::simple("<!\\[CDATA\\["),
    @lib.GrammarRule::simple("]]>"),
    @lib.GrammarRule::simple(
      "(<!)(ENTITY)\\s+(%\\s+)?([:A-Z_a-z][-.0-:A-Z_a-z]*)(\\s+(?:SYSTEM|PUBLIC)\\s+)?",
    ),
    @lib.GrammarRule::simple("(>)"),
    @lib.GrammarRule::simple("&"),
    @lib.GrammarRule::simple("<%--"),
    @lib.GrammarRule::simple("--%>"),
    @lib.GrammarRule::simple("<!--"),
    @lib.GrammarRule::simple("-->"),
    @lib.GrammarRule::simple("--(?!>)"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("(&)([:A-Z_a-z][-.0-:A-Z_a-z]*|#[0-9]+|#x\\h+)(;)"),
    @lib.GrammarRule::simple("(\\[)"),
    @lib.GrammarRule::simple("(])"),
    @lib.GrammarRule::simple("(%)([:A-Z_a-z][-.0-:A-Z_a-z]*)(;)"),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple("(?:^|\\s+)(?:([-.\\w]+)((:)))?([-.:\\w]+)\\s*="),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "(<\\?)\\s*([-0-9A-Z_a-z]+)", "(\\?>)", " ([-A-Za-z]+)", "(<!)(DOCTYPE)\\s+([:A-Z_a-z][-.0-:A-Z_a-z]*)",
    "\\s*(>)", "(<)((?:([-0-9A-Z_a-z]+)(:))?([-0-:A-Z_a-z]+))(?=(\\s[^>]*)?></\\2>)",
    "(>)(</)((?:([-0-9A-Z_a-z]+)(:))?([-0-:A-Z_a-z]+))(>)", "(</?)(?:([-.\\w]+)((:)))?([-.:\\w]+)",
    "(/?>)", "<%@", "%>", "page|include|taglib", "<%[!=]?(?!--)", "(?!--)%>", "<!\\[CDATA\\[",
    "]]>", "(<!)(ENTITY)\\s+(%\\s+)?([:A-Z_a-z][-.0-:A-Z_a-z]*)(\\s+(?:SYSTEM|PUBLIC)\\s+)?",
    "(>)", "&", "<%--", "--%>", "<!--", "-->", "--(?!>)", "\"", "(&)([:A-Z_a-z][-.0-:A-Z_a-z]*|#[0-9]+|#x\\h+)(;)",
    "(\\[)", "(])", "(%)([:A-Z_a-z][-.0-:A-Z_a-z]*)(;)", "'", "(?:^|\\s+)(?:([-.\\w]+)((:)))?([-.:\\w]+)\\s*=",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  31
}
