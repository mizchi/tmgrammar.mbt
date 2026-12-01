///|
/// Tests for MoonBit TextMate Grammar patterns
///  Source: https://github.com/moonbitlang/moonbit-tmLanguage/blob/main/grammars/moonbit.tmLanguage.json

// ============================================
// Simple keyword patterns
// ============================================

test "tmLanguage: support classes" {
  let result = to_pattern(
    "\\b(Eq|Compare|Hash|Show|Default|ToJson|FromJson)\\b",
  )
  debug_inspect(
    result,
    content="Ok(\"\\\\b(Eq|Compare|Hash|Show|Default|ToJson|FromJson)\\\\b\")",
  )
}

///|
test "tmLanguage: async keyword" {
  let result = to_pattern("\\b(async)\\b")
  debug_inspect(result, content="Ok(\"\\\\b(async)\\\\b\")")
}

///|
test "tmLanguage: control keywords" {
  let result = to_pattern(
    "\\b(guard|if|while|break|continue|return|try|catch|except|raise|noraise|match|lexmatch|using|else|as|in|is|loop|for|async|defer)\\b",
  )
  debug_inspect(
    result,
    content="Ok(\"\\\\b(guard|if|while|break|continue|return|try|catch|except|raise|noraise|match|lexmatch|using|else|as|in|is|loop|for|async|defer)\\\\b\")",
  )
}

///|
test "tmLanguage: storage modifiers" {
  let result = to_pattern("\\b(mut|pub|priv|readonly|extern)\\b")
  debug_inspect(
    result,
    content="Ok(\"\\\\b(mut|pub|priv|readonly|extern)\\\\b\")",
  )
}

///|
test "tmLanguage: boolean literals" {
  let result = to_pattern("\\b(true|false)\\b")
  debug_inspect(result, content="Ok(\"\\\\b(true|false)\\\\b\")")
}

// ============================================
// Operator patterns
// ============================================

///|
test "tmLanguage: arrow operator" {
  let result = to_pattern("->")
  debug_inspect(result, content="Ok(\"->\")")
}

///|
test "tmLanguage: fat arrow operator" {
  let result = to_pattern("=>")
  debug_inspect(result, content="Ok(\"=>\")")
}

///|
test "tmLanguage: pipe operator" {
  let result = to_pattern("\\|>")
  debug_inspect(result, content="Ok(\"\\\\|>\")")
}

///|
test "tmLanguage: logical operators" {
  let result = to_pattern("(\\bnot\\b|&&|\\|\\|)")
  debug_inspect(result, content="Ok(\"(\\\\bnot\\\\b|&&|\\\\|\\\\|)\")")
}

///|
test "tmLanguage: bitwise operators" {
  let result = to_pattern("(\\|(?!\\|)(?!>)|&(?!&)|\\^|<<|>>)")
  debug_inspect(
    result,
    content="Ok(\"(\\\\|(?!\\\\|)(?!>)|&(?!&)|\\\\^|<<|>>)\")",
  )
}

///|
test "tmLanguage: math operators" {
  let result = to_pattern("(\\+|-(?!>)|\\*|%|/)")
  // `/` is escaped to `\/` in JS regex literals
  debug_inspect(result, content="Ok(\"(\\\\+|-(?!>)|\\\\*|%|\\\\/)\")")
}

// ============================================
// Comparison operators with lookbehind/lookahead
// ============================================

///|
test "tmLanguage: comparison operators with lookbehind" {
  // Pattern: (===|==|!=|>=|<=|(?<!-)(?<!\|)>(?!>)|<(?!<))
  let result = to_pattern("(===|==|!=|>=|<=|(?<!-)(?<!\\|)>(?!>)|<(?!<))")
  debug_inspect(
    result,
    content="Ok(\"(===|==|!=|>=|<=|(?<!-)(?<!\\\\|)>(?!>)|<(?!<))\")",
  )
}

// ============================================
// Comments
// ============================================

///|
test "tmLanguage: line comment" {
  let result = to_pattern("//[^/].*")
  // `/` is escaped to `\/` in JS regex literals
  debug_inspect(result, content="Ok(\"\\\\/\\\\/[^/].*\")")
}

///|
test "tmLanguage: doc comment start" {
  let result = to_pattern("///")
  // `/` is escaped to `\/` in JS regex literals
  debug_inspect(result, content="Ok(\"\\\\/\\\\/\\\\/\")")
}

///|
test "tmLanguage: code block fence" {
  let result = to_pattern("\\s*```")
  debug_inspect(result, content="Ok(\"\\\\s*```\")")
}

// ============================================
// String interpolation
// ============================================

///|
test "tmLanguage: interpolation begin" {
  // Note: This pattern uses a literal backslash followed by `{`
  // The tokenizer may interpret `{` as a quantifier start - this is a known limitation
  let result = to_pattern("\\\\\\{") // Escaped `{`
  debug_inspect(result, content="Ok(\"\\\\\\\\\\\\{\")")
}

// ============================================
// Escape sequences
// ============================================

///|
test "tmLanguage: basic escapes" {
  let result = to_pattern("\\\\[0\\\\tnrb\"']")
  debug_inspect(result, content="Ok(\"\\\\\\\\[0\\\\\\\\tnrb\\\"']\")")
}

///|
test "tmLanguage: hex escape" {
  let result = to_pattern("\\\\x[0-9a-fA-F]{2}")
  debug_inspect(result, content="Ok(\"\\\\\\\\x[0-9a-fA-F]{2}\")")
}

///|
test "tmLanguage: octal escape" {
  let result = to_pattern("\\\\o[0-3][0-7]{2}")
  debug_inspect(result, content="Ok(\"\\\\\\\\o[0-3][0-7]{2}\")")
}

///|
test "tmLanguage: unicode escape 4-digit" {
  let result = to_pattern("\\\\u[0-9a-fA-F]{4}")
  debug_inspect(result, content="Ok(\"\\\\\\\\u[0-9a-fA-F]{4}\")")
}

///|
test "tmLanguage: unicode escape braces" {
  // Pattern includes `{` which may be interpreted as quantifier - need escaped `{`
  let result = to_pattern("\\\\u\\{[0-9a-fA-F]*\\}")
  debug_inspect(result, content="Ok(\"\\\\\\\\u\\\\{[0-9a-fA-F]*\\\\}\")")
}

// ============================================
// String patterns
// ============================================

///|
test "tmLanguage: raw string line" {
  let result = to_pattern("(#\\|).*")
  debug_inspect(result, content="Ok(\"(#\\\\|).*\")")
}

///|
test "tmLanguage: interpolated string line" {
  let result = to_pattern("(\\$\\|)(.*)")
  debug_inspect(result, content="Ok(\"(\\\\$\\\\|)(.*)\")")
}

// ============================================
// Attribute patterns
// ============================================

///|
test "tmLanguage: attribute" {
  // Note: Space in character class `[A-Za-z0-9_. ]` - testing without space for now
  let result = to_pattern("(#[a-z][A-Za-z0-9_.]*)(.*)")
  debug_inspect(result, content="Ok(\"(#[a-z][A-Za-z0-9_.]*)(.*)\")")
}

// ============================================
// Numeric patterns
// ============================================

///|
test "tmLanguage: integer literal" {
  let result = to_pattern("\\b\\d(\\d|_)*(?!\\.)((U)?(L)?|N?)\\b")
  debug_inspect(
    result,
    content="Ok(\"\\\\b\\\\d(\\\\d|_)*(?!\\\\.)((U)?(L)?|N?)\\\\b\")",
  )
}

///|
test "tmLanguage: decimal after dot" {
  let result = to_pattern("(?<=\\.)\\d((?=\\.)|\\b)")
  debug_inspect(result, content="Ok(\"(?<=\\\\.)\\\\d((?=\\\\.)|\\\\b)\")")
}

///|
test "tmLanguage: integer before range" {
  let result = to_pattern("\\b\\d+(?=\\.\\.)")
  debug_inspect(result, content="Ok(\"\\\\b\\\\d+(?=\\\\.\\\\.)\")")
}

///|
test "tmLanguage: float literal" {
  let result = to_pattern("\\b\\d[\\d_]*\\.[\\d_]*([Ee][+-]?\\d[\\d_]*\\b)?")
  // Note: `-` inside character class is escaped to `\-` for safety
  debug_inspect(
    result,
    content="Ok(\"\\\\b\\\\d[\\\\d_]*\\\\.[\\\\d_]*([Ee][+\\\\-]?\\\\d[\\\\d_]*\\\\b)?\")",
  )
}

///|
test "tmLanguage: octal literal" {
  let result = to_pattern("\\b0[Oo][0-7][0-7]*((U)?(L)?|N?)\\b")
  debug_inspect(
    result,
    content="Ok(\"\\\\b0[Oo][0-7][0-7]*((U)?(L)?|N?)\\\\b\")",
  )
}

///|
test "tmLanguage: hex literal" {
  let result = to_pattern(
    "\\b0[Xx][\\dAaBbCcDdEeFf][\\dAaBbCcDdEeFf_]*((U|L|UL|N)\\b|\\.[\\da-fA-F_]*([Pp][+-]?[\\da-fA-F_]+\\b)?)?",
  )
  // Note: `-` inside character class is escaped to `\-` for safety
  debug_inspect(
    result,
    content="Ok(\"\\\\b0[Xx][\\\\dAaBbCcDdEeFf][\\\\dAaBbCcDdEeFf_]*((U|L|UL|N)\\\\b|\\\\.[\\\\da-fA-F_]*([Pp][+\\\\-]?[\\\\da-fA-F_]+\\\\b)?)?\")",
  )
}

// ============================================
// Module reference
// ============================================

///|
test "tmLanguage: module reference" {
  let result = to_pattern("@[A-Za-z][A-Za-z0-9_/]*")
  debug_inspect(result, content="Ok(\"@[A-Za-z][A-Za-z0-9_/]*\")")
}

// ============================================
// Variable patterns with lookbehind
// ============================================

///|
test "tmLanguage: variable with negative lookbehind" {
  // Pattern: \\b(?<!\\.| ::)[a-z_][a-zA-Z0-9_]*\\b
  let result = to_pattern("\\b(?<!\\.|::)[a-z_][a-zA-Z0-9_]*\\b")
  debug_inspect(
    result,
    content="Ok(\"\\\\b(?<!\\\\.|::)[a-z_][a-zA-Z0-9_]*\\\\b\")",
  )
}

// ============================================
// Type patterns with lookbehind
// ============================================

///|
test "tmLanguage: type with negative lookbehind" {
  // Pattern: \\b(?<!@)[A-Z][A-Za-z0-9_]*((\\?)+|\\b)
  let result = to_pattern("\\b(?<!@)[A-Z][A-Za-z0-9_]*((\\?)+|\\b)")
  debug_inspect(
    result,
    content="Ok(\"\\\\b(?<!@)[A-Z][A-Za-z0-9_]*((\\\\?)+|\\\\b)\")",
  )
}

// ============================================
// Function patterns
// ============================================

///|
test "tmLanguage: function definition" {
  // Pattern: \\b(fn)\\b\\s*(?:([A-Z][A-Za-z0-9_]*)::)?([a-z0-9_][A-Za-z0-9_]*)?\\b
  let result = to_pattern(
    "\\b(fn)\\b\\s*(?:([A-Z][A-Za-z0-9_]*)::)?([a-z0-9_][A-Za-z0-9_]*)?\\b",
  )
  debug_inspect(
    result,
    content="Ok(\"\\\\b(fn)\\\\b\\\\s*(?:([A-Z][A-Za-z0-9_]*)::)?([a-z0-9_][A-Za-z0-9_]*)?\\\\b\")",
  )
}

///|
test "tmLanguage: function call" {
  // Pattern: (?!\\bfn\\s+)(?:\\.|::)?([a-z0-9_][A-Za-z0-9_]*(\\!|\\?|\\!\\!)?)\\s*(\\()
  let result = to_pattern(
    "(?!\\bfn\\s+)(?:\\.|::)?([a-z0-9_][A-Za-z0-9_]*(\\!|\\?|\\!\\!)?)\\s*(\\()",
  )
  // Note: `!` is not a metacharacter, so `\!` is simplified to `!`
  debug_inspect(
    result,
    content="Ok(\"(?!\\\\bfn\\\\s+)(?:\\\\.|::)?([a-z0-9_][A-Za-z0-9_]*(!|\\\\?|!!)?)\\\\s*(\\\\()\")",
  )
}

// ============================================
// Keyword pattern with nested groups
// ============================================

///|
test "tmLanguage: moonbit keywords" {
  // Pattern: \\b(type!|lexmatch\\?|(type|typealias|let|const|enum|struct|import|trait|traitalias|derive|test|impl|with|fnalias|recur|suberror|letrec|and)\\b)
  let result = to_pattern(
    "\\b(type!|lexmatch\\?|(type|typealias|let|const|enum|struct|import|trait|traitalias|derive|test|impl|with|fnalias|recur|suberror|letrec|and)\\b)",
  )
  debug_inspect(
    result,
    content="Ok(\"\\\\b(type!|lexmatch\\\\?|(type|typealias|let|const|enum|struct|import|trait|traitalias|derive|test|impl|with|fnalias|recur|suberror|letrec|and)\\\\b)\")",
  )
}
