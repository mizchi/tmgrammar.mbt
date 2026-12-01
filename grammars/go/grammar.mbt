///| Auto-generated grammar module for go
///  Generated from go.tmLanguage.json

///|
/// Get the go grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new("source.go", name="go", file_types=[], patterns=patterns())
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple(
      "(?<=\\brange\\b|;|\\bif\\b|\\bfor\\b|[<>]|<=|>=|==|!=|\\w[-%*+/]|\\w[-%*+/]=|\\|\\||&&)\\s*((?![]\\[]+)[-\\]!%*+./:<=>\\[_[:alnum:]]+)\\s*(?=\\{)",
    ),
    @lib.GrammarRule::simple("\\["),
    @lib.GrammarRule::simple("]"),
    @lib.GrammarRule::simple("\\w+"),
    @lib.GrammarRule::simple("\\{"),
    @lib.GrammarRule::simple("}"),
    @lib.GrammarRule::simple("\\("),
    @lib.GrammarRule::simple("\\)"),
    @lib.GrammarRule::simple(
      "\\b(append|cap|close|complex|copy|delete|imag|len|panic|print|println|real|recover|min|max|clear)\\b(?=\\()",
    ),
    @lib.GrammarRule::simple("\\b(new)\\b(\\()"),
    @lib.GrammarRule::simple(
      "\\b(make)\\b(\\()((?:(?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+(?:\\([^)]+\\))?)?[]*\\[]+{0,1}(?:(?!\\bmap\\b)[.\\w]+)?(\\[(?:\\S+(?:,\\s*\\S+)*)?])?,?)?",
    ),
    @lib.GrammarRule::simple("(/\\*)"),
    @lib.GrammarRule::simple("(\\*/)"),
    @lib.GrammarRule::simple("(//)"),
    @lib.GrammarRule::simple("\\n|$"),
    @lib.GrammarRule::simple(
      "(?<=\\bconst\\b)\\s*\\b([.\\w]+(?:,\\s*[.\\w]+)*)\\s*((?:(?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+(?:\\([^)]+\\))?)?(?![]*\\[]+{0,1}\\b(?:struct|func|map)\\b)(?:[]*.\\[\\w]+(?:,\\s*[]*.\\[\\w]+)*)?\\s*=?)?",
    ),
    @lib.GrammarRule::simple("(?<=\\bconst\\b)\\s*(\\()"),
    @lib.GrammarRule::simple(
      "^\\s*\\b([.\\w]+(?:,\\s*[.\\w]+)*)\\s*((?:(?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+(?:\\([^)]+\\))?)?(?![]*\\[]+{0,1}\\b(?:struct|func|map)\\b)(?:[]*.\\[\\w]+(?:,\\s*[]*.\\[\\w]+)*)?\\s*=?)?",
    ),
    @lib.GrammarRule::simple(","),
    @lib.GrammarRule::simple("\\.(?!\\.\\.)"),
    @lib.GrammarRule::simple(":(?!=)"),
    @lib.GrammarRule::simple(
      "(?<!\\w)(\\([]*\\[]+{0,1}[.\\w]+(?:\\[(?:[]*.\\[{}\\w]+(?:,\\s*[]*.\\[{}\\w]+)*)?])?\\))(?=\\()",
    ),
    @lib.GrammarRule::simple(
      "^\\b(func)\\b\\s*(\\([^)]+\\)\\s*)?(?:(\\w+)(?=[(\\[]))?",
    ),
    @lib.GrammarRule::simple(
      "(?<=\\))\\s*((?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}(?![]*\\[]+{0,1}\\b(?:struct|interface)\\b)[-\\]*.\\[\\w]+)?\\s*(?=\\{)",
    ),
    @lib.GrammarRule::simple(
      "(\\w+\\s+)?([*.\\w]+(?:\\[(?:[*.\\w]+(?:,\\s+)?)+{0,1}])?)",
    ),
    @lib.GrammarRule::simple("\\d\\w*"),
    @lib.GrammarRule::simple("([*.\\w]+)?(\\[)"),
    @lib.GrammarRule::simple(
      "(?<=\\))\\s*((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[-\\]*.<>\\[\\w]+\\s*(?:/[*/].*)?)$",
    ),
    @lib.GrammarRule::simple(
      "((?:\\b\\w+,\\s*)+{0,1}\\b\\w+)\\s+(?=(?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[]*\\[]+{0,1}\\b(?:struct|interface)\\b\\s*\\{)",
    ),
    @lib.GrammarRule::simple(
      "(?:(?<=\\()|^\\s*)((?:\\b\\w+,\\s*)+(?:/[*/].*)?)$",
    ),
    @lib.GrammarRule::simple(
      "((?:\\b\\w+,\\s*)+{0,1}\\b\\w+)\\s+((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}(?:[]*.\\[\\w]+{0,1}(?:\\bfunc\\b\\([^)]+{0,1}\\)(?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}\\s*)+(?:[]*.\\[\\w]+|\\([^)]+{0,1}\\))?|(?:[]*\\[]+{0,1}[*.\\w]+(?:\\[[^]]+])?[*.\\w]+{0,1})+))",
    ),
    @lib.GrammarRule::simple("([.\\w]+)"),
    @lib.GrammarRule::simple("\\b(func)\\b(?=\\()"),
    @lib.GrammarRule::simple(
      "(?<=\\))(\\s*(?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+)?(\\s*(?:[]*\\[]+{0,1}[*.\\w]+)?(?:\\[(?:[*.\\w]+{0,1}(?:\\[[^]]+{0,1}])?(?:,\\s+)?)+]|\\([^)]+{0,1}\\))?[*.\\w]+{0,1}\\s*(?=\\{)|\\s*(?:[]*\\[]+{0,1}(?!\\bfunc\\b)[*.\\w]+(?:\\[(?:[*.\\w]+{0,1}(?:\\[[^]]+{0,1}])?(?:,\\s+)?)+])?[*.\\w]+{0,1}|\\([^)]+{0,1}\\)))?",
    ),
    @lib.GrammarRule::simple(
      "\\b(func)\\b(\\([^/]*?\\)\\s+\\([^/]*?\\))\\s+(?=\\{)",
    ),
    @lib.GrammarRule::simple(
      "((?:\\b\\w+,\\s*)+{0,1}\\b\\w+)\\s+((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}(?:[]*.\\[\\w]+{0,1}(?:\\bfunc\\b\\([^)]+{0,1}\\)(?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}\\s*)+(?:[*.\\w]+|\\([^)]+{0,1}\\))?|(?:(?:[*.~\\w]+|\\[(?:[*.\\w]+{0,1}(?:\\[[^]]+{0,1}])?(?:,\\s+)?)+])[*.\\w]+{0,1})+))",
    ),
    @lib.GrammarRule::simple("\\b([.\\w]+)"),
    @lib.GrammarRule::simple("([*.\\w]+)(\\[[^]]+{0,1}])"),
    @lib.GrammarRule::simple("(?<=^\\bfield\\b)\\s+([*.\\w]+)\\s+([\\s\\S]+)"),
    @lib.GrammarRule::simple("\\binvalid\\b\\s+\\btype\\b"),
    @lib.GrammarRule::simple("(?<=^\\breturns\\b)\\s+([\\s\\S]+)"),
    @lib.GrammarRule::simple("\\b(import)\\s+"),
    @lib.GrammarRule::simple("(?!\\G)"),
    @lib.GrammarRule::simple("(\\s*[.\\w]+)?\\s*((\")([^\"]*)(\"))"),
    @lib.GrammarRule::simple("\\b(interface)\\b\\s*(\\{)"),
    @lib.GrammarRule::simple(
      "\\b(break|case|continue|default|defer|else|fallthrough|for|go|goto|if|range|return|select|switch)\\b",
    ),
    @lib.GrammarRule::simple("\\bchan\\b"),
    @lib.GrammarRule::simple("\\bconst\\b"),
    @lib.GrammarRule::simple("\\bvar\\b"),
    @lib.GrammarRule::simple("\\bfunc\\b"),
    @lib.GrammarRule::simple("\\binterface\\b"),
    @lib.GrammarRule::simple("\\bmap\\b"),
    @lib.GrammarRule::simple("\\bstruct\\b"),
    @lib.GrammarRule::simple("\\bimport\\b"),
    @lib.GrammarRule::simple("\\btype\\b"),
    @lib.GrammarRule::simple(
      "^(\\s*\\w+:\\s*|\\s*\\b(?:break|goto|continue)\\b\\s+\\w+(?:\\s*/[*/]\\s*.*)?)$",
    ),
    @lib.GrammarRule::simple("\\b(?:(true|false)|(nil)|(iota))\\b"),
    @lib.GrammarRule::simple("\\b(map)\\b(\\[)"),
    @lib.GrammarRule::simple(
      "(])((?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}(?![]*\\[]+{0,1}\\b(?:func|struct|map)\\b)[]*\\[]+{0,1}[.\\w]+(?:\\[(?:[]*.\\[{}\\w]+(?:,\\s*[]*.\\[{}\\w]+)*)?])?)?",
    ),
    @lib.GrammarRule::simple("\\b(type)\\b\\s*(\\()"),
    @lib.GrammarRule::simple(
      "(?<!\\w)\\.?\\d(?:[.0-9A-Z_a-z]|(?<=[EPep])[-+])*",
    ),
    @lib.GrammarRule::simple("(?=.)"),
    @lib.GrammarRule::simple("(?<=\\h)_(?=\\h)"),
    @lib.GrammarRule::simple(
      "\\G(?:(?:(?:(?=[.0-9])(?!0[BOXbox])([0-9](?:[0-9]|((?<=\\h)_(?=\\h)))*)(i(?!\\w))?(?:\\n|$)|(0[Bb])_?([01](?:[01]|((?<=\\h)_(?=\\h)))*)(i(?!\\w))?(?:\\n|$))|(0[Oo]?)_?((?:[0-7]|((?<=\\h)_(?=\\h)))+)(i(?!\\w))?(?:\\n|$))|(0[Xx])_?(\\h(?:\\h|((?<=\\h)_(?=\\h)))*)(i(?!\\w))?(?:\\n|$))",
    ),
    @lib.GrammarRule::simple("(?:[.0-9A-Z_a-z]|(?<=[EPep])[-+])+"),
    @lib.GrammarRule::simple("(?<!\\w)[\\&*]+(?!\\d)(?=[]\\[\\w]|<-)"),
    @lib.GrammarRule::simple("<-"),
    @lib.GrammarRule::simple("--"),
    @lib.GrammarRule::simple("\\+\\+"),
    @lib.GrammarRule::simple("(==|!=|<=|>=|<(?!<)|>(?!>))"),
    @lib.GrammarRule::simple("(&&|\\|\\||!)"),
    @lib.GrammarRule::simple("((?:|[-%*+/:^|]|<<|>>|&\\^?)=)"),
    @lib.GrammarRule::simple("([-%*+/])"),
    @lib.GrammarRule::simple("(&(?!\\^)|[\\^|]|&\\^|<<|>>|~)"),
    @lib.GrammarRule::simple("\\.\\.\\."),
    @lib.GrammarRule::simple(
      "\\b(?!(?:struct|interface)\\b)([.\\w]+)(?<brackets>\\[(?:[^]\\[]|\\g<brackets>)*])?(?=\\{)",
    ),
    @lib.GrammarRule::simple("\\b(package)\\s+"),
    @lib.GrammarRule::simple("\\b([.\\w]+:(?!=))"),
    @lib.GrammarRule::simple("`"),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple(
      "\\G(\\\\([0-7]{3}|[\"'\\\\abfnrtv]|x\\h{2}|u\\h{4}|U\\h{8})|.)(?=')",
    ),
    @lib.GrammarRule::simple("[^']+"),
    @lib.GrammarRule::simple(
      "^\\s*\\b(type)\\b\\s*([*.\\w]+)\\s+(?!(?:=\\s*)?[]*\\[]+{0,1}\\b(?:struct|interface)\\b)([\\s\\S]+)",
    ),
    @lib.GrammarRule::simple("(?:^|\\s+)\\b(type)\\b\\s*([*.\\w]+)(?=\\[)"),
    @lib.GrammarRule::simple(
      "(?<=])(\\s+(?:=\\s*)?(?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}(?![]*\\[]+{0,1}\\b(?:struct|interface|func)\\b)[-\\]*.\\[\\w]+(?:,\\s*[]*.\\[\\w]+)*)?",
    ),
    @lib.GrammarRule::simple(
      "(?<=\\w\\[)((?:\\b[-%\\&*+./<>|\\w]+:|:\\b[-%\\&*+./<>|\\w]+)(?:\\b[-%\\&*+./<>|\\w]+)?(?::\\b[-%\\&*+./<>|\\w]+)?)(?=])",
    ),
    @lib.GrammarRule::simple("\\bbool\\b"),
    @lib.GrammarRule::simple("\\bbyte\\b"),
    @lib.GrammarRule::simple("\\berror\\b"),
    @lib.GrammarRule::simple(
      "\\b(complex(64|128)|float(32|64)|u?int(8|16|32|64)?)\\b",
    ),
    @lib.GrammarRule::simple("\\brune\\b"),
    @lib.GrammarRule::simple("\\bstring\\b"),
    @lib.GrammarRule::simple("\\buintptr\\b"),
    @lib.GrammarRule::simple("\\bany\\b"),
    @lib.GrammarRule::simple("\\bcomparable\\b"),
    @lib.GrammarRule::simple(
      "\\\\([0-7]{3}|[\"'\\\\abfnrtv]|x\\h{2}|u\\h{4}|U\\h{8})",
    ),
    @lib.GrammarRule::simple("\\\\[^\"'0-7Uabfnrtuvx]"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple(
      "%(\\[\\d+])?([- #+0]{0,2}((\\d+|\\*)?(\\.?(\\d+|\\*|(\\[\\d+])\\*?)?(\\[\\d+])?)?))?[%EFGTUXb-gopqstvwx]",
    ),
    @lib.GrammarRule::simple("^\\s*\\b(type)\\b\\s*([.\\w]+)"),
    @lib.GrammarRule::simple(
      "\\b(\\w+(?:,\\s*\\b\\w+)*(?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}\\s*[]*\\[]+{0,1})\\b(struct)\\b\\s*(\\{)",
    ),
    @lib.GrammarRule::simple(
      "\\b(\\w+(?:,\\s*\\b\\w+)*(?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}\\s*[]*\\[]+{0,1})\\b(interface)\\b\\s*(\\{)",
    ),
    @lib.GrammarRule::simple(
      "\\b(\\w+(?:,\\s*\\b\\w+)*(?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}\\s*[]*\\[]+{0,1})\\b(func)\\b\\s*(\\()",
    ),
    @lib.GrammarRule::simple("\\b(struct)\\b\\s*(\\{)"),
    @lib.GrammarRule::simple(
      "(?<=\\{)\\s*((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[]*.\\[\\w]+)\\s*(?=})",
    ),
    @lib.GrammarRule::simple(
      "(?<=\\{)\\s*((?:\\w+,\\s*)+{0,1}\\w+\\s+)((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[]*.\\[\\w]+)\\s*(?=})",
    ),
    @lib.GrammarRule::simple(
      "(?<=\\{)((?:\\s*(?:(?:\\w+,\\s*)+{0,1}\\w+\\s+)?(?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[^/\\s]+;?)+)\\s*(?=})",
    ),
    @lib.GrammarRule::simple(
      "((?:\\w+,\\s*)+{0,1}\\w+\\s+)?((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[^/\\s]+;?)",
    ),
    @lib.GrammarRule::simple(
      "((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[*.\\w]+\\s*)(?:(?=[\"/`])|$)",
    ),
    @lib.GrammarRule::simple("\\b(\\w+(?:\\s*,\\s*\\b\\w+)*)\\s*([^\"/`]+)"),
    @lib.GrammarRule::simple(
      "(?:((?<=\\.)\\b\\w+)|\\b(\\w+))(?<brackets>\\[(?:[^]\\[]|\\g<brackets>)*])?(?=\\()",
    ),
    @lib.GrammarRule::simple(
      "(?<=\\bswitch\\b)\\s*(\\w+\\s*:=)?\\s*([-\\]%\\&(-+./<>\\[|\\w]+)(\\.\\(\\btype\\b\\)\\s*)(\\{)",
    ),
    @lib.GrammarRule::simple(
      "^\\s*\\b(case)\\b\\s+([!*,.<=>\\w\\s]+)(:)(\\s*/[*/]\\s*.*)?$",
    ),
    @lib.GrammarRule::simple("\\bcase\\b"),
    @lib.GrammarRule::simple(":"),
    @lib.GrammarRule::simple(
      "^\\s*\\b(case)\\b\\s+([\\s\\S]+:\\s*(?:/[*/].*)?)$",
    ),
    @lib.GrammarRule::simple(
      "(?<=\\bswitch\\b)\\s*((?:[.\\w]+(?:\\s*[-!%\\&+,/:<=>|]+\\s*[.\\w]+)*\\s*[-!%\\&+,/:<=>|]+)?\\s*[-\\]%\\&(-+./<>\\[|\\w]+{0,1}\\s*(?:;\\s*[-\\]%\\&(-+./<>\\[|\\w]+\\s*)?)(\\{)",
    ),
    @lib.GrammarRule::simple("\\[](\\s+)"),
    @lib.GrammarRule::simple("\\b0[0-7]*[89]\\d*\\b"),
    @lib.GrammarRule::simple(";"),
    @lib.GrammarRule::simple(
      "(?<=\\.\\()(?:\\b(type)\\b|((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[]*\\[]+{0,1}[.\\w]+(?:\\[(?:[]*.\\[{}\\w]+(?:,\\s*[]*.\\[{}\\w]+)*)?])?))(?=\\))",
    ),
    @lib.GrammarRule::simple(
      "(?<=\\bvar\\b)\\s*\\b([.\\w]+(?:,\\s*[.\\w]+)*)\\s*((?:(?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+(?:\\([^)]+\\))?)?(?![]*\\[]+{0,1}\\b(?:struct|func|map)\\b)(?:[]*.\\[\\w]+(?:,\\s*[]*.\\[\\w]+)*)?\\s*=?)?",
    ),
    @lib.GrammarRule::simple("(?<=\\bvar\\b)\\s*(\\()"),
    @lib.GrammarRule::simple("\\b\\w+(?:,\\s*\\w+)*(?=\\s*:=)"),
    @lib.GrammarRule::simple("\\b[*.\\w]+(?:,\\s*[*.\\w]+)*(?=\\s*=(?!=))"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "(?<=\\brange\\b|;|\\bif\\b|\\bfor\\b|[<>]|<=|>=|==|!=|\\w[-%*+/]|\\w[-%*+/]=|\\|\\||&&)\\s*((?![]\\[]+)[-\\]!%*+./:<=>\\[_[:alnum:]]+)\\s*(?=\\{)",
    "\\[", "]", "\\w+", "\\{", "}", "\\(", "\\)", "\\b(append|cap|close|complex|copy|delete|imag|len|panic|print|println|real|recover|min|max|clear)\\b(?=\\()",
    "\\b(new)\\b(\\()", "\\b(make)\\b(\\()((?:(?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+(?:\\([^)]+\\))?)?[]*\\[]+{0,1}(?:(?!\\bmap\\b)[.\\w]+)?(\\[(?:\\S+(?:,\\s*\\S+)*)?])?,?)?",
    "(/\\*)", "(\\*/)", "(//)", "\\n|$", "(?<=\\bconst\\b)\\s*\\b([.\\w]+(?:,\\s*[.\\w]+)*)\\s*((?:(?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+(?:\\([^)]+\\))?)?(?![]*\\[]+{0,1}\\b(?:struct|func|map)\\b)(?:[]*.\\[\\w]+(?:,\\s*[]*.\\[\\w]+)*)?\\s*=?)?",
    "(?<=\\bconst\\b)\\s*(\\()", "^\\s*\\b([.\\w]+(?:,\\s*[.\\w]+)*)\\s*((?:(?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+(?:\\([^)]+\\))?)?(?![]*\\[]+{0,1}\\b(?:struct|func|map)\\b)(?:[]*.\\[\\w]+(?:,\\s*[]*.\\[\\w]+)*)?\\s*=?)?",
    ",", "\\.(?!\\.\\.)", ":(?!=)", "(?<!\\w)(\\([]*\\[]+{0,1}[.\\w]+(?:\\[(?:[]*.\\[{}\\w]+(?:,\\s*[]*.\\[{}\\w]+)*)?])?\\))(?=\\()",
    "^\\b(func)\\b\\s*(\\([^)]+\\)\\s*)?(?:(\\w+)(?=[(\\[]))?", "(?<=\\))\\s*((?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}(?![]*\\[]+{0,1}\\b(?:struct|interface)\\b)[-\\]*.\\[\\w]+)?\\s*(?=\\{)",
    "(\\w+\\s+)?([*.\\w]+(?:\\[(?:[*.\\w]+(?:,\\s+)?)+{0,1}])?)", "\\d\\w*", "([*.\\w]+)?(\\[)",
    "(?<=\\))\\s*((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[-\\]*.<>\\[\\w]+\\s*(?:/[*/].*)?)$",
    "((?:\\b\\w+,\\s*)+{0,1}\\b\\w+)\\s+(?=(?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[]*\\[]+{0,1}\\b(?:struct|interface)\\b\\s*\\{)",
    "(?:(?<=\\()|^\\s*)((?:\\b\\w+,\\s*)+(?:/[*/].*)?)$", "((?:\\b\\w+,\\s*)+{0,1}\\b\\w+)\\s+((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}(?:[]*.\\[\\w]+{0,1}(?:\\bfunc\\b\\([^)]+{0,1}\\)(?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}\\s*)+(?:[]*.\\[\\w]+|\\([^)]+{0,1}\\))?|(?:[]*\\[]+{0,1}[*.\\w]+(?:\\[[^]]+])?[*.\\w]+{0,1})+))",
    "([.\\w]+)", "\\b(func)\\b(?=\\()", "(?<=\\))(\\s*(?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+)?(\\s*(?:[]*\\[]+{0,1}[*.\\w]+)?(?:\\[(?:[*.\\w]+{0,1}(?:\\[[^]]+{0,1}])?(?:,\\s+)?)+]|\\([^)]+{0,1}\\))?[*.\\w]+{0,1}\\s*(?=\\{)|\\s*(?:[]*\\[]+{0,1}(?!\\bfunc\\b)[*.\\w]+(?:\\[(?:[*.\\w]+{0,1}(?:\\[[^]]+{0,1}])?(?:,\\s+)?)+])?[*.\\w]+{0,1}|\\([^)]+{0,1}\\)))?",
    "\\b(func)\\b(\\([^/]*?\\)\\s+\\([^/]*?\\))\\s+(?=\\{)", "((?:\\b\\w+,\\s*)+{0,1}\\b\\w+)\\s+((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}(?:[]*.\\[\\w]+{0,1}(?:\\bfunc\\b\\([^)]+{0,1}\\)(?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}\\s*)+(?:[*.\\w]+|\\([^)]+{0,1}\\))?|(?:(?:[*.~\\w]+|\\[(?:[*.\\w]+{0,1}(?:\\[[^]]+{0,1}])?(?:,\\s+)?)+])[*.\\w]+{0,1})+))",
    "\\b([.\\w]+)", "([*.\\w]+)(\\[[^]]+{0,1}])", "(?<=^\\bfield\\b)\\s+([*.\\w]+)\\s+([\\s\\S]+)",
    "\\binvalid\\b\\s+\\btype\\b", "(?<=^\\breturns\\b)\\s+([\\s\\S]+)", "\\b(import)\\s+",
    "(?!\\G)", "(\\s*[.\\w]+)?\\s*((\")([^\"]*)(\"))", "\\b(interface)\\b\\s*(\\{)",
    "\\b(break|case|continue|default|defer|else|fallthrough|for|go|goto|if|range|return|select|switch)\\b",
    "\\bchan\\b", "\\bconst\\b", "\\bvar\\b", "\\bfunc\\b", "\\binterface\\b", "\\bmap\\b",
    "\\bstruct\\b", "\\bimport\\b", "\\btype\\b", "^(\\s*\\w+:\\s*|\\s*\\b(?:break|goto|continue)\\b\\s+\\w+(?:\\s*/[*/]\\s*.*)?)$",
    "\\b(?:(true|false)|(nil)|(iota))\\b", "\\b(map)\\b(\\[)", "(])((?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}(?![]*\\[]+{0,1}\\b(?:func|struct|map)\\b)[]*\\[]+{0,1}[.\\w]+(?:\\[(?:[]*.\\[{}\\w]+(?:,\\s*[]*.\\[{}\\w]+)*)?])?)?",
    "\\b(type)\\b\\s*(\\()", "(?<!\\w)\\.?\\d(?:[.0-9A-Z_a-z]|(?<=[EPep])[-+])*",
    "(?=.)", "(?<=\\h)_(?=\\h)", "\\G(?:(?:(?:(?=[.0-9])(?!0[BOXbox])([0-9](?:[0-9]|((?<=\\h)_(?=\\h)))*)(i(?!\\w))?(?:\\n|$)|(0[Bb])_?([01](?:[01]|((?<=\\h)_(?=\\h)))*)(i(?!\\w))?(?:\\n|$))|(0[Oo]?)_?((?:[0-7]|((?<=\\h)_(?=\\h)))+)(i(?!\\w))?(?:\\n|$))|(0[Xx])_?(\\h(?:\\h|((?<=\\h)_(?=\\h)))*)(i(?!\\w))?(?:\\n|$))",
    "(?:[.0-9A-Z_a-z]|(?<=[EPep])[-+])+", "(?<!\\w)[\\&*]+(?!\\d)(?=[]\\[\\w]|<-)",
    "<-", "--", "\\+\\+", "(==|!=|<=|>=|<(?!<)|>(?!>))", "(&&|\\|\\||!)", "((?:|[-%*+/:^|]|<<|>>|&\\^?)=)",
    "([-%*+/])", "(&(?!\\^)|[\\^|]|&\\^|<<|>>|~)", "\\.\\.\\.", "\\b(?!(?:struct|interface)\\b)([.\\w]+)(?<brackets>\\[(?:[^]\\[]|\\g<brackets>)*])?(?=\\{)",
    "\\b(package)\\s+", "\\b([.\\w]+:(?!=))", "`", "'", "\\G(\\\\([0-7]{3}|[\"'\\\\abfnrtv]|x\\h{2}|u\\h{4}|U\\h{8})|.)(?=')",
    "[^']+", "^\\s*\\b(type)\\b\\s*([*.\\w]+)\\s+(?!(?:=\\s*)?[]*\\[]+{0,1}\\b(?:struct|interface)\\b)([\\s\\S]+)",
    "(?:^|\\s+)\\b(type)\\b\\s*([*.\\w]+)(?=\\[)", "(?<=])(\\s+(?:=\\s*)?(?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}(?![]*\\[]+{0,1}\\b(?:struct|interface|func)\\b)[-\\]*.\\[\\w]+(?:,\\s*[]*.\\[\\w]+)*)?",
    "(?<=\\w\\[)((?:\\b[-%\\&*+./<>|\\w]+:|:\\b[-%\\&*+./<>|\\w]+)(?:\\b[-%\\&*+./<>|\\w]+)?(?::\\b[-%\\&*+./<>|\\w]+)?)(?=])",
    "\\bbool\\b", "\\bbyte\\b", "\\berror\\b", "\\b(complex(64|128)|float(32|64)|u?int(8|16|32|64)?)\\b",
    "\\brune\\b", "\\bstring\\b", "\\buintptr\\b", "\\bany\\b", "\\bcomparable\\b",
    "\\\\([0-7]{3}|[\"'\\\\abfnrtv]|x\\h{2}|u\\h{4}|U\\h{8})", "\\\\[^\"'0-7Uabfnrtuvx]",
    "\"", "%(\\[\\d+])?([- #+0]{0,2}((\\d+|\\*)?(\\.?(\\d+|\\*|(\\[\\d+])\\*?)?(\\[\\d+])?)?))?[%EFGTUXb-gopqstvwx]",
    "^\\s*\\b(type)\\b\\s*([.\\w]+)", "\\b(\\w+(?:,\\s*\\b\\w+)*(?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}\\s*[]*\\[]+{0,1})\\b(struct)\\b\\s*(\\{)",
    "\\b(\\w+(?:,\\s*\\b\\w+)*(?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}\\s*[]*\\[]+{0,1})\\b(interface)\\b\\s*(\\{)",
    "\\b(\\w+(?:,\\s*\\b\\w+)*(?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}\\s*[]*\\[]+{0,1})\\b(func)\\b\\s*(\\()",
    "\\b(struct)\\b\\s*(\\{)", "(?<=\\{)\\s*((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[]*.\\[\\w]+)\\s*(?=})",
    "(?<=\\{)\\s*((?:\\w+,\\s*)+{0,1}\\w+\\s+)((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[]*.\\[\\w]+)\\s*(?=})",
    "(?<=\\{)((?:\\s*(?:(?:\\w+,\\s*)+{0,1}\\w+\\s+)?(?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[^/\\s]+;?)+)\\s*(?=})",
    "((?:\\w+,\\s*)+{0,1}\\w+\\s+)?((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[^/\\s]+;?)",
    "((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[*.\\w]+\\s*)(?:(?=[\"/`])|$)",
    "\\b(\\w+(?:\\s*,\\s*\\b\\w+)*)\\s*([^\"/`]+)", "(?:((?<=\\.)\\b\\w+)|\\b(\\w+))(?<brackets>\\[(?:[^]\\[]|\\g<brackets>)*])?(?=\\()",
    "(?<=\\bswitch\\b)\\s*(\\w+\\s*:=)?\\s*([-\\]%\\&(-+./<>\\[|\\w]+)(\\.\\(\\btype\\b\\)\\s*)(\\{)",
    "^\\s*\\b(case)\\b\\s+([!*,.<=>\\w\\s]+)(:)(\\s*/[*/]\\s*.*)?$", "\\bcase\\b",
    ":", "^\\s*\\b(case)\\b\\s+([\\s\\S]+:\\s*(?:/[*/].*)?)$", "(?<=\\bswitch\\b)\\s*((?:[.\\w]+(?:\\s*[-!%\\&+,/:<=>|]+\\s*[.\\w]+)*\\s*[-!%\\&+,/:<=>|]+)?\\s*[-\\]%\\&(-+./<>\\[|\\w]+{0,1}\\s*(?:;\\s*[-\\]%\\&(-+./<>\\[|\\w]+\\s*)?)(\\{)",
    "\\[](\\s+)", "\\b0[0-7]*[89]\\d*\\b", ";", "(?<=\\.\\()(?:\\b(type)\\b|((?:\\s*[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+{0,1}[]*\\[]+{0,1}[.\\w]+(?:\\[(?:[]*.\\[{}\\w]+(?:,\\s*[]*.\\[{}\\w]+)*)?])?))(?=\\))",
    "(?<=\\bvar\\b)\\s*\\b([.\\w]+(?:,\\s*[.\\w]+)*)\\s*((?:(?:[]*\\[]+{0,1}(?:<-\\s*)?\\bchan\\b(?:\\s*<-)?\\s*)+(?:\\([^)]+\\))?)?(?![]*\\[]+{0,1}\\b(?:struct|func|map)\\b)(?:[]*.\\[\\w]+(?:,\\s*[]*.\\[\\w]+)*)?\\s*=?)?",
    "(?<=\\bvar\\b)\\s*(\\()", "\\b\\w+(?:,\\s*\\w+)*(?=\\s*:=)", "\\b[*.\\w]+(?:,\\s*[*.\\w]+)*(?=\\s*=(?!=))",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  125
}
