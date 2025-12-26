///| Generator for JavaScript regex patterns
/// Converts AST nodes to JavaScript-compatible regex pattern strings

///|
/// Generate JavaScript regex pattern from AST
pub fn generate(regex : Regex, target : Target) -> RegExpDetails {
  let pattern = generate_node(regex.pattern, target)
  let flags = generate_flags(regex.flags, target)
  { pattern, flags }
}

///|
/// Generate pattern string from a node
fn generate_node(node : Node, target : Target) -> String {
  match node {
    Pattern(alts) =>
      if alts.length() == 1 {
        generate_node(alts[0], target)
      } else {
        alts.map(fn(alt) { generate_node(alt, target) }).join("|")
      }
    Alternative(nodes) => nodes.map(fn(n) { generate_node(n, target) }).join("")
    Group(kind, contents) => {
      let content = contents.map(fn(n) { generate_node(n, target) }).join("")
      match kind {
        Capturing(None) => "(\{content})"
        Capturing(Some(name)) => "(?<\{name}>\{content})"
        NonCapturing => "(?:\{content})"
        Atomic =>
          // Atomic groups: ES2025 supports (?> natively, earlier versions need workaround
          match target {
            ES2025 => "(?>\{content})"
            _ => "(?:\{content})" // Simplified: treat as non-capturing
          }
      }
    }
    Character(c) => escape_char(c)
    CharacterEscape(cp) => format_codepoint(cp)
    CharacterClass(negated, elements) => {
      let inner = elements
        .map(fn(e) { generate_char_class_element(e, target) })
        .join("")
      if negated {
        "[^\{inner}]"
      } else {
        "[\{inner}]"
      }
    }
    CharacterSet(kind) => generate_character_set(kind)
    Node::UnicodeProperty(_, value, negated) =>
      if negated {
        "\\P{\{value}}"
      } else {
        "\\p{\{value}}"
      }
    Node::PosixClass(name, negated) =>
      // Convert POSIX to Unicode property
      posix_to_unicode(name, negated)
    Quantified(inner, q) => {
      let inner_str = generate_node(inner, target)
      let quant = generate_quantifier(q)
      "\{inner_str}\{quant}"
    }
    Backreference(kind) =>
      match kind {
        BackreferenceKind::Number(n) => "\\\{n}"
        BackreferenceKind::Name(name) => "\\k<\{name}>"
        BackreferenceKind::Relative(n) =>
          // Relative backrefs not directly supported in JS
          "\\\{n}" // Simplified
      }
    Subroutine(kind) =>
      // Subroutines need to be expanded by transformer
      match kind {
        SubroutineKind::Number(n) => "(?:\\g<\{n}>)" // Placeholder
        SubroutineKind::Name(name) => "(?:\\g<\{name}>)" // Placeholder
        SubroutineKind::Relative(_) => "(?:)" // Placeholder
        SubroutineKind::Recursion => "(?:)" // Placeholder
      }
    Assertion(kind) => generate_assertion(kind)
    LookaroundAssertion(kind, contents) => {
      let content = contents.map(fn(n) { generate_node(n, target) }).join("")
      match kind {
        LookaroundKind::Lookahead => "(?=\{content})"
        NegativeLookahead => "(?!\{content})"
        LookaroundKind::Lookbehind => "(?<=\{content})"
        NegativeLookbehind => "(?<!\{content})"
      }
    }
    AbsenceFunction(contents) => {
      // (?~pattern) -> (?:(?:(?!pattern)\p{Any})*)
      let content = contents.map(fn(n) { generate_node(n, target) }).join("")
      "(?:(?:(?!\{content})\\p{Any})*)"
    }
    Directive(kind) =>
      match kind {
        DirectiveKind::Flags(_) => "" // Inline flags handled at top level
        FlagsScoped(_, contents) =>
          // Scoped flags: ES2025 supports (?flags:...) natively
          contents.map(fn(n) { generate_node(n, target) }).join("")
      }
    Keep => "" // \K not directly supported in JS
    Disjunction(alts) =>
      alts.map(fn(alt) { generate_node(alt, target) }).join("|")
  }
}

///|
/// Generate character class element
fn generate_char_class_element(
  elem : CharacterClassElement,
  target : Target,
) -> String {
  match elem {
    CharacterClassElement::Single(c) => escape_char_in_class(c)
    CharacterClassElement::SingleEscape(cp) => format_codepoint(cp)
    CharacterClassElement::Range(start, end) => {
      // Range separator - is not escaped between start and end
      let start_str = escape_char_in_class(start)
      let end_str = escape_char_in_class(end)
      "\{start_str}-\{end_str}"
    }
    CharacterClassElement::RangeEscape(start_cp, end_cp) =>
      "\{format_codepoint(start_cp)}-\{format_codepoint(end_cp)}"
    CharacterClassElement::Nested(negated, elems) => {
      let inner = elems
        .map(fn(e) { generate_char_class_element(e, target) })
        .join("")
      match target {
        ES2024 | ES2025 =>
          // ES2024+ supports nested classes
          if negated {
            "[^\{inner}]"
          } else {
            "[\{inner}]"
          }
        ES2018 =>
          // Flatten nested class for ES2018
          inner
      }
    }
    CharacterClassElement::CharacterSet(kind) => generate_character_set(kind)
    CharacterClassElement::UnicodeProperty(_, value, negated) =>
      if negated {
        "\\P{\{value}}"
      } else {
        "\\p{\{value}}"
      }
    CharacterClassElement::PosixClass(name, _) =>
      // POSIX classes inside character class
      match name {
        "digit" => "0-9"
        "lower" => "a-z"
        "upper" => "A-Z"
        "alpha" => "a-zA-Z"
        "alnum" => "a-zA-Z0-9"
        "word" => "a-zA-Z0-9_"
        "space" => " \\t\\n\\r\\f\\v"
        "xdigit" => "0-9A-Fa-f"
        _ => ""
      }
    CharacterClassElement::Intersection(elems) => {
      // && operator (ES2024+)
      let parts = elems.map(fn(e) { generate_char_class_element(e, target) })
      match target {
        ES2024 | ES2025 => parts.join("&&")
        ES2018 => if parts.length() > 0 { parts[0] } else { "" }
      }
    }
    CharacterClassElement::Subtraction(elems) => {
      // -- operator (ES2024+)
      let parts = elems.map(fn(e) { generate_char_class_element(e, target) })
      match target {
        ES2024 | ES2025 => parts.join("--")
        ES2018 => if parts.length() > 0 { parts[0] } else { "" }
      }
    }
  }
}

///|
/// Generate character set pattern
fn generate_character_set(kind : CharacterSetKind) -> String {
  match kind {
    Digit(negated) => if negated { "\\D" } else { "\\d" }
    Word(negated) => if negated { "\\W" } else { "\\w" }
    Space(negated) => if negated { "\\S" } else { "\\s" }
    HorizontalSpace(negated) =>
      // \h -> horizontal whitespace
      if negated {
        "[^\\t\\p{Zs}]"
      } else {
        "[\\t\\p{Zs}]"
      }
    VerticalSpace(negated) =>
      // \v -> vertical whitespace
      if negated {
        "[^\\n\\r\\x0B\\f\\u0085\\u2028\\u2029]"
      } else {
        "[\\n\\r\\x0B\\f\\u0085\\u2028\\u2029]"
      }
    CharacterSetKind::Newline =>
      // \R -> any newline sequence
      "(?:\\r\\n|[\\n\\r\\x0B\\f\\u0085\\u2028\\u2029])"
    NotNewline =>
      // \N -> not newline
      "[^\\n]"
    Grapheme =>
      // \X -> extended grapheme cluster (simplified)
      "(?:\\P{M}\\p{M}*)"
    CharacterSetKind::Any => "."
  }
}

///|
/// Generate simple assertion pattern
fn generate_assertion(kind : AssertionKind) -> String {
  match kind {
    AssertionKind::Start => "^"
    AssertionKind::End => "$"
    WordBoundary => "\\b"
    NotWordBoundary => "\\B"
    AssertionKind::StringStart => "^" // \A -> ^ with appropriate flags
    AssertionKind::StringEnd => "$" // \z -> $
    StringEndBeforeNewline => "(?=\\n?$)" // \Z
    SearchStart => "" // \G not directly supported
  }
}

///|
/// Generate quantifier pattern
fn generate_quantifier(q : Quantifier) -> String {
  let base = match (q.min, q.max) {
    (0, None) => "*"
    (1, None) => "+"
    (0, Some(1)) => "?"
    (n, None) => "{\{n},}"
    (n, Some(m)) if n == m => "{\{n}}"
    (n, Some(m)) => "{\{n},\{m}}"
  }
  let modifier = if q.possessive {
    // Possessive quantifiers need special handling
    "" // Simplified: would need atomic group transformation
  } else if not(q.greedy) {
    "?"
  } else {
    ""
  }
  base + modifier
}

///|
/// Generate flags string
fn generate_flags(flags : Flags, target : Target) -> String {
  let mut result = ""
  if flags.global {
    result = result + "g"
  }
  if flags.ignore_case {
    result = result + "i"
  }
  if flags.multiline {
    result = result + "m"
  }
  if flags.dot_all {
    result = result + "s"
  }
  if flags.sticky {
    result = result + "y"
  }
  // Unicode flags based on target
  match target {
    ES2024 | ES2025 =>
      if flags.unicode_sets {
        result = result + "v"
      } else if flags.unicode {
        result = result + "u"
      } else {
        result = result + "v" // Default to v for better Unicode support
      }
    ES2018 => result = result + "u"
  }
  result
}

///|
/// Escape a character for use in pattern
fn escape_char(c : Char) -> String {
  match c {
    '^'
    | '$'
    | '.'
    | '*'
    | '+'
    | '?'
    | '('
    | ')'
    | '['
    | ']'
    | '{'
    | '}'
    | '|'
    | '\\'
    | '/' => "\\\{c}"
    '\n' => "\\n"
    '\r' => "\\r"
    '\t' => "\\t"
    _ => c.to_string()
  }
}

///|
/// Escape a character for use in character class
fn escape_char_in_class(c : Char) -> String {
  match c {
    ']' | '\\' | '^' | '-' => "\\\{c}"
    '\n' => "\\n"
    '\r' => "\\r"
    '\t' => "\\t"
    _ => c.to_string()
  }
}

///|
/// Format a code point as escape sequence
fn format_codepoint(cp : Int) -> String {
  if cp <= 0x7F {
    match cp {
      0x0A => "\\n"
      0x0D => "\\r"
      0x09 => "\\t"
      0x0C => "\\f"
      0x0B => "\\v"
      _ if cp >= 0x20 && cp <= 0x7E => cp.unsafe_to_char().to_string()
      _ => {
        let hex = to_hex(cp, 2)
        "\\x\{hex}"
      }
    }
  } else if cp <= 0xFFFF {
    let hex = to_hex(cp, 4)
    "\\u\{hex}"
  } else {
    let hex = to_hex(cp, 0)
    "\\u{\{hex}}"
  }
}

///|
/// Convert integer to hex string with minimum digits
fn to_hex(n : Int, min_digits : Int) -> String {
  let digits = "0123456789ABCDEF"
  let mut result = ""
  let mut value = n
  while value > 0 || result.length() < min_digits {
    let digit = value & 0xF
    result = digits[digit].to_int().unsafe_to_char().to_string() + result
    value = value >> 4
    if value == 0 && result.length() >= min_digits {
      break
    }
  }
  if result.is_empty() {
    "0"
  } else {
    result
  }
}
