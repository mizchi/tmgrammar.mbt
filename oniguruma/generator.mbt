///| Generator for JavaScript regex patterns
/// Converts AST nodes to JavaScript-compatible regex pattern strings

///|
/// Generate JavaScript regex pattern from AST
pub fn generate(regex : Regex, target : Target) -> RegExpDetails {
  let buf = StringBuilder::new()
  generate_node_to_buf(regex.pattern, target, buf)
  let pattern = buf.to_string()
  let flags = generate_flags(regex.flags, target)
  { pattern, flags, }
}

///|
/// Generate pattern string from a node (buffer version for performance)
fn generate_node_to_buf(
  node : Node,
  target : Target,
  buf : StringBuilder,
) -> Unit {
  match node {
    Pattern(alts) =>
      if alts.length() == 1 {
        generate_node_to_buf(alts[0], target, buf)
      } else {
        for i, alt in alts {
          if i > 0 {
            buf.write_char('|')
          }
          generate_node_to_buf(alt, target, buf)
        }
      }
    Alternative(nodes) =>
      for n in nodes {
        generate_node_to_buf(n, target, buf)
      }
    Group(kind, contents) => {
      match kind {
        Capturing(None) => buf.write_char('(')
        Capturing(Some(name)) => {
          buf.write_string("(?<")
          buf.write_string(name)
          buf.write_char('>')
        }
        NonCapturing => buf.write_string("(?:")
        Atomic =>
          match target {
            ES2025 => buf.write_string("(?>")
            _ => buf.write_string("(?:")
          }
      }
      for n in contents {
        generate_node_to_buf(n, target, buf)
      }
      buf.write_char(')')
    }
    Character(c) => write_escaped_char(c, buf)
    CharacterEscape(cp) => write_codepoint(cp, buf)
    CharacterClass(negated, elements) => {
      if negated {
        buf.write_string("[^")
      } else {
        buf.write_char('[')
      }
      for e in elements {
        generate_char_class_element_to_buf(e, target, buf)
      }
      buf.write_char(']')
    }
    CharacterSet(kind) => write_character_set(kind, buf)
    Node::UnicodeProperty(_, value, negated) =>
      if negated {
        buf.write_string("\\P{")
        buf.write_string(value)
        buf.write_char('}')
      } else {
        buf.write_string("\\p{")
        buf.write_string(value)
        buf.write_char('}')
      }
    Node::PosixClass(name, negated) =>
      buf.write_string(posix_to_unicode(name, negated))
    Quantified(inner, q) => {
      generate_node_to_buf(inner, target, buf)
      write_quantifier(q, buf)
    }
    Backreference(kind) =>
      match kind {
        BackreferenceKind::Number(n) => {
          buf.write_char('\\')
          buf.write_string(n.to_string())
        }
        BackreferenceKind::Name(name) => {
          buf.write_string("\\k<")
          buf.write_string(name)
          buf.write_char('>')
        }
        BackreferenceKind::Relative(n) => {
          buf.write_char('\\')
          buf.write_string(n.to_string())
        }
      }
    Subroutine(kind) =>
      match kind {
        SubroutineKind::Number(n) => {
          buf.write_string("(?:\\g<")
          buf.write_string(n.to_string())
          buf.write_string(">)")
        }
        SubroutineKind::Name(name) => {
          buf.write_string("(?:\\g<")
          buf.write_string(name)
          buf.write_string(">)")
        }
        SubroutineKind::Relative(_) => buf.write_string("(?:)")
        SubroutineKind::Recursion => buf.write_string("(?:)")
      }
    Assertion(kind) => write_assertion(kind, buf)
    LookaroundAssertion(kind, contents) => {
      match kind {
        LookaroundKind::Lookahead => buf.write_string("(?=")
        NegativeLookahead => buf.write_string("(?!")
        LookaroundKind::Lookbehind => buf.write_string("(?<=")
        NegativeLookbehind => buf.write_string("(?<!")
      }
      for n in contents {
        generate_node_to_buf(n, target, buf)
      }
      buf.write_char(')')
    }
    AbsenceFunction(contents) => {
      buf.write_string("(?:(?:(?!")
      for n in contents {
        generate_node_to_buf(n, target, buf)
      }
      buf.write_string(")\\p{Any})*)")
    }
    Directive(kind) =>
      match kind {
        DirectiveKind::Flags(_) => () // Inline flags handled at top level
        FlagsScoped(_, contents) =>
          for n in contents {
            generate_node_to_buf(n, target, buf)
          }
      }
    Keep => () // \K not directly supported in JS
    Disjunction(alts) =>
      for i, alt in alts {
        if i > 0 {
          buf.write_char('|')
        }
        generate_node_to_buf(alt, target, buf)
      }
  }
}

///|
/// Generate character class element to buffer
fn generate_char_class_element_to_buf(
  elem : CharacterClassElement,
  target : Target,
  buf : StringBuilder,
) -> Unit {
  match elem {
    CharacterClassElement::Single(c) => write_escaped_char_in_class(c, buf)
    CharacterClassElement::SingleEscape(cp) => write_codepoint(cp, buf)
    CharacterClassElement::Range(start, end) => {
      write_escaped_char_in_class(start, buf)
      buf.write_char('-')
      write_escaped_char_in_class(end, buf)
    }
    CharacterClassElement::RangeEscape(start_cp, end_cp) => {
      write_codepoint(start_cp, buf)
      buf.write_char('-')
      write_codepoint(end_cp, buf)
    }
    CharacterClassElement::Nested(negated, elems) =>
      match target {
        ES2024 | ES2025 => {
          if negated {
            buf.write_string("[^")
          } else {
            buf.write_char('[')
          }
          for e in elems {
            generate_char_class_element_to_buf(e, target, buf)
          }
          buf.write_char(']')
        }
        ES2018 =>
          for e in elems {
            generate_char_class_element_to_buf(e, target, buf)
          }
      }
    CharacterClassElement::CharacterSet(kind) => write_character_set(kind, buf)
    CharacterClassElement::UnicodeProperty(_, value, negated) =>
      if negated {
        buf.write_string("\\P{")
        buf.write_string(value)
        buf.write_char('}')
      } else {
        buf.write_string("\\p{")
        buf.write_string(value)
        buf.write_char('}')
      }
    CharacterClassElement::PosixClass(name, _) =>
      buf.write_string(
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
        },
      )
    CharacterClassElement::Intersection(elems) =>
      match target {
        ES2024 | ES2025 =>
          for i, e in elems {
            if i > 0 {
              buf.write_string("&&")
            }
            generate_char_class_element_to_buf(e, target, buf)
          }
        ES2018 =>
          if elems.length() > 0 {
            generate_char_class_element_to_buf(elems[0], target, buf)
          }
      }
    CharacterClassElement::Subtraction(elems) =>
      match target {
        ES2024 | ES2025 =>
          for i, e in elems {
            if i > 0 {
              buf.write_string("--")
            }
            generate_char_class_element_to_buf(e, target, buf)
          }
        ES2018 =>
          if elems.length() > 0 {
            generate_char_class_element_to_buf(elems[0], target, buf)
          }
      }
  }
}

///|
/// Write character set pattern to buffer
fn write_character_set(kind : CharacterSetKind, buf : StringBuilder) -> Unit {
  buf.write_string(
    match kind {
      Digit(negated) => if negated { "\\D" } else { "\\d" }
      Word(negated) => if negated { "\\W" } else { "\\w" }
      Space(negated) => if negated { "\\S" } else { "\\s" }
      HorizontalSpace(negated) =>
        if negated {
          "[^\\t\\p{Zs}]"
        } else {
          "[\\t\\p{Zs}]"
        }
      VerticalSpace(negated) =>
        if negated {
          "[^\\n\\r\\x0B\\f\\u0085\\u2028\\u2029]"
        } else {
          "[\\n\\r\\x0B\\f\\u0085\\u2028\\u2029]"
        }
      CharacterSetKind::Newline =>
        "(?:\\r\\n|[\\n\\r\\x0B\\f\\u0085\\u2028\\u2029])"
      NotNewline => "[^\\n]"
      Grapheme => "(?:\\P{M}\\p{M}*)"
      CharacterSetKind::Any => "."
    },
  )
}

///|
/// Write assertion to buffer
fn write_assertion(kind : AssertionKind, buf : StringBuilder) -> Unit {
  buf.write_string(
    match kind {
      AssertionKind::Start => "^"
      AssertionKind::End => "$"
      WordBoundary => "\\b"
      NotWordBoundary => "\\B"
      AssertionKind::StringStart => "^"
      AssertionKind::StringEnd => "$"
      StringEndBeforeNewline => "(?=\\n?$)"
      SearchStart => ""
    },
  )
}

///|
/// Write quantifier to buffer
fn write_quantifier(q : Quantifier, buf : StringBuilder) -> Unit {
  match (q.min, q.max) {
    (0, None) => buf.write_char('*')
    (1, None) => buf.write_char('+')
    (0, Some(1)) => buf.write_char('?')
    (n, None) => {
      buf.write_char('{')
      buf.write_string(n.to_string())
      buf.write_string(",}")
    }
    (n, Some(m)) if n == m => {
      buf.write_char('{')
      buf.write_string(n.to_string())
      buf.write_char('}')
    }
    (n, Some(m)) => {
      buf.write_char('{')
      buf.write_string(n.to_string())
      buf.write_char(',')
      buf.write_string(m.to_string())
      buf.write_char('}')
    }
  }
  if q.possessive {
    // Possessive quantifiers need special handling
    ()
  } else if not(q.greedy) {
    buf.write_char('?')
  }
}

///|
/// Generate flags string
fn generate_flags(flags : Flags, target : Target) -> String {
  let buf = StringBuilder::new()
  if flags.global {
    buf.write_char('g')
  }
  if flags.ignore_case {
    buf.write_char('i')
  }
  if flags.multiline {
    buf.write_char('m')
  }
  if flags.dot_all {
    buf.write_char('s')
  }
  if flags.sticky {
    buf.write_char('y')
  }
  // Unicode flags based on target
  match target {
    ES2024 | ES2025 =>
      if flags.unicode_sets {
        buf.write_char('v')
      } else if flags.unicode {
        buf.write_char('u')
      } else {
        buf.write_char('v') // Default to v for better Unicode support
      }
    ES2018 => buf.write_char('u')
  }
  buf.to_string()
}

///|
/// Write escaped character to buffer
fn write_escaped_char(c : Char, buf : StringBuilder) -> Unit {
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
    | '/' => {
      buf.write_char('\\')
      buf.write_char(c)
    }
    '\n' => buf.write_string("\\n")
    '\r' => buf.write_string("\\r")
    '\t' => buf.write_string("\\t")
    _ => buf.write_char(c)
  }
}

///|
/// Write escaped character in class to buffer
fn write_escaped_char_in_class(c : Char, buf : StringBuilder) -> Unit {
  match c {
    ']' | '\\' | '^' | '-' => {
      buf.write_char('\\')
      buf.write_char(c)
    }
    '\n' => buf.write_string("\\n")
    '\r' => buf.write_string("\\r")
    '\t' => buf.write_string("\\t")
    _ => buf.write_char(c)
  }
}

///|
/// Write code point as escape sequence to buffer
fn write_codepoint(cp : Int32, buf : StringBuilder) -> Unit {
  if cp <= 0x7F {
    match cp {
      0x0A => buf.write_string("\\n")
      0x0D => buf.write_string("\\r")
      0x09 => buf.write_string("\\t")
      0x0C => buf.write_string("\\f")
      0x0B => buf.write_string("\\v")
      _ if cp >= 0x20 && cp <= 0x7E => buf.write_char(cp.unsafe_to_char())
      _ => {
        buf.write_string("\\x")
        write_hex(cp, 2, buf)
      }
    }
  } else if cp <= 0xFFFF {
    buf.write_string("\\u")
    write_hex(cp, 4, buf)
  } else {
    buf.write_string("\\u{")
    write_hex(cp, 1, buf)
    buf.write_char('}')
  }
}

// Hex digits lookup table

///|
let hex_digits : FixedArray[Char] = [
  '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F',
]

///|
/// Write hex number to buffer with minimum digits
fn write_hex(n : Int32, min_digits : Int32, buf : StringBuilder) -> Unit {
  // Calculate number of digits needed
  let mut digits_needed = 0
  let mut temp = n
  while temp > 0 {
    digits_needed += 1
    temp = temp >> 4
  }
  if digits_needed < min_digits {
    digits_needed = min_digits
  }
  if digits_needed == 0 {
    digits_needed = 1
  }
  // Write digits from most significant to least
  for i = digits_needed - 1; i >= 0; i = i - 1 {
    let digit = (n >> (i * 4)) & 0xF
    buf.write_char(hex_digits[digit])
  }
}
