///| EXPERIMENTAL - NOT USED IN PRODUCTION
/// Tokenizer v2 - using loop and string pattern matching
///
/// This is an experimental implementation using MoonBit's pattern matching
/// which should compile to an efficient state machine.
///
/// STATUS: UNUSED - Benchmarks show this is 2-5x slower than tokenizer.mbt (v1)
///
/// This file is kept for reference and potential future optimization.
/// See docs/tokenizer-pattern-matching-experiment.md for details.
///
/// Benchmark results (2024):
/// | Pattern   | v1 Time | v2 Time | Slowdown |
/// |-----------|---------|---------|----------|
/// | simple    | 0.04 µs | 0.18 µs | 4.5x     |
/// | escapes   | 0.12 µs | 0.39 µs | 3.2x     |
/// | complex   | 0.46 µs | 2.21 µs | 4.8x     |
/// | charclass | 0.13 µs | 0.59 µs | 4.5x     |
/// | groups    | 0.57 µs | 1.31 µs | 2.3x     |

///|
/// Parse hex digit value
fn hex_value(c : Char) -> Int32? {
  match c {
    '0'..<='9' => Some(c.to_int() - '0'.to_int())
    'a'..<='f' => Some(c.to_int() - 'a'.to_int() + 10)
    'A'..<='F' => Some(c.to_int() - 'A'.to_int() + 10)
    _ => None
  }
}

///|
/// Tokenize using pattern matching on StringView
pub fn tokenize_v2(source : String) -> Result[Array[Token], String] {
  let tokens : Array[Token] = []
  let source_len = source.length()

  // Helper to calculate position from remaining view length
  fn pos(view : StringView) -> Int32 {
    source_len - view.length()
  }

  // Main tokenization loop
  loop source.view() {
    // EOF
    [] => {
      tokens.push({ kind: EOF, start: source_len, end: source_len, })
      break Ok(tokens)
    }

    // Metacharacters
    ['.', .. rest] => {
      let p = pos(rest) - 1
      tokens.push({ kind: ShorthandAny, start: p, end: p + 1, })
      continue rest
    }
    ['^', .. rest] => {
      let p = pos(rest) - 1
      tokens.push({ kind: AnchorStart, start: p, end: p + 1, })
      continue rest
    }
    ['$', .. rest] => {
      let p = pos(rest) - 1
      tokens.push({ kind: AnchorEnd, start: p, end: p + 1, })
      continue rest
    }
    ['|', .. rest] => {
      let p = pos(rest) - 1
      tokens.push({ kind: Alternation, start: p, end: p + 1, })
      continue rest
    }
    [')', .. rest] => {
      let p = pos(rest) - 1
      tokens.push({ kind: GroupEnd, start: p, end: p + 1, })
      continue rest
    }
    [']', .. rest] => {
      let p = pos(rest) - 1
      tokens.push({ kind: CharClassEnd, start: p, end: p + 1, })
      continue rest
    }

    // Quantifiers with possible modifiers
    ['*', '+', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ZeroOrMore, start: p, end: p + 1, })
      tokens.push({ kind: Possessive, start: p + 1, end: p + 2, })
      continue rest
    }
    ['*', '?', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ZeroOrMore, start: p, end: p + 1, })
      tokens.push({ kind: Lazy, start: p + 1, end: p + 2, })
      continue rest
    }
    ['*', .. rest] => {
      let p = pos(rest) - 1
      tokens.push({ kind: ZeroOrMore, start: p, end: p + 1, })
      continue rest
    }
    ['+', '+', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: OneOrMore, start: p, end: p + 1, })
      tokens.push({ kind: Possessive, start: p + 1, end: p + 2, })
      continue rest
    }
    ['+', '?', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: OneOrMore, start: p, end: p + 1, })
      tokens.push({ kind: Lazy, start: p + 1, end: p + 2, })
      continue rest
    }
    ['+', .. rest] => {
      let p = pos(rest) - 1
      tokens.push({ kind: OneOrMore, start: p, end: p + 1, })
      continue rest
    }
    ['?', '+', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ZeroOrOne, start: p, end: p + 1, })
      tokens.push({ kind: Possessive, start: p + 1, end: p + 2, })
      continue rest
    }
    ['?', '?', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ZeroOrOne, start: p, end: p + 1, })
      tokens.push({ kind: Lazy, start: p + 1, end: p + 2, })
      continue rest
    }
    ['?', .. rest] => {
      let p = pos(rest) - 1
      tokens.push({ kind: ZeroOrOne, start: p, end: p + 1, })
      continue rest
    }

    // Character class start
    ['[', '^', ']', .. rest] => {
      let p = pos(rest) - 3
      tokens.push({ kind: CharClassStart, start: p, end: p + 1, })
      tokens.push({ kind: CharClassNegate, start: p + 1, end: p + 2, })
      tokens.push({ kind: TokenKind::Char_(']'), start: p + 2, end: p + 3, })
      continue rest
    }
    ['[', '^', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: CharClassStart, start: p, end: p + 1, })
      tokens.push({ kind: CharClassNegate, start: p + 1, end: p + 2, })
      continue rest
    }
    ['[', ']', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: CharClassStart, start: p, end: p + 1, })
      tokens.push({ kind: TokenKind::Char_(']'), start: p + 1, end: p + 2, })
      continue rest
    }
    ['[', .. rest] => {
      let p = pos(rest) - 1
      tokens.push({ kind: CharClassStart, start: p, end: p + 1, })
      continue rest
    }

    // Groups - non-capturing (?:
    ['(', '?', ':', .. rest] => {
      let p = pos(rest) - 3
      tokens.push({ kind: NonCapturingGroupStart, start: p, end: p + 3, })
      continue rest
    }
    // Lookahead (?=
    ['(', '?', '=', .. rest] => {
      let p = pos(rest) - 3
      tokens.push({ kind: LookaheadStart, start: p, end: p + 3, })
      continue rest
    }
    // Negative lookahead (?!
    ['(', '?', '!', .. rest] => {
      let p = pos(rest) - 3
      tokens.push({ kind: NegativeLookaheadStart, start: p, end: p + 3, })
      continue rest
    }
    // Lookbehind (?<=
    ['(', '?', '<', '=', .. rest] => {
      let p = pos(rest) - 4
      tokens.push({ kind: LookbehindStart, start: p, end: p + 4, })
      continue rest
    }
    // Negative lookbehind (?<!
    ['(', '?', '<', '!', .. rest] => {
      let p = pos(rest) - 4
      tokens.push({ kind: NegativeLookbehindStart, start: p, end: p + 4, })
      continue rest
    }
    // Atomic group (?>
    ['(', '?', '>', .. rest] => {
      let p = pos(rest) - 3
      tokens.push({ kind: AtomicGroupStart, start: p, end: p + 3, })
      continue rest
    }
    // Absence (?~
    ['(', '?', '~', .. rest] => {
      let p = pos(rest) - 3
      tokens.push({ kind: AbsenceStart, start: p, end: p + 3, })
      continue rest
    }
    // Conditional start (?(
    ['(', '?', '(', .. rest] => {
      let p = pos(rest) - 3
      tokens.push({ kind: ConditionalStart, start: p, end: p + 3, })
      continue rest
    }
    // Named group (?<name> - need to parse name
    ['(', '?', '<', .. rest] => {
      let start_p = pos(rest) - 3
      // Parse the name until >
      let (name, after_name) = v2_parse_until(rest, '>')
      tokens.push({
        kind: NamedGroupStart(name),
        start: start_p,
        end: pos(after_name),
      })
      continue after_name
    }
    // Named group (?'name' - need to parse name
    ['(', '?', '\'', .. rest] => {
      let start_p = pos(rest) - 3
      let (name, after_name) = v2_parse_until(rest, '\'')
      tokens.push({
        kind: NamedGroupStart(name),
        start: start_p,
        end: pos(after_name),
      })
      continue after_name
    }
    // Comment (?#...)
    ['(', '?', '#', .. rest] => {
      let start_p = pos(rest) - 3
      let (comment, after_comment) = v2_parse_until(rest, ')')
      tokens.push({
        kind: Comment(comment),
        start: start_p,
        end: pos(after_comment) - 1,
      })
      // Note: the ) will be consumed but not added as GroupEnd
      continue after_comment
    }
    // Recursion (?R)
    ['(', '?', 'R', ')', .. rest] => {
      let p = pos(rest) - 4
      tokens.push({ kind: SubroutineRecursion, start: p, end: p + 3, })
      tokens.push({ kind: GroupEnd, start: p + 3, end: p + 4, })
      continue rest
    }
    // Flag group - handle flags i, m, s, x, -
    ['(', '?', c, .. rest] if c == 'i' ||
      c == 'm' ||
      c == 's' ||
      c == 'x' ||
      c == '-' => {
      let start_p = pos(rest) - 3
      let (flags, after_flags, is_scoped) = v2_parse_flags(c, rest)
      if is_scoped {
        tokens.push({
          kind: FlagGroupScoped(flags),
          start: start_p,
          end: pos(after_flags),
        })
      } else {
        tokens.push({
          kind: FlagGroup(flags),
          start: start_p,
          end: pos(after_flags),
        })
      }
      continue after_flags
    }
    // Regular capturing group
    ['(', .. rest] => {
      let p = pos(rest) - 1
      tokens.push({ kind: GroupStart, start: p, end: p + 1, })
      continue rest
    }

    // Escape sequences
    ['\\', 'n', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: EscapeChar('\n'), start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'r', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: EscapeChar('\r'), start: p, end: p + 2, })
      continue rest
    }
    ['\\', 't', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: EscapeChar('\t'), start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'f', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: EscapeChar('\u000C'), start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'v', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: EscapeChar('\u000B'), start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'a', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: EscapeChar('\u0007'), start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'e', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: EscapeChar('\u001B'), start: p, end: p + 2, })
      continue rest
    }
    ['\\', '0', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: EscapeChar('\u0000'), start: p, end: p + 2, })
      continue rest
    }
    // Shorthand classes
    ['\\', 'd', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ShorthandDigit, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'D', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ShorthandNotDigit, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'w', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ShorthandWord, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'W', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ShorthandNotWord, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 's', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ShorthandSpace, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'S', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ShorthandNotSpace, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'h', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ShorthandHorizontalSpace, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'H', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ShorthandNotHorizontalSpace, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'V', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ShorthandNotVerticalSpace, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'R', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ShorthandNewline, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'N', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ShorthandNotNewline, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'X', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: ShorthandGrapheme, start: p, end: p + 2, })
      continue rest
    }
    // Anchors
    ['\\', 'b', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: AnchorWordBoundary, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'B', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: AnchorNotWordBoundary, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'A', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: AnchorStringStart, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'z', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: AnchorStringEnd, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'Z', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: AnchorStringEndBeforeNewline, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'G', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: AnchorSearchStart, start: p, end: p + 2, })
      continue rest
    }
    ['\\', 'K', .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: AnchorKeep, start: p, end: p + 2, })
      continue rest
    }
    // Hex escape \xNN
    ['\\', 'x', h1, h2, .. rest] =>
      match (hex_value(h1), hex_value(h2)) {
        (Some(v1), Some(v2)) => {
          let p = pos(rest) - 4
          tokens.push({ kind: EscapeHex(v1 * 16 + v2), start: p, end: p + 4, })
          continue rest
        }
        _ => break Err("Invalid hex escape")
      }
    // Unicode escape \u{NNNN} or \uNNNN
    ['\\', 'u', '{', .. rest] => {
      let start_p = pos(rest) - 3
      let (value, after) = v2_parse_hex_until(rest, '}')
      tokens.push({
        kind: EscapeUnicode(value),
        start: start_p,
        end: pos(after),
      })
      continue after
    }
    ['\\', 'u', h1, h2, h3, h4, .. rest] =>
      match (hex_value(h1), hex_value(h2), hex_value(h3), hex_value(h4)) {
        (Some(v1), Some(v2), Some(v3), Some(v4)) => {
          let p = pos(rest) - 6
          let value = v1 * 4096 + v2 * 256 + v3 * 16 + v4
          tokens.push({ kind: EscapeUnicode(value), start: p, end: p + 6, })
          continue rest
        }
        _ => break Err("Invalid unicode escape")
      }
    // Control character \cX
    ['\\', 'c', x, .. rest] => {
      let p = pos(rest) - 3
      tokens.push({ kind: EscapeControl(x), start: p, end: p + 3, })
      continue rest
    }
    // Unicode property \p{...} or \P{...}
    ['\\', 'p', '{', .. rest] => {
      let start_p = pos(rest) - 3
      let (name, after) = v2_parse_until(rest, '}')
      tokens.push({
        kind: UnicodeProperty(name, false),
        start: start_p,
        end: pos(after),
      })
      continue after
    }
    ['\\', 'P', '{', .. rest] => {
      let start_p = pos(rest) - 3
      let (name, after) = v2_parse_until(rest, '}')
      tokens.push({
        kind: UnicodeProperty(name, true),
        start: start_p,
        end: pos(after),
      })
      continue after
    }
    // Backreference \1-\9 (and multi-digit)
    ['\\', d, .. rest] if d >= '1' && d <= '9' => {
      let start_p = pos(rest) - 2
      let (num, after) = v2_parse_digits(d.to_int() - '0'.to_int(), rest)
      tokens.push({ kind: BackrefNumber(num), start: start_p, end: pos(after), })
      continue after
    }
    // Named backreference \k<name> or \k'name'
    ['\\', 'k', '<', .. rest] => {
      let start_p = pos(rest) - 3
      let (name, after) = v2_parse_until(rest, '>')
      tokens.push({ kind: BackrefName(name), start: start_p, end: pos(after), })
      continue after
    }
    ['\\', 'k', '\'', .. rest] => {
      let start_p = pos(rest) - 3
      let (name, after) = v2_parse_until(rest, '\'')
      tokens.push({ kind: BackrefName(name), start: start_p, end: pos(after), })
      continue after
    }
    // Subroutine \g<...> or \g'...'
    ['\\', 'g', '<', .. rest] => {
      let start_p = pos(rest) - 3
      let (content, after) = v2_parse_until(rest, '>')
      let kind = v2_parse_subroutine_content(content)
      tokens.push({ kind, start: start_p, end: pos(after), })
      continue after
    }
    ['\\', 'g', '\'', .. rest] => {
      let start_p = pos(rest) - 3
      let (content, after) = v2_parse_until(rest, '\'')
      let kind = v2_parse_subroutine_content(content)
      tokens.push({ kind, start: start_p, end: pos(after), })
      continue after
    }
    // Escaped literal
    ['\\', c, .. rest] => {
      let p = pos(rest) - 2
      tokens.push({ kind: TokenKind::Char_(c), start: p, end: p + 2, })
      continue rest
    }
    // Incomplete escape
    ['\\'] => break Err("Unexpected end of input after backslash")

    // Quantifier range {n,m}
    ['{', d, .. rest] if d >= '0' && d <= '9' => {
      let start_p = pos(rest) - 2
      match v2_parse_quantifier_range(d.to_int() - '0'.to_int(), rest) {
        Ok((min, max, after, valid)) =>
          if valid {
            tokens.push({
              kind: QuantifierRange(min, max),
              start: start_p,
              end: pos(after),
            })
            // Check for lazy/possessive
            match after {
              ['?', .. r2] => {
                tokens.push({ kind: Lazy, start: pos(after), end: pos(r2), })
                continue r2
              }
              ['+', .. r2] => {
                tokens.push({
                  kind: Possessive,
                  start: pos(after),
                  end: pos(r2),
                })
                continue r2
              }
              _ => continue after
            }
          } else {
            // Not a valid quantifier, treat { as literal
            // The 'rest' here still has the content after the digit, so we just treat { as literal
            // and continue from where we are (after the {d)
            tokens.push({
              kind: TokenKind::Char_('{'),
              start: start_p,
              end: start_p + 1,
            })
            tokens.push({
              kind: TokenKind::Char_(d),
              start: start_p + 1,
              end: start_p + 2,
            })
            continue rest
          }
        Err(e) => break Err(e)
      }
    }
    // Literal {
    ['{', .. rest] => {
      let p = pos(rest) - 1
      tokens.push({ kind: TokenKind::Char_('{'), start: p, end: p + 1, })
      continue rest
    }

    // Any other character
    [c, .. rest] => {
      let p = pos(rest) - 1
      tokens.push({ kind: TokenKind::Char_(c), start: p, end: p + 1, })
      continue rest
    }
  }
}

///|
/// Parse until delimiter, return content and rest (after delimiter)
fn v2_parse_until(view : StringView, delim : Char) -> (String, StringView) {
  let buf = StringBuilder::new()
  loop view {
    [] as v => (buf.to_string(), v)
    [c, .. rest] if c == delim => (buf.to_string(), rest)
    [c, .. rest] => {
      buf.write_char(c)
      continue rest
    }
  }
}

///|
/// Parse hex digits until delimiter
fn v2_parse_hex_until(input : StringView, delim : Char) -> (Int32, StringView) {
  let mut value = 0
  let mut view = input
  while true {
    match view {
      [] => break
      [c, .. rest] if c == delim => {
        view = rest
        break
      }
      [c, .. rest] =>
        match hex_value(c) {
          Some(v) => {
            value = value * 16 + v
            view = rest
          }
          None => break
        }
    }
  }
  (value, view)
}

///|
/// Parse digits and return accumulated number
fn v2_parse_digits(initial : Int32, input : StringView) -> (Int32, StringView) {
  let mut num = initial
  let mut view = input
  while true {
    match view {
      [] => break
      [d, .. rest] if d >= '0' && d <= '9' => {
        num = num * 10 + (d.to_int() - '0'.to_int())
        view = rest
      }
      _ => break
    }
  }
  (num, view)
}

///|
/// Parse flags until : or )
fn v2_parse_flags(
  first : Char,
  view : StringView,
) -> (String, StringView, Bool) {
  let buf = StringBuilder::new()
  buf.write_char(first)
  loop view {
    [] as v => (buf.to_string(), v, false)
    [':', .. rest] => (buf.to_string(), rest, true)
    [')', .. rest] => (buf.to_string(), rest, false)
    [c, .. rest] if c == 'i' || c == 'm' || c == 's' || c == 'x' || c == '-' => {
      buf.write_char(c)
      continue rest
    }
    v => (buf.to_string(), v, false)
  }
}

///|
/// Parse subroutine content (number or name)
fn v2_parse_subroutine_content(content : String) -> TokenKind {
  if content == "0" {
    return SubroutineRecursion
  }
  // Try to parse as number (possibly negative)
  let mut is_num = true
  let mut num = 0
  let mut negative = false
  for i, ch in content {
    if i == 0 && ch == '-' {
      negative = true
    } else if ch >= '0' && ch <= '9' {
      num = num * 10 + (ch.to_int() - '0'.to_int())
    } else {
      is_num = false
      break
    }
  }
  if is_num && content.length() > 0 && not(content == "-") {
    if negative {
      SubroutineNumber(-num)
    } else {
      SubroutineNumber(num)
    }
  } else {
    SubroutineName(content)
  }
}

///|
/// Parse quantifier range {n} or {n,} or {n,m}
fn v2_parse_quantifier_range(
  first_digit : Int32,
  view : StringView,
) -> Result[(Int32, Int32?, StringView, Bool), String] {
  // Parse min
  let (min, after_min) = v2_parse_digits(first_digit, view)
  match after_min {
    ['}', .. rest] =>
      // {n} = exactly n
      Ok((min, Some(min), rest, true))
    [',', '}', .. rest] =>
      // {n,} = n or more
      Ok((min, None, rest, true))
    [',', d, .. rest] if d >= '0' && d <= '9' => {
      // {n,m}
      let (max, after_max) = v2_parse_digits(d.to_int() - '0'.to_int(), rest)
      match after_max {
        ['}', .. rest2] => Ok((min, Some(max), rest2, true))
        _ => Ok((0, None, view, false)) // Invalid, not a quantifier
      }
    }
    _ => Ok((0, None, view, false)) // Not a valid quantifier
  }
}
