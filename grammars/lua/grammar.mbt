///| Auto-generated grammar module for lua
///  Generated from lua.tmLanguage.json

///|
/// Get the lua grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.lua",
    name="lua",
    file_types=[],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("\\b(?:(local)\\s+)?(function)\\b(?![,:])"),
    @lib.GrammarRule::simple("(?<=[-\\]\"')\\[{}])"),
    @lib.GrammarRule::simple("(\\()"),
    @lib.GrammarRule::simple("(\\))|(?=[-\\]\"'.\\[{}])"),
    @lib.GrammarRule::simple("[A-Z_a-z][0-9A-Z_a-z]*"),
    @lib.GrammarRule::simple(","),
    @lib.GrammarRule::simple(":"),
    @lib.GrammarRule::simple("(?=[),])"),
    @lib.GrammarRule::simple("\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b\\s*(?=:)"),
    @lib.GrammarRule::simple("\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b"),
    @lib.GrammarRule::simple(
      "(?<![.\\w\\d])0[Xx]\\h+(\\.\\h*)?([Ee]-?\\d*)?([Pp][-+]\\d+)?",
    ),
    @lib.GrammarRule::simple(
      "(?<![.\\w\\d])0[Xx]\\.\\h+([Ee]-?\\d*)?([Pp][-+]\\d+)?",
    ),
    @lib.GrammarRule::simple("(?<![.\\w\\d])0[Xx]\\h+(?![.0-9EPep])"),
    @lib.GrammarRule::simple("(?<![.\\w\\d])\\d+(\\.\\d*)?([Ee]-?\\d*)?"),
    @lib.GrammarRule::simple("(?<![.\\w\\d])\\.\\d+([Ee]-?\\d*)?"),
    @lib.GrammarRule::simple("(?<![.\\w\\d])\\d+(?![.0-9EPep])"),
    @lib.GrammarRule::simple("\\A(#!).*$\\n?"),
    @lib.GrammarRule::simple("\\b(goto)\\s+([A-Z_a-z][0-9A-Z_a-z]*)"),
    @lib.GrammarRule::simple("(::)\\s*[A-Z_a-z][0-9A-Z_a-z]*\\s*(::)"),
    @lib.GrammarRule::simple("<\\s*(c(?:onst|lose))\\s*>"),
    @lib.GrammarRule::simple("<[*A-Z_a-z][-*.0-9A-Z_a-z]*>"),
    @lib.GrammarRule::simple(
      "\\b(break|do|else|for|if|elseif|goto|return|then|repeat|while|until|end|in)\\b",
    ),
    @lib.GrammarRule::simple("\\b(local)\\b"),
    @lib.GrammarRule::simple("\\b(function)\\b(?![,:])"),
    @lib.GrammarRule::simple(
      "(?<![^.]\\.|:)\\b(false|nil(?!:)|true|_ENV|_G|_VERSION|math\\.(pi|huge|maxinteger|mininteger)|utf8\\.charpattern|io\\.(std(?:in|out|err))|package\\.(config|cpath|loaded|loaders|path|preload|searchers))\\b|(?<!\\.)\\.{3}(?!\\.)",
    ),
    @lib.GrammarRule::simple("(?<![^.]\\.|:)\\b(self)\\b"),
    @lib.GrammarRule::simple(
      "(?<![^.]\\.|:)\\b(assert|collectgarbage|dofile|error|getfenv|getmetatable|ipairs|load|loadfile|loadstring|module|next|pairs|pcall|print|rawequal|rawget|rawlen|rawset|require|select|setfenv|setmetatable|tonumber|tostring|type|unpack|xpcall)\\b(?!\\s*=(?!=))",
    ),
    @lib.GrammarRule::simple("(?<![^.]\\.|:)\\b(async)\\b(?!\\s*=(?!=))"),
    @lib.GrammarRule::simple("\\b(and|or|not|\\|\\||&&|!)\\b"),
    @lib.GrammarRule::simple(
      "\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b(?=\\s*(?:[\"'({]|\\[\\[))",
    ),
    @lib.GrammarRule::simple("\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b(?=\\s*\\??:)"),
    @lib.GrammarRule::simple(
      "(?<=[^.]\\.|:)\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b(?!\\s*=\\s*\\b(function)\\b)",
    ),
    @lib.GrammarRule::simple(
      "\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b(?!\\s*=\\s*\\b(function)\\b)",
    ),
    @lib.GrammarRule::simple(
      "\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b(?=\\s*=\\s*\\b(function)\\b)",
    ),
    @lib.GrammarRule::simple(
      "[-#%*+/^]|==?|~=|!=|<=?|>=?|(?<!\\.)\\.{2}(?!\\.)",
    ),
    @lib.GrammarRule::simple("(^[\\t ]+)?(?=--)"),
    @lib.GrammarRule::simple("(?!\\G)((?!^)[\\t ]+\\n)?"),
    @lib.GrammarRule::simple("--\\[(=*)\\[@@@"),
    @lib.GrammarRule::simple("(--)?]\\1]"),
    @lib.GrammarRule::simple("--\\[(=*)\\["),
    @lib.GrammarRule::simple("----"),
    @lib.GrammarRule::simple("\\n"),
    @lib.GrammarRule::simple("---"),
    @lib.GrammarRule::simple("--"),
    @lib.GrammarRule::simple("/\\*"),
    @lib.GrammarRule::simple("\\*/"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@class"),
    @lib.GrammarRule::simple("(?=[\\n#@])"),
    @lib.GrammarRule::simple("\\b([*A-Z_a-z][-*.0-9A-Z_a-z]*)"),
    @lib.GrammarRule::simple("[,:]"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@enum"),
    @lib.GrammarRule::simple("(?=\\n)"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@type"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@alias"),
    @lib.GrammarRule::simple("(?=[\\n#])"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*(@operator)\\s*(\\b[a-z]+)?"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@cast"),
    @lib.GrammarRule::simple("([+-|])"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@param"),
    @lib.GrammarRule::simple("\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b(\\??)"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@return"),
    @lib.GrammarRule::simple("\\?"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@field"),
    @lib.GrammarRule::simple("(\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b|(\\[))(\\??)"),
    @lib.GrammarRule::simple("]"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@generic"),
    @lib.GrammarRule::simple("(?=\\n)|(,)"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@vararg"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@overload"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@deprecated"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@meta"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@private"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@protected"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@package"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@version"),
    @lib.GrammarRule::simple("\\b(5\\.1|5\\.2|5\\.3|5\\.4|JIT)\\b"),
    @lib.GrammarRule::simple("[,<>]"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@see"),
    @lib.GrammarRule::simple("#"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@diagnostic"),
    @lib.GrammarRule::simple("([-0-9A-Z_a-z]+)[\\t ]*(:)?"),
    @lib.GrammarRule::simple("\\b([*A-Z_a-z][-0-9A-Z_a-z]*)"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@module"),
    @lib.GrammarRule::simple("(?<=---)[\\t ]*@(async|nodiscard)"),
    @lib.GrammarRule::simple("(?<=---)\\|\\s*[+>]?"),
    @lib.GrammarRule::simple("\\bfun\\b"),
    @lib.GrammarRule::simple("(?=[#\\s])"),
    @lib.GrammarRule::simple("[(),:?][\\t ]*"),
    @lib.GrammarRule::simple(
      "([A-Z_a-z][-\\]*,.0-9<>A-\\[_a-z]*)(?<!,)[\\t ]*(?=\\??:)",
    ),
    @lib.GrammarRule::simple("\\basync\\b"),
    @lib.GrammarRule::simple("[,:?`{|}][\\t ]*"),
    @lib.GrammarRule::simple("(?=[\"'*.A-\\[_a-z])"),
    @lib.GrammarRule::simple("(?=[#),:?|}\\s])"),
    @lib.GrammarRule::simple("([-\\]*,.0-9<>A-\\[_a-z]+)(?<!,)[\\t ]*"),
    @lib.GrammarRule::simple("(\\.\\.\\.)[\\t ]*"),
    @lib.GrammarRule::simple("\\\\[\\n\"'\\\\abfnrtv]"),
    @lib.GrammarRule::simple("\\\\z[\\t\\n ]*"),
    @lib.GrammarRule::simple("\\\\\\d{1,3}"),
    @lib.GrammarRule::simple("\\\\x\\h\\h"),
    @lib.GrammarRule::simple("\\\\u\\{\\h+}"),
    @lib.GrammarRule::simple("\\\\."),
    @lib.GrammarRule::simple(
      "\\G[\\t ]*(@)(alias|annotation|author|charset|class|classmod|comment|constructor|copyright|description|example|export|factory|field|file|fixme|function|include|lfunction|license|local|module|name|param|pragma|private|raise|release|return|script|section|see|set|static|submodule|summary|tfield|thread|tparam|treturn|todo|topic|type|usage|warning|within)\\b",
    ),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple("'[\\t ]*|(?=\\n)"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("\"[\\t ]*|(?=\\n)"),
    @lib.GrammarRule::simple("`"),
    @lib.GrammarRule::simple("`[\\t ]*|(?=\\n)"),
    @lib.GrammarRule::simple("(?<=\\.cdef)\\s*(\\[(=*)\\[)"),
    @lib.GrammarRule::simple("(]\\2])[\\t ]*"),
    @lib.GrammarRule::simple("(?<!--)\\[(=*)\\["),
    @lib.GrammarRule::simple("]\\1][\\t ]*"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "\\b(?:(local)\\s+)?(function)\\b(?![,:])", "(?<=[-\\]\"')\\[{}])", "(\\()",
    "(\\))|(?=[-\\]\"'.\\[{}])", "[A-Z_a-z][0-9A-Z_a-z]*", ",", ":", "(?=[),])",
    "\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b\\s*(?=:)", "\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b",
    "(?<![.\\w\\d])0[Xx]\\h+(\\.\\h*)?([Ee]-?\\d*)?([Pp][-+]\\d+)?", "(?<![.\\w\\d])0[Xx]\\.\\h+([Ee]-?\\d*)?([Pp][-+]\\d+)?",
    "(?<![.\\w\\d])0[Xx]\\h+(?![.0-9EPep])", "(?<![.\\w\\d])\\d+(\\.\\d*)?([Ee]-?\\d*)?",
    "(?<![.\\w\\d])\\.\\d+([Ee]-?\\d*)?", "(?<![.\\w\\d])\\d+(?![.0-9EPep])", "\\A(#!).*$\\n?",
    "\\b(goto)\\s+([A-Z_a-z][0-9A-Z_a-z]*)", "(::)\\s*[A-Z_a-z][0-9A-Z_a-z]*\\s*(::)",
    "<\\s*(c(?:onst|lose))\\s*>", "<[*A-Z_a-z][-*.0-9A-Z_a-z]*>", "\\b(break|do|else|for|if|elseif|goto|return|then|repeat|while|until|end|in)\\b",
    "\\b(local)\\b", "\\b(function)\\b(?![,:])", "(?<![^.]\\.|:)\\b(false|nil(?!:)|true|_ENV|_G|_VERSION|math\\.(pi|huge|maxinteger|mininteger)|utf8\\.charpattern|io\\.(std(?:in|out|err))|package\\.(config|cpath|loaded|loaders|path|preload|searchers))\\b|(?<!\\.)\\.{3}(?!\\.)",
    "(?<![^.]\\.|:)\\b(self)\\b", "(?<![^.]\\.|:)\\b(assert|collectgarbage|dofile|error|getfenv|getmetatable|ipairs|load|loadfile|loadstring|module|next|pairs|pcall|print|rawequal|rawget|rawlen|rawset|require|select|setfenv|setmetatable|tonumber|tostring|type|unpack|xpcall)\\b(?!\\s*=(?!=))",
    "(?<![^.]\\.|:)\\b(async)\\b(?!\\s*=(?!=))", "\\b(and|or|not|\\|\\||&&|!)\\b",
    "\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b(?=\\s*(?:[\"'({]|\\[\\[))", "\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b(?=\\s*\\??:)",
    "(?<=[^.]\\.|:)\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b(?!\\s*=\\s*\\b(function)\\b)",
    "\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b(?!\\s*=\\s*\\b(function)\\b)", "\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b(?=\\s*=\\s*\\b(function)\\b)",
    "[-#%*+/^]|==?|~=|!=|<=?|>=?|(?<!\\.)\\.{2}(?!\\.)", "(^[\\t ]+)?(?=--)", "(?!\\G)((?!^)[\\t ]+\\n)?",
    "--\\[(=*)\\[@@@", "(--)?]\\1]", "--\\[(=*)\\[", "----", "\\n", "---", "--",
    "/\\*", "\\*/", "(?<=---)[\\t ]*@class", "(?=[\\n#@])", "\\b([*A-Z_a-z][-*.0-9A-Z_a-z]*)",
    "[,:]", "(?<=---)[\\t ]*@enum", "(?=\\n)", "(?<=---)[\\t ]*@type", "(?<=---)[\\t ]*@alias",
    "(?=[\\n#])", "(?<=---)[\\t ]*(@operator)\\s*(\\b[a-z]+)?", "(?<=---)[\\t ]*@cast",
    "([+-|])", "(?<=---)[\\t ]*@param", "\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b(\\??)", "(?<=---)[\\t ]*@return",
    "\\?", "(?<=---)[\\t ]*@field", "(\\b([A-Z_a-z][0-9A-Z_a-z]*)\\b|(\\[))(\\??)",
    "]", "(?<=---)[\\t ]*@generic", "(?=\\n)|(,)", "(?<=---)[\\t ]*@vararg", "(?<=---)[\\t ]*@overload",
    "(?<=---)[\\t ]*@deprecated", "(?<=---)[\\t ]*@meta", "(?<=---)[\\t ]*@private",
    "(?<=---)[\\t ]*@protected", "(?<=---)[\\t ]*@package", "(?<=---)[\\t ]*@version",
    "\\b(5\\.1|5\\.2|5\\.3|5\\.4|JIT)\\b", "[,<>]", "(?<=---)[\\t ]*@see", "#", "(?<=---)[\\t ]*@diagnostic",
    "([-0-9A-Z_a-z]+)[\\t ]*(:)?", "\\b([*A-Z_a-z][-0-9A-Z_a-z]*)", "(?<=---)[\\t ]*@module",
    "(?<=---)[\\t ]*@(async|nodiscard)", "(?<=---)\\|\\s*[+>]?", "\\bfun\\b", "(?=[#\\s])",
    "[(),:?][\\t ]*", "([A-Z_a-z][-\\]*,.0-9<>A-\\[_a-z]*)(?<!,)[\\t ]*(?=\\??:)",
    "\\basync\\b", "[,:?`{|}][\\t ]*", "(?=[\"'*.A-\\[_a-z])", "(?=[#),:?|}\\s])",
    "([-\\]*,.0-9<>A-\\[_a-z]+)(?<!,)[\\t ]*", "(\\.\\.\\.)[\\t ]*", "\\\\[\\n\"'\\\\abfnrtv]",
    "\\\\z[\\t\\n ]*", "\\\\\\d{1,3}", "\\\\x\\h\\h", "\\\\u\\{\\h+}", "\\\\.", "\\G[\\t ]*(@)(alias|annotation|author|charset|class|classmod|comment|constructor|copyright|description|example|export|factory|field|file|fixme|function|include|lfunction|license|local|module|name|param|pragma|private|raise|release|return|script|section|see|set|static|submodule|summary|tfield|thread|tparam|treturn|todo|topic|type|usage|warning|within)\\b",
    "'", "'[\\t ]*|(?=\\n)", "\"", "\"[\\t ]*|(?=\\n)", "`", "`[\\t ]*|(?=\\n)",
    "(?<=\\.cdef)\\s*(\\[(=*)\\[)", "(]\\2])[\\t ]*", "(?<!--)\\[(=*)\\[", "]\\1][\\t ]*",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  112
}
