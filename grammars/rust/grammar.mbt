///| Auto-generated grammar module for rust
///  Generated from rust.tmLanguage.json

///|
/// Get the rust grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.rust",
    name="rust",
    file_types=[],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("(<)(\\[)"),
    @lib.GrammarRule::simple(">"),
    @lib.GrammarRule::simple(
      "(\\$)((crate)|([A-Z]\\w*))(\\s*(:)\\s*(block|expr(?:_2021)?|ident|item|lifetime|literal|meta|pat(?:_param)?|path|stmt|tt|ty|vis)\\b)?",
    ),
    @lib.GrammarRule::simple(
      "(\\$)([a-z]\\w*)(\\s*(:)\\s*(block|expr(?:_2021)?|ident|item|lifetime|literal|meta|pat(?:_param)?|path|stmt|tt|ty|vis)\\b)?",
    ),
    @lib.GrammarRule::simple(
      "\\b(macro_rules!)\\s+(([0-9_a-z]+)|([A-Z][0-9_a-z]*))\\s+(\\{)",
    ),
    @lib.GrammarRule::simple(
      "(mod)\\s+((?:r#(?!crate|[Ss]elf|super))?[a-z][0-9A-Z_a-z]*)",
    ),
    @lib.GrammarRule::simple("\\b(extern)\\s+(crate)"),
    @lib.GrammarRule::simple(";"),
    @lib.GrammarRule::simple("\\b(use)\\s"),
    @lib.GrammarRule::simple("(#)(!?)(\\[)"),
    @lib.GrammarRule::simple("]"),
    @lib.GrammarRule::simple("/\\*\\*/"),
    @lib.GrammarRule::simple("/\\*\\*"),
    @lib.GrammarRule::simple("\\*/"),
    @lib.GrammarRule::simple("/\\*(?!\\*)"),
    @lib.GrammarRule::simple("(///).*$"),
    @lib.GrammarRule::simple("(//).*$"),
    @lib.GrammarRule::simple("\\b[A-Z]{2}[0-9A-Z_]*\\b"),
    @lib.GrammarRule::simple("\\b(const)\\s+([A-Z][0-9A-Z_a-z]*)\\b"),
    @lib.GrammarRule::simple(
      "\\b\\d[_\\d]*(\\.?)[_\\d]*(?:([Ee])([-+]?)([_\\d]+))?(f32|f64|i128|i16|i32|i64|i8|isize|u128|u16|u32|u64|u8|usize)?\\b",
    ),
    @lib.GrammarRule::simple(
      "\\b0x[A-F_a-f\\d]+(i128|i16|i32|i64|i8|isize|u128|u16|u32|u64|u8|usize)?\\b",
    ),
    @lib.GrammarRule::simple(
      "\\b0o[0-7_]+(i128|i16|i32|i64|i8|isize|u128|u16|u32|u64|u8|usize)?\\b",
    ),
    @lib.GrammarRule::simple(
      "\\b0b[01_]+(i128|i16|i32|i64|i8|isize|u128|u16|u32|u64|u8|usize)?\\b",
    ),
    @lib.GrammarRule::simple("\\b(true|false)\\b"),
    @lib.GrammarRule::simple(
      "(\\\\)(?:(x[0-7][A-Fa-f\\d])|(u(\\{)[A-Fa-f\\d]{4,6}(}))|.)",
    ),
    @lib.GrammarRule::simple("\\b(pub)(\\()"),
    @lib.GrammarRule::simple(
      "\\b(fn)\\s+((?:r#(?!crate|[Ss]elf|super))?[0-9A-Z_a-z]+)((\\()|(<))",
    ),
    @lib.GrammarRule::simple("(\\{)|(;)"),
    @lib.GrammarRule::simple(
      "((?:r#(?!crate|[Ss]elf|super))?[0-9A-Z_a-z]+)(\\()",
    ),
    @lib.GrammarRule::simple("\\)"),
    @lib.GrammarRule::simple(
      "((?:r#(?!crate|[Ss]elf|super))?[0-9A-Z_a-z]+)(?=::<.*>\\()",
    ),
    @lib.GrammarRule::simple("\\b(Some|None)\\b"),
    @lib.GrammarRule::simple("\\b(Ok|Err)\\b"),
    @lib.GrammarRule::simple("(\\{)[^\"{}]*(})"),
    @lib.GrammarRule::simple(
      "\\b(await|break|continue|do|else|for|if|loop|match|return|try|while|yield)\\b",
    ),
    @lib.GrammarRule::simple("\\b(extern|let|macro|mod)\\b"),
    @lib.GrammarRule::simple("\\b(const)\\b"),
    @lib.GrammarRule::simple("\\b(type)\\b"),
    @lib.GrammarRule::simple("\\b(enum)\\b"),
    @lib.GrammarRule::simple("\\b(trait)\\b"),
    @lib.GrammarRule::simple("\\b(struct)\\b"),
    @lib.GrammarRule::simple("\\b(abstract|static)\\b"),
    @lib.GrammarRule::simple(
      "\\b(as|async|become|box|dyn|move|final|gen|impl|in|override|priv|pub|ref|typeof|union|unsafe|unsized|use|virtual|where)\\b",
    ),
    @lib.GrammarRule::simple("\\bfn\\b"),
    @lib.GrammarRule::simple("\\bcrate\\b"),
    @lib.GrammarRule::simple("\\bmut\\b"),
    @lib.GrammarRule::simple("([\\^|]|\\|\\||&&|<<|>>|!)(?!=)"),
    @lib.GrammarRule::simple("&(?![\\&=])"),
    @lib.GrammarRule::simple("((?:[-%\\&*+/^|]|<<|>>)=)"),
    @lib.GrammarRule::simple("(?<![<>])=(?![=>])"),
    @lib.GrammarRule::simple("(=(=)?(?!>)|!=|<=|(?<!=)>=)"),
    @lib.GrammarRule::simple("(([%+]|(\\*(?!\\w)))(?!=))|(-(?!>))|(/(?!/))"),
    @lib.GrammarRule::simple(
      "(?:\\b|(?:(\\))|(])|(})))[\\t ]+([<>])[\\t ]+(?:\\b|(?:(\\()|(\\[)|(\\{)))",
    ),
    @lib.GrammarRule::simple("::"),
    @lib.GrammarRule::simple("(\\*)(?=\\w+)"),
    @lib.GrammarRule::simple("@"),
    @lib.GrammarRule::simple("\\.(?!\\.)"),
    @lib.GrammarRule::simple("\\.{2}([.=])?"),
    @lib.GrammarRule::simple(":(?!:)"),
    @lib.GrammarRule::simple("->|<-"),
    @lib.GrammarRule::simple("=>"),
    @lib.GrammarRule::simple("\\$"),
    @lib.GrammarRule::simple("\\?"),
    @lib.GrammarRule::simple("(')([A-Z_a-z][0-9A-Z_a-z]*)(?!')\\b"),
    @lib.GrammarRule::simple("(&)(')([A-Z_a-z][0-9A-Z_a-z]*)(?!')\\b"),
    @lib.GrammarRule::simple("\\b[Ss]elf\\b"),
    @lib.GrammarRule::simple("\\bsuper\\b"),
    @lib.GrammarRule::simple("(([_a-z][0-9A-Z_a-z]*!)|([A-Z_][0-9A-Z_a-z]*!))"),
    @lib.GrammarRule::simple(
      "(?<![0-9A-Z_a-z])([0-9A-Z_a-z]+)((?<!s(?:uper|elf))::)",
    ),
    @lib.GrammarRule::simple(","),
    @lib.GrammarRule::simple("[{}]"),
    @lib.GrammarRule::simple("[()]"),
    @lib.GrammarRule::simple("[]\\[]"),
    @lib.GrammarRule::simple("(?<!=)[<>]"),
    @lib.GrammarRule::simple("(b?)(\")"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("(b?r)(#*)(\")"),
    @lib.GrammarRule::simple("(\")(\\2)"),
    @lib.GrammarRule::simple("(b)?(')"),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple(
      "(?<![A-Za-z])(f32|f64|i128|i16|i32|i64|i8|isize|u128|u16|u32|u64|u8|usize)\\b",
    ),
    @lib.GrammarRule::simple("\\b(_?[A-Z][0-9A-Z_a-z]*)(<)"),
    @lib.GrammarRule::simple("\\b(bool|char|str)\\b"),
    @lib.GrammarRule::simple("\\b(trait)\\s+(_?[A-Z][0-9A-Z_a-z]*)\\b"),
    @lib.GrammarRule::simple("\\b(struct)\\s+(_?[A-Z][0-9A-Z_a-z]*)\\b"),
    @lib.GrammarRule::simple("\\b(enum)\\s+(_?[A-Z][0-9A-Z_a-z]*)\\b"),
    @lib.GrammarRule::simple("\\b(type)\\s+(_?[A-Z][0-9A-Z_a-z]*)\\b"),
    @lib.GrammarRule::simple("\\b_?[A-Z][0-9A-Z_a-z]*\\b(?!!)"),
    @lib.GrammarRule::simple(
      "\\b(?<!(?<!\\.)\\.)(?:r#(?!(crate|[Ss]elf|super)))?[0-9_a-z]+\\b",
    ),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "(<)(\\[)", ">", "(\\$)((crate)|([A-Z]\\w*))(\\s*(:)\\s*(block|expr(?:_2021)?|ident|item|lifetime|literal|meta|pat(?:_param)?|path|stmt|tt|ty|vis)\\b)?",
    "(\\$)([a-z]\\w*)(\\s*(:)\\s*(block|expr(?:_2021)?|ident|item|lifetime|literal|meta|pat(?:_param)?|path|stmt|tt|ty|vis)\\b)?",
    "\\b(macro_rules!)\\s+(([0-9_a-z]+)|([A-Z][0-9_a-z]*))\\s+(\\{)", "(mod)\\s+((?:r#(?!crate|[Ss]elf|super))?[a-z][0-9A-Z_a-z]*)",
    "\\b(extern)\\s+(crate)", ";", "\\b(use)\\s", "(#)(!?)(\\[)", "]", "/\\*\\*/",
    "/\\*\\*", "\\*/", "/\\*(?!\\*)", "(///).*$", "(//).*$", "\\b[A-Z]{2}[0-9A-Z_]*\\b",
    "\\b(const)\\s+([A-Z][0-9A-Z_a-z]*)\\b", "\\b\\d[_\\d]*(\\.?)[_\\d]*(?:([Ee])([-+]?)([_\\d]+))?(f32|f64|i128|i16|i32|i64|i8|isize|u128|u16|u32|u64|u8|usize)?\\b",
    "\\b0x[A-F_a-f\\d]+(i128|i16|i32|i64|i8|isize|u128|u16|u32|u64|u8|usize)?\\b",
    "\\b0o[0-7_]+(i128|i16|i32|i64|i8|isize|u128|u16|u32|u64|u8|usize)?\\b", "\\b0b[01_]+(i128|i16|i32|i64|i8|isize|u128|u16|u32|u64|u8|usize)?\\b",
    "\\b(true|false)\\b", "(\\\\)(?:(x[0-7][A-Fa-f\\d])|(u(\\{)[A-Fa-f\\d]{4,6}(}))|.)",
    "\\b(pub)(\\()", "\\b(fn)\\s+((?:r#(?!crate|[Ss]elf|super))?[0-9A-Z_a-z]+)((\\()|(<))",
    "(\\{)|(;)", "((?:r#(?!crate|[Ss]elf|super))?[0-9A-Z_a-z]+)(\\()", "\\)", "((?:r#(?!crate|[Ss]elf|super))?[0-9A-Z_a-z]+)(?=::<.*>\\()",
    "\\b(Some|None)\\b", "\\b(Ok|Err)\\b", "(\\{)[^\"{}]*(})", "\\b(await|break|continue|do|else|for|if|loop|match|return|try|while|yield)\\b",
    "\\b(extern|let|macro|mod)\\b", "\\b(const)\\b", "\\b(type)\\b", "\\b(enum)\\b",
    "\\b(trait)\\b", "\\b(struct)\\b", "\\b(abstract|static)\\b", "\\b(as|async|become|box|dyn|move|final|gen|impl|in|override|priv|pub|ref|typeof|union|unsafe|unsized|use|virtual|where)\\b",
    "\\bfn\\b", "\\bcrate\\b", "\\bmut\\b", "([\\^|]|\\|\\||&&|<<|>>|!)(?!=)", "&(?![\\&=])",
    "((?:[-%\\&*+/^|]|<<|>>)=)", "(?<![<>])=(?![=>])", "(=(=)?(?!>)|!=|<=|(?<!=)>=)",
    "(([%+]|(\\*(?!\\w)))(?!=))|(-(?!>))|(/(?!/))", "(?:\\b|(?:(\\))|(])|(})))[\\t ]+([<>])[\\t ]+(?:\\b|(?:(\\()|(\\[)|(\\{)))",
    "::", "(\\*)(?=\\w+)", "@", "\\.(?!\\.)", "\\.{2}([.=])?", ":(?!:)", "->|<-",
    "=>", "\\$", "\\?", "(')([A-Z_a-z][0-9A-Z_a-z]*)(?!')\\b", "(&)(')([A-Z_a-z][0-9A-Z_a-z]*)(?!')\\b",
    "\\b[Ss]elf\\b", "\\bsuper\\b", "(([_a-z][0-9A-Z_a-z]*!)|([A-Z_][0-9A-Z_a-z]*!))",
    "(?<![0-9A-Z_a-z])([0-9A-Z_a-z]+)((?<!s(?:uper|elf))::)", ",", "[{}]", "[()]",
    "[]\\[]", "(?<!=)[<>]", "(b?)(\")", "\"", "(b?r)(#*)(\")", "(\")(\\2)", "(b)?(')",
    "'", "(?<![A-Za-z])(f32|f64|i128|i16|i32|i64|i8|isize|u128|u16|u32|u64|u8|usize)\\b",
    "\\b(_?[A-Z][0-9A-Z_a-z]*)(<)", "\\b(bool|char|str)\\b", "\\b(trait)\\s+(_?[A-Z][0-9A-Z_a-z]*)\\b",
    "\\b(struct)\\s+(_?[A-Z][0-9A-Z_a-z]*)\\b", "\\b(enum)\\s+(_?[A-Z][0-9A-Z_a-z]*)\\b",
    "\\b(type)\\s+(_?[A-Z][0-9A-Z_a-z]*)\\b", "\\b_?[A-Z][0-9A-Z_a-z]*\\b(?!!)",
    "\\b(?<!(?<!\\.)\\.)(?:r#(?!(crate|[Ss]elf|super)))?[0-9_a-z]+\\b",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  89
}
