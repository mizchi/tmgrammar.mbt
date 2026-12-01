///| Auto-generated grammar module for make
///  Generated from make.tmLanguage.json

///|
/// Get the make grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.makefile",
    name="make",
    file_types=[],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("(?<=\\{)(?!})"),
    @lib.GrammarRule::simple("(?=}|((?<!\\\\)\\n))"),
    @lib.GrammarRule::simple("\\\\\\n"),
    @lib.GrammarRule::simple("(?<=\\()(?!\\))"),
    @lib.GrammarRule::simple("(?=\\)|((?<!\\\\)\\n))"),
    @lib.GrammarRule::simple("\\{"),
    @lib.GrammarRule::simple("}"),
    @lib.GrammarRule::simple(
      "(?<=\\{)(MAKEFILES|VPATH|SHELL|MAKESHELL|MAKE|MAKELEVEL|MAKEFLAGS|MAKECMDGOALS|CURDIR|SUFFIXES|\\.LIBPATTERNS)(?=\\s*})",
    ),
    @lib.GrammarRule::simple(
      "(?<=\\()(MAKEFILES|VPATH|SHELL|MAKESHELL|MAKE|MAKELEVEL|MAKEFLAGS|MAKECMDGOALS|CURDIR|SUFFIXES|\\.LIBPATTERNS)(?=\\s*\\))",
    ),
    @lib.GrammarRule::simple(","),
    @lib.GrammarRule::simple("(^ +)?((?<!\\\\)(\\\\\\\\)*)(?=#)"),
    @lib.GrammarRule::simple("(?!\\G)"),
    @lib.GrammarRule::simple("#"),
    @lib.GrammarRule::simple("(?=[^\\\\])$"),
    @lib.GrammarRule::simple("^ *([-s]?include)\\b"),
    @lib.GrammarRule::simple("^"),
    @lib.GrammarRule::simple("%"),
    @lib.GrammarRule::simple("^ *(vpath)\\b"),
    @lib.GrammarRule::simple(
      "^\\s*(?:(override)\\s*)?(define)\\s*(\\S+)\\s*([+:?]??=)?(?=\\s)",
    ),
    @lib.GrammarRule::simple("^\\s*(endef)\\b"),
    @lib.GrammarRule::simple("\\G(?!\\n)"),
    @lib.GrammarRule::simple("^ *(export)\\b"),
    @lib.GrammarRule::simple("\\S+"),
    @lib.GrammarRule::simple("^ *(override|private)\\b"),
    @lib.GrammarRule::simple("^ *(un(?:export|define))\\b"),
    @lib.GrammarRule::simple("^\\s*(ifn??(?:eq|def))(?=\\s)"),
    @lib.GrammarRule::simple("^\\s*(endif)\\b"),
    @lib.GrammarRule::simple("\\G"),
    @lib.GrammarRule::simple("^\\s*else(?=\\s)\\s*(ifn??(?:eq|def))*(?=\\s)"),
    @lib.GrammarRule::simple("(?<=\\{)(origin|flavor)\\s(?=[^}\\s]+\\s*})"),
    @lib.GrammarRule::simple("(?=})"),
    @lib.GrammarRule::simple("(?<=\\()(origin|flavor)\\s(?=[^)\\s]+\\s*\\))"),
    @lib.GrammarRule::simple("(?=\\))"),
    @lib.GrammarRule::simple(
      "(?<=\\{)(subst|patsubst|strip|findstring|filter(-out)?|sort|word(list)?|firstword|lastword|dir|notdir|suffix|basename|addsuffix|addprefix|join|wildcard|realpath|abspath|info|error|warning|shell|foreach|if|or|and|call|eval|value|file|guile)\\s",
    ),
    @lib.GrammarRule::simple("[%*]"),
    @lib.GrammarRule::simple(
      "(?<=\\()(subst|patsubst|strip|findstring|filter(-out)?|sort|word(list)?|firstword|lastword|dir|notdir|suffix|basename|addsuffix|addprefix|join|wildcard|realpath|abspath|info|error|warning|shell|foreach|if|or|and|call|eval|value|file|guile)\\s",
    ),
    @lib.GrammarRule::simple("\\("),
    @lib.GrammarRule::simple("\\)"),
    @lib.GrammarRule::simple("^\\t([-+@]*)"),
    @lib.GrammarRule::simple("[^\\\\]$"),
    @lib.GrammarRule::simple("\\$[^(){}]"),
    @lib.GrammarRule::simple("^(?!\\t)([^:]*)(:)(?!=)"),
    @lib.GrammarRule::simple(
      "^\\s*(\\.(PHONY|SUFFIXES|DEFAULT|PRECIOUS|INTERMEDIATE|SECONDARY|SECONDEXPANSION|DELETE_ON_ERROR|IGNORE|LOW_RESOLUTION_TIME|SILENT|EXPORT_ALL_VARIABLES|NOTPARALLEL|ONESHELL|POSIX))\\s*$",
    ),
    @lib.GrammarRule::simple("(?=\\S)"),
    @lib.GrammarRule::simple("(?=\\s|$)"),
    @lib.GrammarRule::simple(
      "(^ *|\\G\\s*)([^#:=\\s]+)\\s*((?:(?<![!+:?])|[!+:?])=)",
    ),
    @lib.GrammarRule::simple("\\n"),
    @lib.GrammarRule::simple("\\$\\{"),
    @lib.GrammarRule::simple("}|((?<!\\\\)\\n)"),
    @lib.GrammarRule::simple("\\$\\("),
    @lib.GrammarRule::simple("\\)|((?<!\\\\)\\n)"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "(?<=\\{)(?!})", "(?=}|((?<!\\\\)\\n))", "\\\\\\n", "(?<=\\()(?!\\))", "(?=\\)|((?<!\\\\)\\n))",
    "\\{", "}", "(?<=\\{)(MAKEFILES|VPATH|SHELL|MAKESHELL|MAKE|MAKELEVEL|MAKEFLAGS|MAKECMDGOALS|CURDIR|SUFFIXES|\\.LIBPATTERNS)(?=\\s*})",
    "(?<=\\()(MAKEFILES|VPATH|SHELL|MAKESHELL|MAKE|MAKELEVEL|MAKEFLAGS|MAKECMDGOALS|CURDIR|SUFFIXES|\\.LIBPATTERNS)(?=\\s*\\))",
    ",", "(^ +)?((?<!\\\\)(\\\\\\\\)*)(?=#)", "(?!\\G)", "#", "(?=[^\\\\])$", "^ *([-s]?include)\\b",
    "^", "%", "^ *(vpath)\\b", "^\\s*(?:(override)\\s*)?(define)\\s*(\\S+)\\s*([+:?]??=)?(?=\\s)",
    "^\\s*(endef)\\b", "\\G(?!\\n)", "^ *(export)\\b", "\\S+", "^ *(override|private)\\b",
    "^ *(un(?:export|define))\\b", "^\\s*(ifn??(?:eq|def))(?=\\s)", "^\\s*(endif)\\b",
    "\\G", "^\\s*else(?=\\s)\\s*(ifn??(?:eq|def))*(?=\\s)", "(?<=\\{)(origin|flavor)\\s(?=[^}\\s]+\\s*})",
    "(?=})", "(?<=\\()(origin|flavor)\\s(?=[^)\\s]+\\s*\\))", "(?=\\))", "(?<=\\{)(subst|patsubst|strip|findstring|filter(-out)?|sort|word(list)?|firstword|lastword|dir|notdir|suffix|basename|addsuffix|addprefix|join|wildcard|realpath|abspath|info|error|warning|shell|foreach|if|or|and|call|eval|value|file|guile)\\s",
    "[%*]", "(?<=\\()(subst|patsubst|strip|findstring|filter(-out)?|sort|word(list)?|firstword|lastword|dir|notdir|suffix|basename|addsuffix|addprefix|join|wildcard|realpath|abspath|info|error|warning|shell|foreach|if|or|and|call|eval|value|file|guile)\\s",
    "\\(", "\\)", "^\\t([-+@]*)", "[^\\\\]$", "\\$[^(){}]", "^(?!\\t)([^:]*)(:)(?!=)",
    "^\\s*(\\.(PHONY|SUFFIXES|DEFAULT|PRECIOUS|INTERMEDIATE|SECONDARY|SECONDEXPANSION|DELETE_ON_ERROR|IGNORE|LOW_RESOLUTION_TIME|SILENT|EXPORT_ALL_VARIABLES|NOTPARALLEL|ONESHELL|POSIX))\\s*$",
    "(?=\\S)", "(?=\\s|$)", "(^ *|\\G\\s*)([^#:=\\s]+)\\s*((?:(?<![!+:?])|[!+:?])=)",
    "\\n", "\\$\\{", "}|((?<!\\\\)\\n)", "\\$\\(", "\\)|((?<!\\\\)\\n)",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  51
}
