///| Auto-generated grammar module for php
///  Generated from php.tmLanguage.json

///|
/// Get the php grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.php",
    name="php",
    file_types=[],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple(
      "(?i)(?:^|(?<=<\\?php))\\s*(namespace)\\s+([0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)(?=\\s*;)",
    ),
    @lib.GrammarRule::simple("\\\\"),
    @lib.GrammarRule::simple("(?i)(?:^|(?<=<\\?php))\\s*(namespace)\\s+"),
    @lib.GrammarRule::simple("(?<=})|(?=\\?>)"),
    @lib.GrammarRule::simple("(?i)[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+"),
    @lib.GrammarRule::simple("\\{"),
    @lib.GrammarRule::simple("}|(?=\\?>)"),
    @lib.GrammarRule::simple("\\S+"),
    @lib.GrammarRule::simple("\\s+(?=use\\b)"),
    @lib.GrammarRule::simple("(?i)\\buse\\b"),
    @lib.GrammarRule::simple("(?<=})|(?=;)|(?=\\?>)"),
    @lib.GrammarRule::simple("\\b(const|function)\\b"),
    @lib.GrammarRule::simple("}"),
    @lib.GrammarRule::simple(
      "(?i)\\b(as)\\s+(final|abstract|public|private|protected|static)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(as)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    ),
    @lib.GrammarRule::simple(
      "^(?:final|abstract|public|private|protected|static)$",
    ),
    @lib.GrammarRule::simple(".+"),
    @lib.GrammarRule::simple(
      "(?i)\\b(insteadof)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    ),
    @lib.GrammarRule::simple(";"),
    @lib.GrammarRule::simple(
      "(?i)\\b(trait)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    ),
    @lib.GrammarRule::simple("(?=}|\\?>)"),
    @lib.GrammarRule::simple(
      "(?i)\\b(interface)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(enum)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?:\\s*(:)\\s*(int|string)\\b)?",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(case)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(?:((?:(?:final|abstract|readonly)\\s+)*)(class)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)|(new)\\b\\s*(#\\[.*])?\\s*(?:(readonly)\\s+)?\\b(class)\\b)",
    ),
    @lib.GrammarRule::simple("final|abstract"),
    @lib.GrammarRule::simple("readonly"),
    @lib.GrammarRule::simple("(?<=class)\\s*(\\()"),
    @lib.GrammarRule::simple("\\)|(?=\\?>)"),
    @lib.GrammarRule::simple("\\s*\\b(yield\\s+from)\\b"),
    @lib.GrammarRule::simple(
      "\\b(break|case|continue|declare|default|die|do|else(if)?|end(declare|for(each)?|if|switch|while)|exit|for(each)?|if|return|switch|use|while|yield)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b((?:require|include)(?:_once)?)(\\s+|(?=\\())",
    ),
    @lib.GrammarRule::simple("(?=[;\\s]|$|\\?>)"),
    @lib.GrammarRule::simple("\\b(catch)\\s*(\\()"),
    @lib.GrammarRule::simple("\\)"),
    @lib.GrammarRule::simple(
      "(?i)([0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*\\|\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)*)\\s*((\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?",
    ),
    @lib.GrammarRule::simple("\\|"),
    @lib.GrammarRule::simple("(?i)(?=[\\\\_a-z\\x7F-\\x{10FFFF}])"),
    @lib.GrammarRule::simple(
      "(?i)([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?![0-9\\\\_a-z\\x7F-\\x{10FFFF}])",
    ),
    @lib.GrammarRule::simple("\\b(catch|try|throw|exception|finally)\\b"),
    @lib.GrammarRule::simple("(?i)\\b(function)\\s*(?=&?\\s*\\()"),
    @lib.GrammarRule::simple("(?=\\s*\\{)"),
    @lib.GrammarRule::simple("(&)?\\s*(\\()"),
    @lib.GrammarRule::simple("(?i)(use)\\s*(\\()"),
    @lib.GrammarRule::simple(","),
    @lib.GrammarRule::simple(
      "(?i)((?:(&)\\s*)?(\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(?=[),])",
    ),
    @lib.GrammarRule::simple(
      "(?i)(:)\\s*((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)(?=\\s*(?:\\{|/[*/]|#|$))",
    ),
    @lib.GrammarRule::simple("(?i)\\b(fn)\\s*(?=&?\\s*\\()"),
    @lib.GrammarRule::simple("=>"),
    @lib.GrammarRule::simple("(?:(&)\\s*)?(\\()"),
    @lib.GrammarRule::simple(
      "(?i)(:)\\s*((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)(?=\\s*(?:=>|/[*/]|#|$))",
    ),
    @lib.GrammarRule::simple(
      "((?:(?:final|abstract|public|private|protected)\\s+)*)(function)\\s+(__construct)\\s*(\\()",
    ),
    @lib.GrammarRule::simple(
      "(?i)(\\))\\s*(:\\s*(?:\\?\\s*)?(?!\\s)[\\&()0-9\\\\_a-z|\\x7F-\\x{10FFFF}\\s]+(?<!\\s))?(?=\\s*(?:\\{|/[*/]|#|$|;))",
    ),
    @lib.GrammarRule::simple("final|abstract|public|private|protected"),
    @lib.GrammarRule::simple(
      "(?i)((?:(?:p(?:ublic|rivate|rotected)(?:\\(set\\))?|readonly)(?:\\s+|(?=\\?)))++)(?:((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)\\s+)?((?:(&)\\s*)?(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    ),
    @lib.GrammarRule::simple("(?=\\s*(?:[),]|/[*/]|#))"),
    @lib.GrammarRule::simple(
      "p(?:ublic|rivate|rotected)(?:\\(set\\))?|readonly",
    ),
    @lib.GrammarRule::simple("="),
    @lib.GrammarRule::simple(
      "((?:(?:final|abstract|public|private|protected|static)\\s+)*)(function)\\s+(?i:(__(?:call|construct|debugInfo|destruct|get|set|isset|unset|toString|clone|set_state|sleep|wakeup|autoload|invoke|callStatic|serialize|unserialize))|(&)?\\s*([A-Z_a-z\\x7F-\\x{10FFFF}][0-9A-Z_a-z\\x7F-\\x{10FFFF}]*))\\s*(\\()",
    ),
    @lib.GrammarRule::simple(
      "(?i)(\\))(?:\\s*(:)\\s*((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+))?(?=\\s*(?:\\{|/[*/]|#|$|;))",
    ),
    @lib.GrammarRule::simple("final|abstract|public|private|protected|static"),
    @lib.GrammarRule::simple("\\b(static)\\b"),
    @lib.GrammarRule::simple("\\b(never)\\b"),
    @lib.GrammarRule::simple(
      "(?i)((?:(?:p(?:ublic|rivate|rotected)(?:\\(set\\))?|static|readonly)(?:\\s+|(?=\\?)))++)((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)?\\s+((\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    ),
    @lib.GrammarRule::simple(
      "p(?:ublic|rivate|rotected)(?:\\(set\\))?|static|readonly",
    ),
    @lib.GrammarRule::simple("(array)(\\()(\\))"),
    @lib.GrammarRule::simple("(array)\\s*(\\()"),
    @lib.GrammarRule::simple(
      "(?i)(\\()\\s*(array|real|double|float|int(?:eger)?|bool(?:ean)?|string|object|binary|unset)\\s*(\\))",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(array|real|double|float|int(eger)?|bool(ean)?|string|class|var|function|interface|trait|parent|self|object|mixed)\\b",
    ),
    @lib.GrammarRule::simple("(?i)\\bconst\\b"),
    @lib.GrammarRule::simple(
      "(?i)\\b(global|abstract|final|private|protected|public|static)\\b",
    ),
    @lib.GrammarRule::simple(":"),
    @lib.GrammarRule::simple("(?i)\\bclone\\b"),
    @lib.GrammarRule::simple("\\.\\.\\."),
    @lib.GrammarRule::simple("\\.=?"),
    @lib.GrammarRule::simple("(?i)(=)(&)|(&)(?=[$_a-z])"),
    @lib.GrammarRule::simple("@"),
    @lib.GrammarRule::simple("===?|!==?|<>"),
    @lib.GrammarRule::simple("(?:|[-+]|\\*\\*?|[%\\&/^|]|<<|>>|\\?\\?)="),
    @lib.GrammarRule::simple("<=>?|>=|[<>]"),
    @lib.GrammarRule::simple("--|\\+\\+"),
    @lib.GrammarRule::simple("[-+]|\\*\\*?|[%/]"),
    @lib.GrammarRule::simple("(?i)(!|&&|\\|\\|)|\\b(and|or|xor|as)\\b"),
    @lib.GrammarRule::simple("<<|>>|[\\&^|~]"),
    @lib.GrammarRule::simple("(?i)\\b(instanceof)\\s+(?=[$\\\\_a-z])"),
    @lib.GrammarRule::simple("(?i)(?=[^$0-9\\\\_a-z\\x7F-\\x{10FFFF}])"),
    @lib.GrammarRule::simple(
      "(?i)(goto)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    ),
    @lib.GrammarRule::simple(
      "(?i)^\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*(?<!default|else))\\s*:(?!:)",
    ),
    @lib.GrammarRule::simple("\\["),
    @lib.GrammarRule::simple("]|(?=\\?>)"),
    @lib.GrammarRule::simple("\\("),
    @lib.GrammarRule::simple("#\\["),
    @lib.GrammarRule::simple("]"),
    @lib.GrammarRule::simple("([0-9A-Z\\\\_a-z\\x7F-\\x{10FFFF}]+)\\s*(\\()"),
    @lib.GrammarRule::simple(
      "(?i)(?=\\\\?[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*\\\\)",
    ),
    @lib.GrammarRule::simple(
      "(?i)([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?(?![0-9\\\\_a-z\\x7F-\\x{10FFFF}])",
    ),
    @lib.GrammarRule::simple(
      "(?i)(\\\\)?\\b(Attribute|SensitiveParameter|AllowDynamicProperties|ReturnTypeWillChange|Override|Deprecated)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(const)\\s+(?:((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)\\s+)?([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    ),
    @lib.GrammarRule::simple("(?i)(extends)\\s+"),
    @lib.GrammarRule::simple("(?i)(?=[^0-9A-Z\\\\_a-z\\x7F-\\x{10FFFF}])"),
    @lib.GrammarRule::simple("(?i)(implements)\\s+"),
    @lib.GrammarRule::simple("(?i)(?=\\{)"),
    @lib.GrammarRule::simple("/\\*\\*(?=\\s)"),
    @lib.GrammarRule::simple("\\*/"),
    @lib.GrammarRule::simple("/\\*"),
    @lib.GrammarRule::simple("(^\\s+)?(?=//)"),
    @lib.GrammarRule::simple("(?!\\G)"),
    @lib.GrammarRule::simple("//"),
    @lib.GrammarRule::simple("\\n|(?=\\?>)"),
    @lib.GrammarRule::simple("(^\\s+)?(?=#)(?!#\\[)"),
    @lib.GrammarRule::simple("#"),
    @lib.GrammarRule::simple(
      "(?i)\\b(TRUE|FALSE|NULL|__(FILE|DIR|FUNCTION|CLASS|METHOD|LINE|NAMESPACE)__|ON|OFF|YES|NO|NL|BR|TAB)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*",
    ),
    @lib.GrammarRule::simple(
      "(\\\\?(?<![0-9A-Z_a-z\\x7F-\\x{10FFFF}])[A-Z_a-z\\x7F-\\x{10FFFF}][0-9A-Z_a-z\\x7F-\\x{10FFFF}]*(?:\\\\[A-Z_a-z\\x7F-\\x{10FFFF}][0-9A-Z_a-z\\x7F-\\x{10FFFF}]*)+)\\s*(\\()",
    ),
    @lib.GrammarRule::simple(
      "(\\\\)?(?<![0-9A-Z_a-z\\x7F-\\x{10FFFF}])([A-Z_a-z\\x7F-\\x{10FFFF}][0-9A-Z_a-z\\x7F-\\x{10FFFF}]*)\\s*(\\()",
    ),
    @lib.GrammarRule::simple("(?i)\\b(print|echo)\\b"),
    @lib.GrammarRule::simple(
      "(?i)(?:((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)\\s+)?((?:(&)\\s*)?(\\.\\.\\.)(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?=\\s*(?:[),]|/[*/]|#|$))",
    ),
    @lib.GrammarRule::simple(
      "(?i)((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)\\s+((?:(&)\\s*)?(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    ),
    @lib.GrammarRule::simple(
      "(?i)((?:(&)\\s*)?(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?=\\s*(?:[),]|/[*/]|#|$))",
    ),
    @lib.GrammarRule::simple(
      "(?i)((?:(&)\\s*)?(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(=)\\s*",
    ),
    @lib.GrammarRule::simple(
      "(?i)(?=<<<\\s*(\"?)([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(\\1)\\s*$)",
    ),
    @lib.GrammarRule::simple("(?=<<<\\s*'([A-Z_a-z]+[0-9A-Z_a-z]*)'\\s*$)"),
    @lib.GrammarRule::simple("(<<<)\\s*(\"?)(HTML)(\\2)(\\s*)$"),
    @lib.GrammarRule::simple("^\\s*(\\3)(?![0-9A-Z_a-z\\x7F-\\x{10FFFF}])"),
    @lib.GrammarRule::simple("(<<<)\\s*(\"?)(XML)(\\2)(\\s*)$"),
    @lib.GrammarRule::simple("(<<<)\\s*(\"?)([DS]QL)(\\2)(\\s*)$"),
    @lib.GrammarRule::simple("(<<<)\\s*(\"?)(J(?:AVASCRIPT|S))(\\2)(\\s*)$"),
    @lib.GrammarRule::simple("(<<<)\\s*(\"?)(JSON)(\\2)(\\s*)$"),
    @lib.GrammarRule::simple("(<<<)\\s*(\"?)(CSS)(\\2)(\\s*)$"),
    @lib.GrammarRule::simple("(<<<)\\s*(\"?)(REGEXP?)(\\2)(\\s*)$"),
    @lib.GrammarRule::simple("(\\\\){1,2}[]$.\\[^{}]"),
    @lib.GrammarRule::simple("(\\{)\\d+(,\\d+)?(})"),
    @lib.GrammarRule::simple("\\[(?:\\^?])?"),
    @lib.GrammarRule::simple("\\\\[]'\\[\\\\]"),
    @lib.GrammarRule::simple("[$*+^]"),
    @lib.GrammarRule::simple(
      "(?i)(?<=^|\\s)(#)\\s(?=[-\\t !,.0-9?_a-z\\x7F-\\x{10FFFF}[^\\x00-\\x7F]]*$)",
    ),
    @lib.GrammarRule::simple("$"),
    @lib.GrammarRule::simple("(<<<)\\s*(\"?)(BLADE)(\\2)(\\s*)$"),
    @lib.GrammarRule::simple(
      "(?i)(<<<)\\s*(\"?)([_a-z\\x7F-\\x{10FFFF}]+[0-9_a-z\\x7F-\\x{10FFFF}]*)(\\2)(\\s*)",
    ),
    @lib.GrammarRule::simple(
      "(?i)([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?(?=[^0-9\\\\_a-z\\x7F-\\x{10FFFF}])",
    ),
    @lib.GrammarRule::simple(
      "(?i)(new)\\s+(?!class\\b)([$0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)(?![(0-9\\\\_a-z\\x7F-\\x{10FFFF}])",
    ),
    @lib.GrammarRule::simple(
      "(?i)(parent|static|self)(?![0-9_a-z\\x7F-\\x{10FFFF}])",
    ),
    @lib.GrammarRule::simple(
      "(?i)(new)\\s+(?!class\\b)([$0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)\\s*(\\()",
    ),
    @lib.GrammarRule::simple("\\\\[0-7]{1,3}"),
    @lib.GrammarRule::simple("\\\\x\\h{1,2}"),
    @lib.GrammarRule::simple("\\\\u\\{\\h+}"),
    @lib.GrammarRule::simple("\\\\[$\\\\efnrtv]"),
    @lib.GrammarRule::simple("\\{(?=\\$.*?})"),
    @lib.GrammarRule::simple("\\\\\""),
    @lib.GrammarRule::simple(
      "(?i)((\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?=\\s*\\()",
    ),
    @lib.GrammarRule::simple("\\s+(?=match\\b)"),
    @lib.GrammarRule::simple("\\bmatch\\b"),
    @lib.GrammarRule::simple(
      "(?i)(?<=^|[(,])\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(:)(?!:)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(?:(namespace)|[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?(\\\\)",
    ),
    @lib.GrammarRule::simple("(?i)(?![0-9_a-z\\x7F-\\x{10FFFF}]*\\\\)"),
    @lib.GrammarRule::simple("(<<<)\\s*'(HTML)'(\\s*)$"),
    @lib.GrammarRule::simple("^\\s*(\\2)(?![0-9A-Z_a-z\\x7F-\\x{10FFFF}])"),
    @lib.GrammarRule::simple("(<<<)\\s*'(XML)'(\\s*)$"),
    @lib.GrammarRule::simple("(<<<)\\s*'([DS]QL)'(\\s*)$"),
    @lib.GrammarRule::simple("(<<<)\\s*'(J(?:AVASCRIPT|S))'(\\s*)$"),
    @lib.GrammarRule::simple("(<<<)\\s*'(JSON)'(\\s*)$"),
    @lib.GrammarRule::simple("(<<<)\\s*'(CSS)'(\\s*)$"),
    @lib.GrammarRule::simple("(<<<)\\s*'(REGEXP?)'(\\s*)$"),
    @lib.GrammarRule::simple("(<<<)\\s*'(BLADE)'(\\s*)$"),
    @lib.GrammarRule::simple(
      "(?i)(<<<)\\s*'([_a-z\\x7F-\\x{10FFFF}]+[0-9_a-z\\x7F-\\x{10FFFF}]*)'(\\s*)",
    ),
    @lib.GrammarRule::simple("\\?\\?"),
    @lib.GrammarRule::simple("0[Xx]\\h+(?:_\\h+)*"),
    @lib.GrammarRule::simple("0[Bb][01]+(?:_[01]+)*"),
    @lib.GrammarRule::simple("0[Oo][0-7]+(?:_[0-7]+)*"),
    @lib.GrammarRule::simple("0(?:_?[0-7]+)+"),
    @lib.GrammarRule::simple(
      "(?:[0-9]+(?:_[0-9]+)*)?(\\.)[0-9]+(?:_[0-9]+)*(?:[Ee][-+]?[0-9]+(?:_[0-9]+)*)?|[0-9]+(?:_[0-9]+)*(\\.)(?:[0-9]+(?:_[0-9]+)*)?(?:[Ee][-+]?[0-9]+(?:_[0-9]+)*)?|[0-9]+(?:_[0-9]+)*[Ee][-+]?[0-9]+(?:_[0-9]+)*",
    ),
    @lib.GrammarRule::simple("0|[1-9](?:_?[0-9]+)*"),
    @lib.GrammarRule::simple("(\\??->)\\s*(\\$?\\{)"),
    @lib.GrammarRule::simple(
      "(?i)(\\??->)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(\\()",
    ),
    @lib.GrammarRule::simple(
      "(?i)(\\??->)\\s*((\\$+)?[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?",
    ),
    @lib.GrammarRule::simple("&(?=\\s*\\$)"),
    @lib.GrammarRule::simple(
      "(?i)(?=[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(::)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(::)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?",
    ),
    @lib.GrammarRule::simple("\\?"),
    @lib.GrammarRule::simple("[\\&|]"),
    @lib.GrammarRule::simple(
      "(?i)\\b(null|int|float|bool|string|array|object|callable|iterable|true|false|mixed|void)\\b",
    ),
    @lib.GrammarRule::simple("(?i)\\b(parent|self)\\b"),
    @lib.GrammarRule::simple("^(?!\\s*\\*).*?(?:(?=\\*/)|$\\n?)"),
    @lib.GrammarRule::simple(
      "^\\s*\\*\\s*(@access)\\s+((p(?:ublic|rivate|rotected))|(.+))\\s*$",
    ),
    @lib.GrammarRule::simple("(@xlink)\\s+(.+)\\s*$"),
    @lib.GrammarRule::simple(
      "(@(?:global|param|property(-(read|write))?|return|throws|var))\\s+(?=[(?A-Z\\\\_a-z\\x7F-\\x{10FFFF}])",
    ),
    @lib.GrammarRule::simple("(?=\\s|\\*/)"),
    @lib.GrammarRule::simple(
      "@(api|abstract|author|category|copyright|example|global|inherit[Dd]oc|internal|license|link|method|property(-(read|write))?|package|param|return|see|since|source|static|subpackage|throws|todo|var|version|uses|deprecated|final|ignore)\\b",
    ),
    @lib.GrammarRule::simple("\\{(@(link|inherit[Dd]oc)).+?}"),
    @lib.GrammarRule::simple(
      "(?i)\\??[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+([\\&|]\\??[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)*",
    ),
    @lib.GrammarRule::simple(
      "\\b(string|integer|int|boolean|bool|float|double|object|mixed|array|resource|void|null|callback|false|true|self|static)\\b",
    ),
    @lib.GrammarRule::simple("(\\))(\\[])?|(?=\\*/)"),
    @lib.GrammarRule::simple("(?i)([0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)(\\[])"),
    @lib.GrammarRule::simple("\"/(?=(\\\\.|[^\"/])++/[ADSUXeimsux]*\")"),
    @lib.GrammarRule::simple("(/)([ADSUXeimsux]*)(\")"),
    @lib.GrammarRule::simple(
      "'/(?=(\\\\(?:\\\\(?:\\\\['\\\\]?|[^'])|.)|[^'/])++/[ADSUXeimsux]*')",
    ),
    @lib.GrammarRule::simple("(/)([ADSUXeimsux]*)(')"),
    @lib.GrammarRule::simple(
      "([A-Z\\\\_a-z\\x7F-\\x{10FFFF}][0-9A-Z\\\\_a-z\\x7F-\\x{10FFFF}]*)(?=\\s*::)",
    ),
    @lib.GrammarRule::simple("\\b(self|static|parent)\\b"),
    @lib.GrammarRule::simple(
      "(?i)(::)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(\\()",
    ),
    @lib.GrammarRule::simple("(?i)(::)\\s*(class)\\b"),
    @lib.GrammarRule::simple(
      "(?i)(::)\\s*(?:((\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)|([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*))?",
    ),
    @lib.GrammarRule::simple("\\\\(?:\\\\(?:\\\\['\\\\]?|[^'])|.)"),
    @lib.GrammarRule::simple(
      "\"\\s*(?=(SELECT|INSERT|UPDATE|DELETE|CREATE|REPLACE|ALTER|AND|WITH)\\b)",
    ),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("(#)(\\\\\"|[^\"])*(?=\"|$)"),
    @lib.GrammarRule::simple("(--)(\\\\\"|[^\"])*(?=\"|$)"),
    @lib.GrammarRule::simple("\\\\[\"'\\\\`]"),
    @lib.GrammarRule::simple("'(?=((\\\\')|[^\"'])*(\"|$))"),
    @lib.GrammarRule::simple("`(?=((\\\\`)|[^\"`])*(\"|$))"),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple("`"),
    @lib.GrammarRule::simple(
      "'\\s*(?=(SELECT|INSERT|UPDATE|DELETE|CREATE|REPLACE|ALTER|AND|WITH)\\b)",
    ),
    @lib.GrammarRule::simple("(#)(\\\\'|[^'])*(?='|$)"),
    @lib.GrammarRule::simple("(--)(\\\\'|[^'])*(?='|$)"),
    @lib.GrammarRule::simple("`(?=((\\\\`)|[^'`])*('|$))"),
    @lib.GrammarRule::simple("\"(?=((\\\\\")|[^\"'])*('|$))"),
    @lib.GrammarRule::simple("\\\\`"),
    @lib.GrammarRule::simple("\\\\['\\\\]"),
    @lib.GrammarRule::simple(
      "(?i)\\bapc_(store|sma_info|compile_file|clear_cache|cas|cache_info|inc|dec|define_constants|delete(_file)?|exists|fetch|load_constants|add|bin_(dump|load)(file)?)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(compact|count|current|end|extract|in_array|key(_exists)?|list|nat(case)?sort|next|pos|prev|range|reset|shuffle|sizeof|[ak]?r?sort|u[ak]?sort|array_(all|any|change_key_case|chunk|column|combine|count_values|fill(_keys)?|filter|find(_key)?|flip|is_list|key_(exists|first|last)|keys|map|multisort|pad|pop|product|push|rand|reduce|reverse|search|shift|slice|splice|sum|unique|unshift|values|u?(diff|intersect)(_u?(key|assoc))?|(walk|replace|merge)(_recursive)?))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(connection_(aborted|status)|constant|defined?|die|eval|exit|get_browser|__halt_compiler|highlight_(file|string)|hrtime|ignore_user_abort|pack|php_strip_whitespace|show_source|u?sleep|sys_getloadavg|time_(nanosleep|sleep_until)|uniqid|unpack)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bbc(add|ceil|comp|(div|pow)(mod)?|floor|mod|mul|round|scale|sqrt|sub)\\b",
    ),
    @lib.GrammarRule::simple("(?i)\\bblenc_encrypt\\b"),
    @lib.GrammarRule::simple(
      "(?i)\\bbz(compress|close|open|decompress|errstr|errno|error|flush|write|read)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b((French|Gregorian|Jewish|Julian)ToJD|cal_(to_jd|info|days_in_month|from_jd)|unixtojd|jdto(unix|jewish)|easter_(da(?:te|ys))|JD(MonthName|To(Gregorian|Julian|French)|DayOfWeek))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(__autoload|class_alias|(class|interface|method|property|trait|enum)_exists|is_(a|subclass_of)|get_(class(_(vars|methods))?|(called|parent)_class|(mangled_)?object_vars|declared_(classes|interfaces|traits)))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(com_(create_guid|print_typeinfo|event_sink|load_typelib|get_active_object|message_pump)|variant_(sub|set(_type)?|not|neg|cast|cat|cmp|int|idiv|imp|or|div|date_(from|to)_timestamp|pow|eqv|fix|and|add|abs|round|get_type|xor|mod|mul))\\b",
    ),
    @lib.GrammarRule::simple("(?i)\\b(isset|unset|eval|empty|list)\\b"),
    @lib.GrammarRule::simple(
      "(?i)\\bctype_(space|cntrl|digit|upper|punct|print|lower|alnum|alpha|graph|xdigit)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bcurl_(close|copy_handle|errno|error|escape|exec|getinfo|init|pause|reset|setopt(_array)?|strerror|unescape|upkeep|version|multi_((add|remove)_handle|close|errno|exec|getcontent|info_read|init|select|setopt|strerror)|share_(close|errno|init(_persistent)?|setopt|strerror))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bdba_(sync|handlers|nextkey|close|insert|optimize|open|delete|popen|exists|key_split|firstkey|fetch|list|replace)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bdbx_(sort|connect|compare|close|escape_string|error|query|fetch_row)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(scandir|chdir|chroot|closedir|opendir|dir|rewinddir|readdir|getcwd)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\beio_(sync(fs)?|sync_file_range|symlink|stat(vfs)?|sendfile|set_min_parallel|set_max_(idle|poll_(reqs|time)|parallel)|seek|n(threads|op|pending|reqs|ready)|chown|chmod|custom|close|cancel|truncate|init|open|dup2|unlink|utime|poll|event_loop|f(sync|stat(vfs)?|chown|chmod|truncate|datasync|utime|allocate)|write|lstat|link|rename|realpath|read(ahead|dir|link)?|rmdir|get_(event_stream|last_error)|grp(_(add|cancel|limit))?|mknod|mkdir|busy)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\benchant_(dict_(store_replacement|suggest|check|is_in_session|describe|quick_check|add_to_(personal|session)|get_error)|broker_(set_ordering|init|dict_exists|describe|free(_dict)?|list_dicts|request_(pwl_)?dict|get_error))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(split(i)?|sql_regcase|ereg(i)?(_replace)?)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b((restore|set)_(e(?:rror|xception))_handler|trigger_error|debug_(print_)?backtrace|user_error|error_(log|reporting|(clear|get)_last))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(shell_exec|system|passthru|proc_(nice|close|terminate|open|get_status)|escapeshell(arg|cmd)|exec)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(exif_(thumbnail|tagname|imagetype|read_data)|read_exif_data)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(finfo_(set_flags|close|open|file|buffer)|mime_content_type)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bfilter_(has_var|input(_array)?|id|var(_array)?|list)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(f(?:astcgi_finish_request|pm_get_status))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(call_user_(func|method)(_array)?|create_function|unregister_tick_function|forward_static_call(_array)?|function_exists|func_(num_args|get_arg(s)?)|register_(shutdown|tick)_function|get_defined_functions)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b((n)?gettext|textdomain|d((?:(n)?|c(n)?)gettext)|bind(textdomain|_textdomain_codeset))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bgmp_(scan[01]|strval|sign|sub|setbit|sqrt(rem)?|hamdist|neg|nextprime|com|clrbit|cmp|testbit|intval|init|invert|import|or|div(exact)?|div_(qr??|r)|jacobi|popcount|pow(m)?|perfect_(square|power)|prob_prime|export|fact|legendre|and|add|abs|root(rem)?|random(_(bits|range|seed))?|gcd(ext)?|xor|mod|mul|binomial|kronecker|lcm)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bhash(_(algos|copy|equals|file|final|hkdf|hmac(_(file|algos)?)?|init|pbkdf2|update(_(file|stream))?))?\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(iconv(_(str(pos|len|rpos)|substr|[gs]et_encoding|mime_(decode(_headers)?|encode)))?|ob_iconv_handler)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\biis_((st(?:art|op))_(serv(?:ice|er))|set_(script_map|server_rights|dir_security|app_settings)|(add|remove)_server|get_(script_map|service_state|server_(rights|by_(comment|path))|dir_security))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bibase_(set_event_handler|service_((?:at|de)tach)|server_info|num_(fields|params)|name_result|connect|commit(_ret)?|close|trans|delete_user|drop_db|db_info|pconnect|param_info|prepare|err(code|msg)|execute|query|field_info|fetch_(assoc|object|row)|free_(event_handler|query|result)|wait_event|add_user|affected_rows|rollback(_ret)?|restore|gen_id|modify_user|maintain_db|backup|blob_(cancel|close|create|import|info|open|echo|add|get))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bjson_(decode|encode|last_error(_msg)?|validate)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bldap_(start|tls|sort|search|sasl_bind|set_(option|rebind_proc)|(first|next)_(attribute|entry|reference)|connect|control_paged_result(_response)?|count_entries|compare|close|t61_to_8859|8859_to_t61|dn2ufn|delete|unbind|parse_(re(?:ference|sult))|escape|errno|err2str|error|explode_dn|bind|free_result|list|add|rename|read|get_(option|dn|entries|values(_len)?|attributes)|modify(_batch)?|mod_(add|del|replace))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\blibxml_(set_(streams_context|external_entity_loader)|clear_errors|disable_entity_loader|use_internal_errors|get_(errors|last_error))\\b",
    ),
    @lib.GrammarRule::simple("(?i)\\b(ezmlm_hash|mail)\\b"),
    @lib.GrammarRule::simple(
      "(?i)\\b(a?(cos|sin|tan)h?|sqrt|srand|hypot|hexdec|ceil|is_(nan|(in)?finite)|octdec|dec(hex|oct|bin)|deg2rad|pi|pow|exp(m1)?|floor|f(div|mod|pow)|lcg_value|log(1[0p])?|atan2|abs|round|rand|rad2deg|getrandmax|mt_(srand|rand|getrandmax)|max|min|bindec|base_convert|intdiv)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(m(?:crypt_(cfb|create_iv|cbc|ofb|decrypt|encrypt|ecb|list_(algorithms|modes)|generic(_((de)?init|end))?|enc_(self_test|is_block_(algorithm|algorithm_mode|mode)|get_(supported_key_sizes|(block|iv|key)_size|(algorithms|modes)_name))|get_(cipher_name|(block|iv|key)_size)|module_(close|self_test|is_block_(algorithm|algorithm_mode|mode)|open|get_(supported_key_sizes|algo_(block|key)_size)))|decrypt_generic))\\b",
    ),
    @lib.GrammarRule::simple("(?i)\\bmemcache_debug\\b"),
    @lib.GrammarRule::simple(
      "(?i)\\bmhash(_(count|keygen_s2k|get_(hash_name|block_size)))?\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(log_(cmd_(insert|delete|update)|killcursor|write_batch|reply|getmore)|bson_((?:de|en)code))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bmysql_(stat|set_charset|select_db|num_(fields|rows)|connect|client_encoding|close|create_db|escape_string|thread_id|tablename|insert_id|info|data_seek|drop_db|db_(name|query)|unbuffered_query|pconnect|ping|errno|error|query|field_(seek|name|type|table|flags|len)|fetch_(object|field|lengths|assoc|array|row)|free_result|list_(tables|dbs|processes|fields)|affected_rows|result|real_escape_string|get_(client|host|proto|server)_info)\\b",
    ),
    @lib.GrammarRule::simple("(?i)\\bmysqlnd_memcache_(set|get_config)\\b"),
    @lib.GrammarRule::simple(
      "(?i)\\bmysqlnd_ms_(set_(user_pick_server|qos)|dump_servers|query_is_select|fabric_select_(shard|global)|get_(stats|last_(used_connection|gtid))|xa_(commit|rollback|gc|begin)|match_wild)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bmysqlnd_qc_(set_(storage_handler|cache_condition|is_select|user_handlers)|clear_cache|get_(normalized_query_trace_log|core_stats|cache_info|query_trace_log|available_handlers))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bmysqlnd_uh_(set_(statement|connection)_proxy|convert_to_mysqlnd)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(syslog|socket_(set_(blocking|timeout)|get_status)|set(raw)?cookie|http_response_code|openlog|headers_(list|sent)|header(_(re(?:gister_callback|move)))?|checkdnsrr|closelog|inet_(ntop|pton)|ip2long|openlog|dns_(check_record|get_(record|mx))|define_syslog_variables|(p)?fsockopen|long2ip|get(servby(name|port)|host(name|by(name(l)?|addr))|protoby(n(?:ame|umber))|mxrr)|http_(clear|get)_last_response_headers|net_get_interfaces|request_parse_body)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bnsapi_(virtual|response_headers|request_headers)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bopcache_(compile_file|invalidate|is_script_cached|reset|get_(status|configuration))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(output_(add_rewrite_var|reset_rewrite_vars)|flush|ob_(start|clean|implicit_flush|end_(clean|flush)|flush|list_handlers|gzhandler|get_(status|contents|clean|flush|length|level)))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bpassword_(algos|hash|needs_rehash|verify|get_info)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bpcntl_(alarm|async_signals|errno|exec|r?fork|get_last_error|[gs]et((?:cpuaffin|prior)ity)|signal(_(dispatch|get_handler))?|sig(procmask|timedwait|waitinfo)|strerror|unshare|wait(p?id)?|wexitstatus|wif((?:exit|signal|stopp)ed)|w(stop|term)sig)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(virtual|getallheaders|apache_([gs]etenv|note|child_terminate|lookup_uri|response_headers|reset_timeout|request_headers|get_(version|modules)))\\b",
    ),
    @lib.GrammarRule::simple("(?i)\\bdom_import_simplexml\\b"),
    @lib.GrammarRule::simple(
      "(?i)\\bftp_(ssl_connect|systype|site|size|set_option|nlist|nb_(continue|f?(put|get))|ch(dir|mod)|connect|cdup|close|delete|put|pwd|pasv|exec|quit|f(put|get)|login|alloc|rename|raw(list)?|rmdir|get(_option)?|mdtm|mkdir)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bmssql_(select_db|num_(fields|rows)|next_result|connect|close|init|data_seek|pconnect|execute|query|field_(seek|name|type|length)|fetch_(object|field|assoc|array|row|batch)|free_(statement|result)|rows_affected|result|guid_string|get_last_message|min_(error|message)_severity|bind)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bodbc_(statistics|specialcolumns|setoption|num_(fields|rows)|next_result|connect|columns|columnprivileges|commit|cursor|close(_all)?|tables|tableprivileges|do|data_source|pconnect|primarykeys|procedures|procedurecolumns|prepare|error(msg)?|exec(ute)?|field_(scale|num|name|type|precision|len)|foreignkeys|free_result|fetch_(into|object|array|row)|longreadlen|autocommit|rollback|result(_all)?|gettypeinfo|binmode)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bpreg_(split|quote|filter|last_error(_msg)?|replace(_callback(_array)?)?|grep|match(_all)?)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(spl_(classes|object_hash|autoload(_(call|unregister|extensions|functions|register))?)|class_(implements|uses|parents)|iterator_(count|to_array|apply))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bzip_(close|open|entry_(name|compressionmethod|compressedsize|close|open|filesize|read)|read)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bposix_(strerror|set(s|e?u|[ep]?g)id|ctermid|ttyname|times|isatty|initgroups|uname|errno|kill|e?access|get(sid|cwd|uid|pid|ppid|pwnam|pwuid|pgid|pgrp|euid|egid|login|rlimit|gid|grnam|groups|grgid)|get_last_error|mknod|mkfifo|(sys|f?path)conf|setrlimit)\\b",
    ),
    @lib.GrammarRule::simple("(?i)\\bset(thread|proc)title\\b"),
    @lib.GrammarRule::simple(
      "(?i)\\bpspell_(store_replacement|suggest|save_wordlist|new(_(config|personal))?|check|clear_session|config_(save_repl|create|ignore|(d(?:ata|ict))_dir|personal|runtogether|repl|mode)|add_to_(session|personal))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\breadline(_(completion_function|clear_history|callback_(handler_(install|remove)|read_char)|info|on_new_line|write_history|list_history|add_history|redisplay|read_history))?\\b",
    ),
    @lib.GrammarRule::simple("(?i)\\brecode(_(string|file))?\\b"),
    @lib.GrammarRule::simple(
      "(?i)\\brrd(c_disconnect|_(create|tune|info|update|error|version|first|fetch|last(update)?|restore|graph|xport))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(shm_((get|has|remove|put)_var|detach|attach|remove)|sem_(acquire|release|remove|get)|ftok|msg_((get|remove|set|stat)_queue|send|queue_exists|receive))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bsession_(status|start|set_(save_handler|cookie_params)|save_path|name|commit|cache_(expire|limiter)|is_registered|id|destroy|decode|unset|unregister|encode|write_close|abort|reset|register(_shutdown)?|((?:regener|cre)ate)_id|get_cookie_params|module_name|gc)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bshmop_(size|close|open|delete|write|read)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bsimplexml_(import_dom|load_(string|file))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(snmp(?:(walk(oid)?|realwalk|get(next)?|set)|_(set_(valueretrieval|quick_print|enum_print|oid_(numeric_print|output_format))|read_mib|get_(valueretrieval|quick_print))|[23]_(set|walk|real_walk|get(next)?)))\\b",
    ),
    @lib.GrammarRule::simple("(?i)\\b(is_soap_fault|use_soap_error_handler)\\b"),
    @lib.GrammarRule::simple(
      "(?i)\\bsocket_(accept|addrinfo_(bind|connect|explain|lookup)|atmark|bind|(clear|last)_error|close|cmsg_space|connect|create(_(listen|pair))?|(ex|im)port_stream|[gs]et_option|[gs]etopt|get(peer|sock)name|listen|read|recv(from|msg)?|select|send(msg|to)?|set_(non)?block|shutdown|strerror|write|wsaprotocol_info_(export|import|release))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bsqlite_(single_query|seek|has_(more|prev)|num_(fields|rows)|next|changes|column|current|close|create_(aggregate|function)|open|unbuffered_query|udf_((?:de|en)code)_binary|popen|prev|escape_string|error_string|exec|valid|key|query|field_name|factory|fetch_(string|single|column_types|object|all|array)|lib(encoding|version)|last_(insert_rowid|error)|array_query|rewind|busy_timeout)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bsqlsrv_(send_stream_data|server_info|has_rows|num_(fields|rows)|next_result|connect|configure|commit|client_info|close|cancel|prepare|errors|execute|query|field_metadata|fetch(_(array|object))?|free_stmt|rows_affected|rollback|get_(config|field)|begin_transaction)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bstream_(bucket_(new|prepend|append|make_writeable)|context_(create|[gs]et_(options?|default|params))|copy_to_stream|filter_((ap|pre)pend|register|remove)|get_(contents|filters|line|meta_data|transports|wrappers)|is(atty|_local)|notification_callback|register_wrapper|resolve_include_path|select|set_(blocking|chunk_size|(read|write)_buffer|timeout)|socket_(accept|client|enable_crypto|get_name|pair|recvfrom|sendto|server|shutdown)|supports_lock|wrapper_((un)?register|restore))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bsybase_(set_message_handler|select_db|num_(fields|rows)|connect|close|deadlock_retry_count|data_seek|unbuffered_query|pconnect|query|field_seek|fetch_(object|field|assoc|array|row)|free_result|affected_rows|result|get_last_message|min_(client|error|message|server)_severity)\\b",
    ),
    @lib.GrammarRule::simple("(?i)\\b(taint|is_tainted|untaint)\\b"),
    @lib.GrammarRule::simple(
      "(?i)\\b(tidy_([gs]etopt|set_encoding|save_config|config_count|clean_repair|is_(x(?:html|ml))|diagnose|(access|error|warning)_count|load_config|reset_config|(parse|repair)_(string|file)|get_(status|html(_ver)?|head|config|output|opt_doc|root|release|body))|ob_tidyhandler)\\b",
    ),
    @lib.GrammarRule::simple("(?i)\\btoken_(name|get_all)\\b"),
    @lib.GrammarRule::simple(
      "(?i)\\buopz_(copy|compose|implement|overload|delete|undefine|extend|function|flags|restore|rename|redefine|backup)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(http_build_query|(raw)?url((?:de|en)code)|parse_url|get_(headers|meta_tags)|base64_((?:de|en)code))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b((bool|double|float|int|str)val|debug_zval_dump|empty|get_(debug_type|defined_vars|resource_(id|type))|[gs]ettype|is_(array|bool|callable|countable|double|float|int(eger)?|iterable|long|null|numeric|object|real|resource|scalar|string)|isset|print_r|(un)?serialize|unset|var_(dump|export))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bwddx_(serialize_(va(?:lue|rs))|deserialize|packet_(start|end)|add_vars)\\b",
    ),
    @lib.GrammarRule::simple("(?i)\\bxhprof_(sample_)?((?:dis|en)able)\\b"),
    @lib.GrammarRule::simple(
      "(?i)\\b(utf8_((?:de|en)code)|xml_(set_((notation|(end|start)_namespace|unparsed_entity)_decl_handler|(character_data|default|element|external_entity_ref|processing_instruction)_handler|object)|parse(_into_struct)?|parser_([gs]et_option|create(_ns)?|free)|error_string|get_(current_((column|line)_number|byte_index)|error_code)))\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bxmlrpc_(server_(call_method|create|destroy|add_introspection_data|register_(introspection_callback|method))|is_fault|decode(_request)?|parse_method_descriptions|encode(_request)?|[gs]et_type)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\bxmlwriter_((end|start|write)_(comment|cdata|dtd(_(attlist|entity|element))?|document|pi|attribute|element)|(start|write)_(attribute|element)_ns|write_raw|set_indent(_string)?|text|output_memory|open_(memory|uri)|full_end_element|flush|)\\b",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(zlib_(decode|encode|get_coding_type)|readgzfile|gz(seek|compress|close|tell|inflate|open|decode|deflate|uncompress|puts|passthru|encode|eof|file|write|rewind|read|getc|getss?)|deflate_(add|init)|inflate_(add|get_(read_len|status)|init))\\b",
    ),
    @lib.GrammarRule::simple("\\s+(?=switch\\b)"),
    @lib.GrammarRule::simple("\\bswitch\\b(?!\\s*\\(.*\\)\\s*:)"),
    @lib.GrammarRule::simple("(?<!:):(?!:)"),
    @lib.GrammarRule::simple(
      "(?i)^\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(?=:(?!:))",
    ),
    @lib.GrammarRule::simple("\\?:"),
    @lib.GrammarRule::simple("(?i)\\b(as)\\s+"),
    @lib.GrammarRule::simple(
      "(?i)(\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*",
    ),
    @lib.GrammarRule::simple(
      "(\\$)((_(COOKIE|FILES|GET|POST|REQUEST))|arg([cv]))\\b",
    ),
    @lib.GrammarRule::simple("(\\$)((GLOBALS|_(ENV|SERVER|SESSION)))"),
    @lib.GrammarRule::simple("(\\$)this\\b"),
    @lib.GrammarRule::simple(
      "(?i)((\\$)(?<name>[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*))\\s*(?:(\\??->)\\s*(\\g<name>)|(\\[)(?:(\\d+)|((\\$)\\g<name>)|([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*))(]))?",
    ),
    @lib.GrammarRule::simple(
      "(?i)((\\$\\{)(?<name>[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(}))",
    ),
    @lib.GrammarRule::simple("\\$\\{(?=.*?})"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "(?i)(?:^|(?<=<\\?php))\\s*(namespace)\\s+([0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)(?=\\s*;)",
    "\\\\", "(?i)(?:^|(?<=<\\?php))\\s*(namespace)\\s+", "(?<=})|(?=\\?>)", "(?i)[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+",
    "\\{", "}|(?=\\?>)", "\\S+", "\\s+(?=use\\b)", "(?i)\\buse\\b", "(?<=})|(?=;)|(?=\\?>)",
    "\\b(const|function)\\b", "}", "(?i)\\b(as)\\s+(final|abstract|public|private|protected|static)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    "(?i)\\b(as)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)", "^(?:final|abstract|public|private|protected|static)$",
    ".+", "(?i)\\b(insteadof)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    ";", "(?i)\\b(trait)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    "(?=}|\\?>)", "(?i)\\b(interface)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    "(?i)\\b(enum)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?:\\s*(:)\\s*(int|string)\\b)?",
    "(?i)\\b(case)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)", "(?i)\\b(?:((?:(?:final|abstract|readonly)\\s+)*)(class)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)|(new)\\b\\s*(#\\[.*])?\\s*(?:(readonly)\\s+)?\\b(class)\\b)",
    "final|abstract", "readonly", "(?<=class)\\s*(\\()", "\\)|(?=\\?>)", "\\s*\\b(yield\\s+from)\\b",
    "\\b(break|case|continue|declare|default|die|do|else(if)?|end(declare|for(each)?|if|switch|while)|exit|for(each)?|if|return|switch|use|while|yield)\\b",
    "(?i)\\b((?:require|include)(?:_once)?)(\\s+|(?=\\())", "(?=[;\\s]|$|\\?>)",
    "\\b(catch)\\s*(\\()", "\\)", "(?i)([0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*\\|\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)*)\\s*((\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?",
    "\\|", "(?i)(?=[\\\\_a-z\\x7F-\\x{10FFFF}])", "(?i)([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?![0-9\\\\_a-z\\x7F-\\x{10FFFF}])",
    "\\b(catch|try|throw|exception|finally)\\b", "(?i)\\b(function)\\s*(?=&?\\s*\\()",
    "(?=\\s*\\{)", "(&)?\\s*(\\()", "(?i)(use)\\s*(\\()", ",", "(?i)((?:(&)\\s*)?(\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(?=[),])",
    "(?i)(:)\\s*((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)(?=\\s*(?:\\{|/[*/]|#|$))",
    "(?i)\\b(fn)\\s*(?=&?\\s*\\()", "=>", "(?:(&)\\s*)?(\\()", "(?i)(:)\\s*((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)(?=\\s*(?:=>|/[*/]|#|$))",
    "((?:(?:final|abstract|public|private|protected)\\s+)*)(function)\\s+(__construct)\\s*(\\()",
    "(?i)(\\))\\s*(:\\s*(?:\\?\\s*)?(?!\\s)[\\&()0-9\\\\_a-z|\\x7F-\\x{10FFFF}\\s]+(?<!\\s))?(?=\\s*(?:\\{|/[*/]|#|$|;))",
    "final|abstract|public|private|protected", "(?i)((?:(?:p(?:ublic|rivate|rotected)(?:\\(set\\))?|readonly)(?:\\s+|(?=\\?)))++)(?:((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)\\s+)?((?:(&)\\s*)?(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    "(?=\\s*(?:[),]|/[*/]|#))", "p(?:ublic|rivate|rotected)(?:\\(set\\))?|readonly",
    "=", "((?:(?:final|abstract|public|private|protected|static)\\s+)*)(function)\\s+(?i:(__(?:call|construct|debugInfo|destruct|get|set|isset|unset|toString|clone|set_state|sleep|wakeup|autoload|invoke|callStatic|serialize|unserialize))|(&)?\\s*([A-Z_a-z\\x7F-\\x{10FFFF}][0-9A-Z_a-z\\x7F-\\x{10FFFF}]*))\\s*(\\()",
    "(?i)(\\))(?:\\s*(:)\\s*((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+))?(?=\\s*(?:\\{|/[*/]|#|$|;))",
    "final|abstract|public|private|protected|static", "\\b(static)\\b", "\\b(never)\\b",
    "(?i)((?:(?:p(?:ublic|rivate|rotected)(?:\\(set\\))?|static|readonly)(?:\\s+|(?=\\?)))++)((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)?\\s+((\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    "p(?:ublic|rivate|rotected)(?:\\(set\\))?|static|readonly", "(array)(\\()(\\))",
    "(array)\\s*(\\()", "(?i)(\\()\\s*(array|real|double|float|int(?:eger)?|bool(?:ean)?|string|object|binary|unset)\\s*(\\))",
    "(?i)\\b(array|real|double|float|int(eger)?|bool(ean)?|string|class|var|function|interface|trait|parent|self|object|mixed)\\b",
    "(?i)\\bconst\\b", "(?i)\\b(global|abstract|final|private|protected|public|static)\\b",
    ":", "(?i)\\bclone\\b", "\\.\\.\\.", "\\.=?", "(?i)(=)(&)|(&)(?=[$_a-z])", "@",
    "===?|!==?|<>", "(?:|[-+]|\\*\\*?|[%\\&/^|]|<<|>>|\\?\\?)=", "<=>?|>=|[<>]",
    "--|\\+\\+", "[-+]|\\*\\*?|[%/]", "(?i)(!|&&|\\|\\|)|\\b(and|or|xor|as)\\b",
    "<<|>>|[\\&^|~]", "(?i)\\b(instanceof)\\s+(?=[$\\\\_a-z])", "(?i)(?=[^$0-9\\\\_a-z\\x7F-\\x{10FFFF}])",
    "(?i)(goto)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)", "(?i)^\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*(?<!default|else))\\s*:(?!:)",
    "\\[", "]|(?=\\?>)", "\\(", "#\\[", "]", "([0-9A-Z\\\\_a-z\\x7F-\\x{10FFFF}]+)\\s*(\\()",
    "(?i)(?=\\\\?[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*\\\\)", "(?i)([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?(?![0-9\\\\_a-z\\x7F-\\x{10FFFF}])",
    "(?i)(\\\\)?\\b(Attribute|SensitiveParameter|AllowDynamicProperties|ReturnTypeWillChange|Override|Deprecated)\\b",
    "(?i)\\b(const)\\s+(?:((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)\\s+)?([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    "(?i)(extends)\\s+", "(?i)(?=[^0-9A-Z\\\\_a-z\\x7F-\\x{10FFFF}])", "(?i)(implements)\\s+",
    "(?i)(?=\\{)", "/\\*\\*(?=\\s)", "\\*/", "/\\*", "(^\\s+)?(?=//)", "(?!\\G)",
    "//", "\\n|(?=\\?>)", "(^\\s+)?(?=#)(?!#\\[)", "#", "(?i)\\b(TRUE|FALSE|NULL|__(FILE|DIR|FUNCTION|CLASS|METHOD|LINE|NAMESPACE)__|ON|OFF|YES|NO|NL|BR|TAB)\\b",
    "(?i)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*", "(\\\\?(?<![0-9A-Z_a-z\\x7F-\\x{10FFFF}])[A-Z_a-z\\x7F-\\x{10FFFF}][0-9A-Z_a-z\\x7F-\\x{10FFFF}]*(?:\\\\[A-Z_a-z\\x7F-\\x{10FFFF}][0-9A-Z_a-z\\x7F-\\x{10FFFF}]*)+)\\s*(\\()",
    "(\\\\)?(?<![0-9A-Z_a-z\\x7F-\\x{10FFFF}])([A-Z_a-z\\x7F-\\x{10FFFF}][0-9A-Z_a-z\\x7F-\\x{10FFFF}]*)\\s*(\\()",
    "(?i)\\b(print|echo)\\b", "(?i)(?:((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)\\s+)?((?:(&)\\s*)?(\\.\\.\\.)(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?=\\s*(?:[),]|/[*/]|#|$))",
    "(?i)((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)\\s+((?:(&)\\s*)?(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)",
    "(?i)((?:(&)\\s*)?(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?=\\s*(?:[),]|/[*/]|#|$))",
    "(?i)((?:(&)\\s*)?(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(=)\\s*",
    "(?i)(?=<<<\\s*(\"?)([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(\\1)\\s*$)",
    "(?=<<<\\s*'([A-Z_a-z]+[0-9A-Z_a-z]*)'\\s*$)", "(<<<)\\s*(\"?)(HTML)(\\2)(\\s*)$",
    "^\\s*(\\3)(?![0-9A-Z_a-z\\x7F-\\x{10FFFF}])", "(<<<)\\s*(\"?)(XML)(\\2)(\\s*)$",
    "(<<<)\\s*(\"?)([DS]QL)(\\2)(\\s*)$", "(<<<)\\s*(\"?)(J(?:AVASCRIPT|S))(\\2)(\\s*)$",
    "(<<<)\\s*(\"?)(JSON)(\\2)(\\s*)$", "(<<<)\\s*(\"?)(CSS)(\\2)(\\s*)$", "(<<<)\\s*(\"?)(REGEXP?)(\\2)(\\s*)$",
    "(\\\\){1,2}[]$.\\[^{}]", "(\\{)\\d+(,\\d+)?(})", "\\[(?:\\^?])?", "\\\\[]'\\[\\\\]",
    "[$*+^]", "(?i)(?<=^|\\s)(#)\\s(?=[-\\t !,.0-9?_a-z\\x7F-\\x{10FFFF}[^\\x00-\\x7F]]*$)",
    "$", "(<<<)\\s*(\"?)(BLADE)(\\2)(\\s*)$", "(?i)(<<<)\\s*(\"?)([_a-z\\x7F-\\x{10FFFF}]+[0-9_a-z\\x7F-\\x{10FFFF}]*)(\\2)(\\s*)",
    "(?i)([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?(?=[^0-9\\\\_a-z\\x7F-\\x{10FFFF}])",
    "(?i)(new)\\s+(?!class\\b)([$0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)(?![(0-9\\\\_a-z\\x7F-\\x{10FFFF}])",
    "(?i)(parent|static|self)(?![0-9_a-z\\x7F-\\x{10FFFF}])", "(?i)(new)\\s+(?!class\\b)([$0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)\\s*(\\()",
    "\\\\[0-7]{1,3}", "\\\\x\\h{1,2}", "\\\\u\\{\\h+}", "\\\\[$\\\\efnrtv]", "\\{(?=\\$.*?})",
    "\\\\\"", "(?i)((\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?=\\s*\\()",
    "\\s+(?=match\\b)", "\\bmatch\\b", "(?i)(?<=^|[(,])\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(:)(?!:)",
    "(?i)(?:(namespace)|[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?(\\\\)",
    "(?i)(?![0-9_a-z\\x7F-\\x{10FFFF}]*\\\\)", "(<<<)\\s*'(HTML)'(\\s*)$", "^\\s*(\\2)(?![0-9A-Z_a-z\\x7F-\\x{10FFFF}])",
    "(<<<)\\s*'(XML)'(\\s*)$", "(<<<)\\s*'([DS]QL)'(\\s*)$", "(<<<)\\s*'(J(?:AVASCRIPT|S))'(\\s*)$",
    "(<<<)\\s*'(JSON)'(\\s*)$", "(<<<)\\s*'(CSS)'(\\s*)$", "(<<<)\\s*'(REGEXP?)'(\\s*)$",
    "(<<<)\\s*'(BLADE)'(\\s*)$", "(?i)(<<<)\\s*'([_a-z\\x7F-\\x{10FFFF}]+[0-9_a-z\\x7F-\\x{10FFFF}]*)'(\\s*)",
    "\\?\\?", "0[Xx]\\h+(?:_\\h+)*", "0[Bb][01]+(?:_[01]+)*", "0[Oo][0-7]+(?:_[0-7]+)*",
    "0(?:_?[0-7]+)+", "(?:[0-9]+(?:_[0-9]+)*)?(\\.)[0-9]+(?:_[0-9]+)*(?:[Ee][-+]?[0-9]+(?:_[0-9]+)*)?|[0-9]+(?:_[0-9]+)*(\\.)(?:[0-9]+(?:_[0-9]+)*)?(?:[Ee][-+]?[0-9]+(?:_[0-9]+)*)?|[0-9]+(?:_[0-9]+)*[Ee][-+]?[0-9]+(?:_[0-9]+)*",
    "0|[1-9](?:_?[0-9]+)*", "(\\??->)\\s*(\\$?\\{)", "(?i)(\\??->)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(\\()",
    "(?i)(\\??->)\\s*((\\$+)?[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?",
    "&(?=\\s*\\$)", "(?i)(?=[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(::)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?)",
    "(?i)(::)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?", "\\?", "[\\&|]",
    "(?i)\\b(null|int|float|bool|string|array|object|callable|iterable|true|false|mixed|void)\\b",
    "(?i)\\b(parent|self)\\b", "^(?!\\s*\\*).*?(?:(?=\\*/)|$\\n?)", "^\\s*\\*\\s*(@access)\\s+((p(?:ublic|rivate|rotected))|(.+))\\s*$",
    "(@xlink)\\s+(.+)\\s*$", "(@(?:global|param|property(-(read|write))?|return|throws|var))\\s+(?=[(?A-Z\\\\_a-z\\x7F-\\x{10FFFF}])",
    "(?=\\s|\\*/)", "@(api|abstract|author|category|copyright|example|global|inherit[Dd]oc|internal|license|link|method|property(-(read|write))?|package|param|return|see|since|source|static|subpackage|throws|todo|var|version|uses|deprecated|final|ignore)\\b",
    "\\{(@(link|inherit[Dd]oc)).+?}", "(?i)\\??[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+([\\&|]\\??[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)*",
    "\\b(string|integer|int|boolean|bool|float|double|object|mixed|array|resource|void|null|callback|false|true|self|static)\\b",
    "(\\))(\\[])?|(?=\\*/)", "(?i)([0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)(\\[])", "\"/(?=(\\\\.|[^\"/])++/[ADSUXeimsux]*\")",
    "(/)([ADSUXeimsux]*)(\")", "'/(?=(\\\\(?:\\\\(?:\\\\['\\\\]?|[^'])|.)|[^'/])++/[ADSUXeimsux]*')",
    "(/)([ADSUXeimsux]*)(')", "([A-Z\\\\_a-z\\x7F-\\x{10FFFF}][0-9A-Z\\\\_a-z\\x7F-\\x{10FFFF}]*)(?=\\s*::)",
    "\\b(self|static|parent)\\b", "(?i)(::)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(\\()",
    "(?i)(::)\\s*(class)\\b", "(?i)(::)\\s*(?:((\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)|([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*))?",
    "\\\\(?:\\\\(?:\\\\['\\\\]?|[^'])|.)", "\"\\s*(?=(SELECT|INSERT|UPDATE|DELETE|CREATE|REPLACE|ALTER|AND|WITH)\\b)",
    "\"", "(#)(\\\\\"|[^\"])*(?=\"|$)", "(--)(\\\\\"|[^\"])*(?=\"|$)", "\\\\[\"'\\\\`]",
    "'(?=((\\\\')|[^\"'])*(\"|$))", "`(?=((\\\\`)|[^\"`])*(\"|$))", "'", "`", "'\\s*(?=(SELECT|INSERT|UPDATE|DELETE|CREATE|REPLACE|ALTER|AND|WITH)\\b)",
    "(#)(\\\\'|[^'])*(?='|$)", "(--)(\\\\'|[^'])*(?='|$)", "`(?=((\\\\`)|[^'`])*('|$))",
    "\"(?=((\\\\\")|[^\"'])*('|$))", "\\\\`", "\\\\['\\\\]", "(?i)\\bapc_(store|sma_info|compile_file|clear_cache|cas|cache_info|inc|dec|define_constants|delete(_file)?|exists|fetch|load_constants|add|bin_(dump|load)(file)?)\\b",
    "(?i)\\b(compact|count|current|end|extract|in_array|key(_exists)?|list|nat(case)?sort|next|pos|prev|range|reset|shuffle|sizeof|[ak]?r?sort|u[ak]?sort|array_(all|any|change_key_case|chunk|column|combine|count_values|fill(_keys)?|filter|find(_key)?|flip|is_list|key_(exists|first|last)|keys|map|multisort|pad|pop|product|push|rand|reduce|reverse|search|shift|slice|splice|sum|unique|unshift|values|u?(diff|intersect)(_u?(key|assoc))?|(walk|replace|merge)(_recursive)?))\\b",
    "(?i)\\b(connection_(aborted|status)|constant|defined?|die|eval|exit|get_browser|__halt_compiler|highlight_(file|string)|hrtime|ignore_user_abort|pack|php_strip_whitespace|show_source|u?sleep|sys_getloadavg|time_(nanosleep|sleep_until)|uniqid|unpack)\\b",
    "(?i)\\bbc(add|ceil|comp|(div|pow)(mod)?|floor|mod|mul|round|scale|sqrt|sub)\\b",
    "(?i)\\bblenc_encrypt\\b", "(?i)\\bbz(compress|close|open|decompress|errstr|errno|error|flush|write|read)\\b",
    "(?i)\\b((French|Gregorian|Jewish|Julian)ToJD|cal_(to_jd|info|days_in_month|from_jd)|unixtojd|jdto(unix|jewish)|easter_(da(?:te|ys))|JD(MonthName|To(Gregorian|Julian|French)|DayOfWeek))\\b",
    "(?i)\\b(__autoload|class_alias|(class|interface|method|property|trait|enum)_exists|is_(a|subclass_of)|get_(class(_(vars|methods))?|(called|parent)_class|(mangled_)?object_vars|declared_(classes|interfaces|traits)))\\b",
    "(?i)\\b(com_(create_guid|print_typeinfo|event_sink|load_typelib|get_active_object|message_pump)|variant_(sub|set(_type)?|not|neg|cast|cat|cmp|int|idiv|imp|or|div|date_(from|to)_timestamp|pow|eqv|fix|and|add|abs|round|get_type|xor|mod|mul))\\b",
    "(?i)\\b(isset|unset|eval|empty|list)\\b", "(?i)\\bctype_(space|cntrl|digit|upper|punct|print|lower|alnum|alpha|graph|xdigit)\\b",
    "(?i)\\bcurl_(close|copy_handle|errno|error|escape|exec|getinfo|init|pause|reset|setopt(_array)?|strerror|unescape|upkeep|version|multi_((add|remove)_handle|close|errno|exec|getcontent|info_read|init|select|setopt|strerror)|share_(close|errno|init(_persistent)?|setopt|strerror))\\b",
    "(?i)\\bdba_(sync|handlers|nextkey|close|insert|optimize|open|delete|popen|exists|key_split|firstkey|fetch|list|replace)\\b",
    "(?i)\\bdbx_(sort|connect|compare|close|escape_string|error|query|fetch_row)\\b",
    "(?i)\\b(scandir|chdir|chroot|closedir|opendir|dir|rewinddir|readdir|getcwd)\\b",
    "(?i)\\beio_(sync(fs)?|sync_file_range|symlink|stat(vfs)?|sendfile|set_min_parallel|set_max_(idle|poll_(reqs|time)|parallel)|seek|n(threads|op|pending|reqs|ready)|chown|chmod|custom|close|cancel|truncate|init|open|dup2|unlink|utime|poll|event_loop|f(sync|stat(vfs)?|chown|chmod|truncate|datasync|utime|allocate)|write|lstat|link|rename|realpath|read(ahead|dir|link)?|rmdir|get_(event_stream|last_error)|grp(_(add|cancel|limit))?|mknod|mkdir|busy)\\b",
    "(?i)\\benchant_(dict_(store_replacement|suggest|check|is_in_session|describe|quick_check|add_to_(personal|session)|get_error)|broker_(set_ordering|init|dict_exists|describe|free(_dict)?|list_dicts|request_(pwl_)?dict|get_error))\\b",
    "(?i)\\b(split(i)?|sql_regcase|ereg(i)?(_replace)?)\\b", "(?i)\\b((restore|set)_(e(?:rror|xception))_handler|trigger_error|debug_(print_)?backtrace|user_error|error_(log|reporting|(clear|get)_last))\\b",
    "(?i)\\b(shell_exec|system|passthru|proc_(nice|close|terminate|open|get_status)|escapeshell(arg|cmd)|exec)\\b",
    "(?i)\\b(exif_(thumbnail|tagname|imagetype|read_data)|read_exif_data)\\b", "(?i)\\b(finfo_(set_flags|close|open|file|buffer)|mime_content_type)\\b",
    "(?i)\\bfilter_(has_var|input(_array)?|id|var(_array)?|list)\\b", "(?i)\\b(f(?:astcgi_finish_request|pm_get_status))\\b",
    "(?i)\\b(call_user_(func|method)(_array)?|create_function|unregister_tick_function|forward_static_call(_array)?|function_exists|func_(num_args|get_arg(s)?)|register_(shutdown|tick)_function|get_defined_functions)\\b",
    "(?i)\\b((n)?gettext|textdomain|d((?:(n)?|c(n)?)gettext)|bind(textdomain|_textdomain_codeset))\\b",
    "(?i)\\bgmp_(scan[01]|strval|sign|sub|setbit|sqrt(rem)?|hamdist|neg|nextprime|com|clrbit|cmp|testbit|intval|init|invert|import|or|div(exact)?|div_(qr??|r)|jacobi|popcount|pow(m)?|perfect_(square|power)|prob_prime|export|fact|legendre|and|add|abs|root(rem)?|random(_(bits|range|seed))?|gcd(ext)?|xor|mod|mul|binomial|kronecker|lcm)\\b",
    "(?i)\\bhash(_(algos|copy|equals|file|final|hkdf|hmac(_(file|algos)?)?|init|pbkdf2|update(_(file|stream))?))?\\b",
    "(?i)\\b(iconv(_(str(pos|len|rpos)|substr|[gs]et_encoding|mime_(decode(_headers)?|encode)))?|ob_iconv_handler)\\b",
    "(?i)\\biis_((st(?:art|op))_(serv(?:ice|er))|set_(script_map|server_rights|dir_security|app_settings)|(add|remove)_server|get_(script_map|service_state|server_(rights|by_(comment|path))|dir_security))\\b",
    "(?i)\\bibase_(set_event_handler|service_((?:at|de)tach)|server_info|num_(fields|params)|name_result|connect|commit(_ret)?|close|trans|delete_user|drop_db|db_info|pconnect|param_info|prepare|err(code|msg)|execute|query|field_info|fetch_(assoc|object|row)|free_(event_handler|query|result)|wait_event|add_user|affected_rows|rollback(_ret)?|restore|gen_id|modify_user|maintain_db|backup|blob_(cancel|close|create|import|info|open|echo|add|get))\\b",
    "(?i)\\bjson_(decode|encode|last_error(_msg)?|validate)\\b", "(?i)\\bldap_(start|tls|sort|search|sasl_bind|set_(option|rebind_proc)|(first|next)_(attribute|entry|reference)|connect|control_paged_result(_response)?|count_entries|compare|close|t61_to_8859|8859_to_t61|dn2ufn|delete|unbind|parse_(re(?:ference|sult))|escape|errno|err2str|error|explode_dn|bind|free_result|list|add|rename|read|get_(option|dn|entries|values(_len)?|attributes)|modify(_batch)?|mod_(add|del|replace))\\b",
    "(?i)\\blibxml_(set_(streams_context|external_entity_loader)|clear_errors|disable_entity_loader|use_internal_errors|get_(errors|last_error))\\b",
    "(?i)\\b(ezmlm_hash|mail)\\b", "(?i)\\b(a?(cos|sin|tan)h?|sqrt|srand|hypot|hexdec|ceil|is_(nan|(in)?finite)|octdec|dec(hex|oct|bin)|deg2rad|pi|pow|exp(m1)?|floor|f(div|mod|pow)|lcg_value|log(1[0p])?|atan2|abs|round|rand|rad2deg|getrandmax|mt_(srand|rand|getrandmax)|max|min|bindec|base_convert|intdiv)\\b",
    "(?i)\\b(m(?:crypt_(cfb|create_iv|cbc|ofb|decrypt|encrypt|ecb|list_(algorithms|modes)|generic(_((de)?init|end))?|enc_(self_test|is_block_(algorithm|algorithm_mode|mode)|get_(supported_key_sizes|(block|iv|key)_size|(algorithms|modes)_name))|get_(cipher_name|(block|iv|key)_size)|module_(close|self_test|is_block_(algorithm|algorithm_mode|mode)|open|get_(supported_key_sizes|algo_(block|key)_size)))|decrypt_generic))\\b",
    "(?i)\\bmemcache_debug\\b", "(?i)\\bmhash(_(count|keygen_s2k|get_(hash_name|block_size)))?\\b",
    "(?i)\\b(log_(cmd_(insert|delete|update)|killcursor|write_batch|reply|getmore)|bson_((?:de|en)code))\\b",
    "(?i)\\bmysql_(stat|set_charset|select_db|num_(fields|rows)|connect|client_encoding|close|create_db|escape_string|thread_id|tablename|insert_id|info|data_seek|drop_db|db_(name|query)|unbuffered_query|pconnect|ping|errno|error|query|field_(seek|name|type|table|flags|len)|fetch_(object|field|lengths|assoc|array|row)|free_result|list_(tables|dbs|processes|fields)|affected_rows|result|real_escape_string|get_(client|host|proto|server)_info)\\b",
    "(?i)\\bmysqlnd_memcache_(set|get_config)\\b", "(?i)\\bmysqlnd_ms_(set_(user_pick_server|qos)|dump_servers|query_is_select|fabric_select_(shard|global)|get_(stats|last_(used_connection|gtid))|xa_(commit|rollback|gc|begin)|match_wild)\\b",
    "(?i)\\bmysqlnd_qc_(set_(storage_handler|cache_condition|is_select|user_handlers)|clear_cache|get_(normalized_query_trace_log|core_stats|cache_info|query_trace_log|available_handlers))\\b",
    "(?i)\\bmysqlnd_uh_(set_(statement|connection)_proxy|convert_to_mysqlnd)\\b",
    "(?i)\\b(syslog|socket_(set_(blocking|timeout)|get_status)|set(raw)?cookie|http_response_code|openlog|headers_(list|sent)|header(_(re(?:gister_callback|move)))?|checkdnsrr|closelog|inet_(ntop|pton)|ip2long|openlog|dns_(check_record|get_(record|mx))|define_syslog_variables|(p)?fsockopen|long2ip|get(servby(name|port)|host(name|by(name(l)?|addr))|protoby(n(?:ame|umber))|mxrr)|http_(clear|get)_last_response_headers|net_get_interfaces|request_parse_body)\\b",
    "(?i)\\bnsapi_(virtual|response_headers|request_headers)\\b", "(?i)\\bopcache_(compile_file|invalidate|is_script_cached|reset|get_(status|configuration))\\b",
    "(?i)\\b(output_(add_rewrite_var|reset_rewrite_vars)|flush|ob_(start|clean|implicit_flush|end_(clean|flush)|flush|list_handlers|gzhandler|get_(status|contents|clean|flush|length|level)))\\b",
    "(?i)\\bpassword_(algos|hash|needs_rehash|verify|get_info)\\b", "(?i)\\bpcntl_(alarm|async_signals|errno|exec|r?fork|get_last_error|[gs]et((?:cpuaffin|prior)ity)|signal(_(dispatch|get_handler))?|sig(procmask|timedwait|waitinfo)|strerror|unshare|wait(p?id)?|wexitstatus|wif((?:exit|signal|stopp)ed)|w(stop|term)sig)\\b",
    "(?i)\\b(virtual|getallheaders|apache_([gs]etenv|note|child_terminate|lookup_uri|response_headers|reset_timeout|request_headers|get_(version|modules)))\\b",
    "(?i)\\bdom_import_simplexml\\b", "(?i)\\bftp_(ssl_connect|systype|site|size|set_option|nlist|nb_(continue|f?(put|get))|ch(dir|mod)|connect|cdup|close|delete|put|pwd|pasv|exec|quit|f(put|get)|login|alloc|rename|raw(list)?|rmdir|get(_option)?|mdtm|mkdir)\\b",
    "(?i)\\bmssql_(select_db|num_(fields|rows)|next_result|connect|close|init|data_seek|pconnect|execute|query|field_(seek|name|type|length)|fetch_(object|field|assoc|array|row|batch)|free_(statement|result)|rows_affected|result|guid_string|get_last_message|min_(error|message)_severity|bind)\\b",
    "(?i)\\bodbc_(statistics|specialcolumns|setoption|num_(fields|rows)|next_result|connect|columns|columnprivileges|commit|cursor|close(_all)?|tables|tableprivileges|do|data_source|pconnect|primarykeys|procedures|procedurecolumns|prepare|error(msg)?|exec(ute)?|field_(scale|num|name|type|precision|len)|foreignkeys|free_result|fetch_(into|object|array|row)|longreadlen|autocommit|rollback|result(_all)?|gettypeinfo|binmode)\\b",
    "(?i)\\bpreg_(split|quote|filter|last_error(_msg)?|replace(_callback(_array)?)?|grep|match(_all)?)\\b",
    "(?i)\\b(spl_(classes|object_hash|autoload(_(call|unregister|extensions|functions|register))?)|class_(implements|uses|parents)|iterator_(count|to_array|apply))\\b",
    "(?i)\\bzip_(close|open|entry_(name|compressionmethod|compressedsize|close|open|filesize|read)|read)\\b",
    "(?i)\\bposix_(strerror|set(s|e?u|[ep]?g)id|ctermid|ttyname|times|isatty|initgroups|uname|errno|kill|e?access|get(sid|cwd|uid|pid|ppid|pwnam|pwuid|pgid|pgrp|euid|egid|login|rlimit|gid|grnam|groups|grgid)|get_last_error|mknod|mkfifo|(sys|f?path)conf|setrlimit)\\b",
    "(?i)\\bset(thread|proc)title\\b", "(?i)\\bpspell_(store_replacement|suggest|save_wordlist|new(_(config|personal))?|check|clear_session|config_(save_repl|create|ignore|(d(?:ata|ict))_dir|personal|runtogether|repl|mode)|add_to_(session|personal))\\b",
    "(?i)\\breadline(_(completion_function|clear_history|callback_(handler_(install|remove)|read_char)|info|on_new_line|write_history|list_history|add_history|redisplay|read_history))?\\b",
    "(?i)\\brecode(_(string|file))?\\b", "(?i)\\brrd(c_disconnect|_(create|tune|info|update|error|version|first|fetch|last(update)?|restore|graph|xport))\\b",
    "(?i)\\b(shm_((get|has|remove|put)_var|detach|attach|remove)|sem_(acquire|release|remove|get)|ftok|msg_((get|remove|set|stat)_queue|send|queue_exists|receive))\\b",
    "(?i)\\bsession_(status|start|set_(save_handler|cookie_params)|save_path|name|commit|cache_(expire|limiter)|is_registered|id|destroy|decode|unset|unregister|encode|write_close|abort|reset|register(_shutdown)?|((?:regener|cre)ate)_id|get_cookie_params|module_name|gc)\\b",
    "(?i)\\bshmop_(size|close|open|delete|write|read)\\b", "(?i)\\bsimplexml_(import_dom|load_(string|file))\\b",
    "(?i)\\b(snmp(?:(walk(oid)?|realwalk|get(next)?|set)|_(set_(valueretrieval|quick_print|enum_print|oid_(numeric_print|output_format))|read_mib|get_(valueretrieval|quick_print))|[23]_(set|walk|real_walk|get(next)?)))\\b",
    "(?i)\\b(is_soap_fault|use_soap_error_handler)\\b", "(?i)\\bsocket_(accept|addrinfo_(bind|connect|explain|lookup)|atmark|bind|(clear|last)_error|close|cmsg_space|connect|create(_(listen|pair))?|(ex|im)port_stream|[gs]et_option|[gs]etopt|get(peer|sock)name|listen|read|recv(from|msg)?|select|send(msg|to)?|set_(non)?block|shutdown|strerror|write|wsaprotocol_info_(export|import|release))\\b",
    "(?i)\\bsqlite_(single_query|seek|has_(more|prev)|num_(fields|rows)|next|changes|column|current|close|create_(aggregate|function)|open|unbuffered_query|udf_((?:de|en)code)_binary|popen|prev|escape_string|error_string|exec|valid|key|query|field_name|factory|fetch_(string|single|column_types|object|all|array)|lib(encoding|version)|last_(insert_rowid|error)|array_query|rewind|busy_timeout)\\b",
    "(?i)\\bsqlsrv_(send_stream_data|server_info|has_rows|num_(fields|rows)|next_result|connect|configure|commit|client_info|close|cancel|prepare|errors|execute|query|field_metadata|fetch(_(array|object))?|free_stmt|rows_affected|rollback|get_(config|field)|begin_transaction)\\b",
    "(?i)\\bstream_(bucket_(new|prepend|append|make_writeable)|context_(create|[gs]et_(options?|default|params))|copy_to_stream|filter_((ap|pre)pend|register|remove)|get_(contents|filters|line|meta_data|transports|wrappers)|is(atty|_local)|notification_callback|register_wrapper|resolve_include_path|select|set_(blocking|chunk_size|(read|write)_buffer|timeout)|socket_(accept|client|enable_crypto|get_name|pair|recvfrom|sendto|server|shutdown)|supports_lock|wrapper_((un)?register|restore))\\b",
    "(?i)\\bsybase_(set_message_handler|select_db|num_(fields|rows)|connect|close|deadlock_retry_count|data_seek|unbuffered_query|pconnect|query|field_seek|fetch_(object|field|assoc|array|row)|free_result|affected_rows|result|get_last_message|min_(client|error|message|server)_severity)\\b",
    "(?i)\\b(taint|is_tainted|untaint)\\b", "(?i)\\b(tidy_([gs]etopt|set_encoding|save_config|config_count|clean_repair|is_(x(?:html|ml))|diagnose|(access|error|warning)_count|load_config|reset_config|(parse|repair)_(string|file)|get_(status|html(_ver)?|head|config|output|opt_doc|root|release|body))|ob_tidyhandler)\\b",
    "(?i)\\btoken_(name|get_all)\\b", "(?i)\\buopz_(copy|compose|implement|overload|delete|undefine|extend|function|flags|restore|rename|redefine|backup)\\b",
    "(?i)\\b(http_build_query|(raw)?url((?:de|en)code)|parse_url|get_(headers|meta_tags)|base64_((?:de|en)code))\\b",
    "(?i)\\b((bool|double|float|int|str)val|debug_zval_dump|empty|get_(debug_type|defined_vars|resource_(id|type))|[gs]ettype|is_(array|bool|callable|countable|double|float|int(eger)?|iterable|long|null|numeric|object|real|resource|scalar|string)|isset|print_r|(un)?serialize|unset|var_(dump|export))\\b",
    "(?i)\\bwddx_(serialize_(va(?:lue|rs))|deserialize|packet_(start|end)|add_vars)\\b",
    "(?i)\\bxhprof_(sample_)?((?:dis|en)able)\\b", "(?i)\\b(utf8_((?:de|en)code)|xml_(set_((notation|(end|start)_namespace|unparsed_entity)_decl_handler|(character_data|default|element|external_entity_ref|processing_instruction)_handler|object)|parse(_into_struct)?|parser_([gs]et_option|create(_ns)?|free)|error_string|get_(current_((column|line)_number|byte_index)|error_code)))\\b",
    "(?i)\\bxmlrpc_(server_(call_method|create|destroy|add_introspection_data|register_(introspection_callback|method))|is_fault|decode(_request)?|parse_method_descriptions|encode(_request)?|[gs]et_type)\\b",
    "(?i)\\bxmlwriter_((end|start|write)_(comment|cdata|dtd(_(attlist|entity|element))?|document|pi|attribute|element)|(start|write)_(attribute|element)_ns|write_raw|set_indent(_string)?|text|output_memory|open_(memory|uri)|full_end_element|flush|)\\b",
    "(?i)\\b(zlib_(decode|encode|get_coding_type)|readgzfile|gz(seek|compress|close|tell|inflate|open|decode|deflate|uncompress|puts|passthru|encode|eof|file|write|rewind|read|getc|getss?)|deflate_(add|init)|inflate_(add|get_(read_len|status)|init))\\b",
    "\\s+(?=switch\\b)", "\\bswitch\\b(?!\\s*\\(.*\\)\\s*:)", "(?<!:):(?!:)", "(?i)^\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(?=:(?!:))",
    "\\?:", "(?i)\\b(as)\\s+", "(?i)(\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*",
    "(\\$)((_(COOKIE|FILES|GET|POST|REQUEST))|arg([cv]))\\b", "(\\$)((GLOBALS|_(ENV|SERVER|SESSION)))",
    "(\\$)this\\b", "(?i)((\\$)(?<name>[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*))\\s*(?:(\\??->)\\s*(\\g<name>)|(\\[)(?:(\\d+)|((\\$)\\g<name>)|([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*))(]))?",
    "(?i)((\\$\\{)(?<name>[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(}))",
    "\\$\\{(?=.*?})",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  320
}
