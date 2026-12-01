///| Auto-generated grammar module for yaml
///  Generated from yaml.tmLanguage.json

///|
/// Get the yaml grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.yaml",
    name="yaml",
    file_types=[
      "yaml", "yml", "rviz", "reek", "clang-format", "yaml-tmlanguage", "syntax",
      "sublime-syntax",
    ],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("^---"),
    @lib.GrammarRule::simple("^\\.{3}"),
    @lib.GrammarRule::simple("\\?"),
    @lib.GrammarRule::simple("(?=\\?)|^ *(:)|(:)"),
    @lib.GrammarRule::simple(
      "(?=(?:[^-\\]!\"#%\\&'*,:>?@\\[`{|}\\s]|[-:?]\\S)([^:\\s]|:\\S|\\s+(?![#\\s]))*\\s*:(\\s|$))",
    ),
    @lib.GrammarRule::simple("(?=\\s*$|\\s+#|\\s*:(\\s|$))"),
    @lib.GrammarRule::simple("[^-\\]!\"#%\\&'*,:>?@\\[`{|}\\s]|[-:?]\\S"),
    @lib.GrammarRule::simple(":(?=\\s|$)"),
    @lib.GrammarRule::simple("(?:(\\|)|(>))([1-9])?([-+])?(.*\\n?)"),
    @lib.GrammarRule::simple("^(?=\\S)|(?!\\G)"),
    @lib.GrammarRule::simple(".+"),
    @lib.GrammarRule::simple("^( +)(?! )"),
    @lib.GrammarRule::simple("^(?!\\1|\\s*$)"),
    @lib.GrammarRule::simple("(-)(?!\\S)"),
    @lib.GrammarRule::simple("(?:^([\\t ]*)|[\\t ]+)(?=#\\p{print}*$)"),
    @lib.GrammarRule::simple("(?!\\G)"),
    @lib.GrammarRule::simple("#"),
    @lib.GrammarRule::simple("\\n"),
    @lib.GrammarRule::simple("^%"),
    @lib.GrammarRule::simple("(?=$|[\\t ]+($|#))"),
    @lib.GrammarRule::simple("\\G(YAML)[\\t ]+(\\d+\\.\\d+)"),
    @lib.GrammarRule::simple(
      "\\G(TAG)(?:[\\t ]+(!(?:[-0-9A-Za-z]*!)?)(?:[\\t ]+(!(?:%\\h{2}|[]!#$\\&-;=?-\\[_a-z~])*|(?![]!,\\[{}])(?:%\\h{2}|[]!#$\\&-;=?-\\[_a-z~])+))?)?",
    ),
    @lib.GrammarRule::simple("\\G(\\w+)(?:[\\t ]+(\\w+)(?:[\\t ]+(\\w+))?)?"),
    @lib.GrammarRule::simple("\\S+"),
    @lib.GrammarRule::simple("((\\*))([^],/\\[{}\\s]+)([^],}\\s]\\S*)?"),
    @lib.GrammarRule::simple("\\{"),
    @lib.GrammarRule::simple("}"),
    @lib.GrammarRule::simple(","),
    @lib.GrammarRule::simple("(?=[],}])"),
    @lib.GrammarRule::simple(":(?=\\s|$|[],\\[{}])"),
    @lib.GrammarRule::simple(
      "(?=(?:[^-\\]!\"#%\\&'*,:>?@\\[`{|}\\s]|[-:?][^],\\[{}\\s])([^],:\\[{}\\s]|:[^],\\[{}\\s]|\\s+(?![#\\s]))*\\s*:(\\s|$))",
    ),
    @lib.GrammarRule::simple(
      "(?=\\s*$|\\s+#|\\s*:(\\s|$)|\\s*:[],\\[{}]|\\s*[],\\[{}])",
    ),
    @lib.GrammarRule::simple(
      "[^-\\]!\"#%\\&'*,:>?@\\[`{|}\\s]|[-:?][^],\\[{}\\s]",
    ),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple(
      "\\\\([ \"/0LN\\\\_abefnprtv]|x\\d\\d|u\\d{4}|U\\d{8})",
    ),
    @lib.GrammarRule::simple("\\\\\\n"),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple("'(?!')"),
    @lib.GrammarRule::simple("''"),
    @lib.GrammarRule::simple("\\["),
    @lib.GrammarRule::simple("]"),
    @lib.GrammarRule::simple("\\G(?![],}])"),
    @lib.GrammarRule::simple("(?=[!\\&])"),
    @lib.GrammarRule::simple("\\G((&))([^],/\\[{}\\s]+)(\\S+)?"),
    @lib.GrammarRule::simple(
      "\\G!(?:<(?:%\\h{2}|[]!#$\\&-;=?-\\[_a-z~])+>|(?:[-0-9A-Za-z]*!)?(?:%\\h{2}|[#$\\&-+\\--;=?-Z_a-z~])+|)(?=[\\t ]|$)",
    ),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "^---", "^\\.{3}", "\\?", "(?=\\?)|^ *(:)|(:)", "(?=(?:[^-\\]!\"#%\\&'*,:>?@\\[`{|}\\s]|[-:?]\\S)([^:\\s]|:\\S|\\s+(?![#\\s]))*\\s*:(\\s|$))",
    "(?=\\s*$|\\s+#|\\s*:(\\s|$))", "[^-\\]!\"#%\\&'*,:>?@\\[`{|}\\s]|[-:?]\\S",
    ":(?=\\s|$)", "(?:(\\|)|(>))([1-9])?([-+])?(.*\\n?)", "^(?=\\S)|(?!\\G)", ".+",
    "^( +)(?! )", "^(?!\\1|\\s*$)", "(-)(?!\\S)", "(?:^([\\t ]*)|[\\t ]+)(?=#\\p{print}*$)",
    "(?!\\G)", "#", "\\n", "^%", "(?=$|[\\t ]+($|#))", "\\G(YAML)[\\t ]+(\\d+\\.\\d+)",
    "\\G(TAG)(?:[\\t ]+(!(?:[-0-9A-Za-z]*!)?)(?:[\\t ]+(!(?:%\\h{2}|[]!#$\\&-;=?-\\[_a-z~])*|(?![]!,\\[{}])(?:%\\h{2}|[]!#$\\&-;=?-\\[_a-z~])+))?)?",
    "\\G(\\w+)(?:[\\t ]+(\\w+)(?:[\\t ]+(\\w+))?)?", "\\S+", "((\\*))([^],/\\[{}\\s]+)([^],}\\s]\\S*)?",
    "\\{", "}", ",", "(?=[],}])", ":(?=\\s|$|[],\\[{}])", "(?=(?:[^-\\]!\"#%\\&'*,:>?@\\[`{|}\\s]|[-:?][^],\\[{}\\s])([^],:\\[{}\\s]|:[^],\\[{}\\s]|\\s+(?![#\\s]))*\\s*:(\\s|$))",
    "(?=\\s*$|\\s+#|\\s*:(\\s|$)|\\s*:[],\\[{}]|\\s*[],\\[{}])", "[^-\\]!\"#%\\&'*,:>?@\\[`{|}\\s]|[-:?][^],\\[{}\\s]",
    "\"", "\\\\([ \"/0LN\\\\_abefnprtv]|x\\d\\d|u\\d{4}|U\\d{8})", "\\\\\\n", "'",
    "'(?!')", "''", "\\[", "]", "\\G(?![],}])", "(?=[!\\&])", "\\G((&))([^],/\\[{}\\s]+)(\\S+)?",
    "\\G!(?:<(?:%\\h{2}|[]!#$\\&-;=?-\\[_a-z~])+>|(?:[-0-9A-Za-z]*!)?(?:%\\h{2}|[#$\\&-+\\--;=?-Z_a-z~])+|)(?=[\\t ]|$)",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  45
}
