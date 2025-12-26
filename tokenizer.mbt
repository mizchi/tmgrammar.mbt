///| Tokenizer for Oniguruma regex patterns
/// Converts a pattern string into a sequence of tokens

///|
/// Tokenizer state
priv struct Tokenizer {
  source : String
  mut pos : Int
  tokens : Array[Token]
}

///|
/// Create a new tokenizer
fn Tokenizer::new(source : String) -> Tokenizer {
  { source, pos: 0, tokens: [] }
}

///|
/// Check if we're at end of input
fn Tokenizer::at_end(self : Tokenizer) -> Bool {
  self.pos >= self.source.length()
}

///|
/// Peek current character without advancing
fn Tokenizer::peek(self : Tokenizer) -> Char? {
  if self.at_end() {
    None
  } else {
    Some(self.source[self.pos].to_int().unsafe_to_char())
  }
}

///|
/// Advance and return current character
fn Tokenizer::advance(self : Tokenizer) -> Char? {
  if self.at_end() {
    None
  } else {
    let c = self.source[self.pos].to_int().unsafe_to_char()
    self.pos += 1
    Some(c)
  }
}

///|
/// Check if current position matches a string
fn Tokenizer::matches(self : Tokenizer, s : String) -> Bool {
  if self.pos + s.length() > self.source.length() {
    return false
  }
  for i = 0; i < s.length(); i = i + 1 {
    if self.source[self.pos + i] != s[i] {
      return false
    }
  }
  true
}

///|
/// Add a token
fn Tokenizer::add_token(
  self : Tokenizer,
  kind : TokenKind,
  start : Int,
) -> Unit {
  self.tokens.push({ kind, start, end: self.pos })
}

///|
/// Parse a hex digit
fn hex_digit_value(c : Char) -> Int? {
  match c {
    '0' => Some(0)
    '1' => Some(1)
    '2' => Some(2)
    '3' => Some(3)
    '4' => Some(4)
    '5' => Some(5)
    '6' => Some(6)
    '7' => Some(7)
    '8' => Some(8)
    '9' => Some(9)
    'a' | 'A' => Some(10)
    'b' | 'B' => Some(11)
    'c' | 'C' => Some(12)
    'd' | 'D' => Some(13)
    'e' | 'E' => Some(14)
    'f' | 'F' => Some(15)
    _ => None
  }
}

///|
/// Parse an octal digit
fn octal_digit_value(c : Char) -> Int? {
  match c {
    '0' => Some(0)
    '1' => Some(1)
    '2' => Some(2)
    '3' => Some(3)
    '4' => Some(4)
    '5' => Some(5)
    '6' => Some(6)
    '7' => Some(7)
    _ => None
  }
}

///|
/// Check if character is a digit
fn is_digit(c : Char) -> Bool {
  c >= '0' && c <= '9'
}

///|
/// Check if character is a word character
fn is_word_char(c : Char) -> Bool {
  (c >= 'a' && c <= 'z') ||
  (c >= 'A' && c <= 'Z') ||
  (c >= '0' && c <= '9') ||
  c == '_'
}

///|
/// Parse escape sequence
fn Tokenizer::parse_escape(self : Tokenizer) -> Result[TokenKind, String] {
  let start = self.pos
  match self.advance() {
    None => Err("Unexpected end of input after backslash")
    Some(c) =>
      match c {
        // Character escapes
        'n' => Ok(EscapeChar('\n'))
        'r' => Ok(EscapeChar('\r'))
        't' => Ok(EscapeChar('\t'))
        'f' => Ok(EscapeChar('\u000C'))
        'v' => Ok(EscapeChar('\u000B'))
        'a' => Ok(EscapeChar('\u0007'))
        'e' => Ok(EscapeChar('\u001B'))
        '0' => Ok(EscapeChar('\u0000'))
        // Hex escape \xNN
        'x' => {
          let mut value = 0
          for i = 0; i < 2; i = i + 1 {
            match self.advance() {
              Some(h) =>
                match hex_digit_value(h) {
                  Some(v) => value = value * 16 + v
                  None => return Err("Invalid hex escape")
                }
              None => return Err("Incomplete hex escape")
            }
          }
          Ok(EscapeHex(value))
        }
        // Unicode escape \uNNNN or \u{NNNN}
        'u' =>
          if self.peek() == Some('{') {
            let _ = self.advance() // skip {
            let mut value = 0
            let mut count = 0
            while self.peek() != Some('}') && count < 6 {
              match self.advance() {
                Some(h) =>
                  match hex_digit_value(h) {
                    Some(v) => {
                      value = value * 16 + v
                      count += 1
                    }
                    None => return Err("Invalid unicode escape")
                  }
                None => return Err("Incomplete unicode escape")
              }
            }
            if self.peek() != Some('}') {
              return Err("Unterminated unicode escape")
            }
            let _ = self.advance() // skip }
            Ok(EscapeUnicode(value))
          } else {
            let mut value = 0
            for i = 0; i < 4; i = i + 1 {
              match self.advance() {
                Some(h) =>
                  match hex_digit_value(h) {
                    Some(v) => value = value * 16 + v
                    None => return Err("Invalid unicode escape")
                  }
                None => return Err("Incomplete unicode escape")
              }
            }
            Ok(EscapeUnicode(value))
          }
        // Control character \cX
        'c' =>
          match self.advance() {
            Some(x) => Ok(EscapeControl(x))
            None => Err("Incomplete control escape")
          }
        // Character classes
        'd' => Ok(ShorthandDigit)
        'D' => Ok(ShorthandNotDigit)
        'w' => Ok(ShorthandWord)
        'W' => Ok(ShorthandNotWord)
        's' => Ok(ShorthandSpace)
        'S' => Ok(ShorthandNotSpace)
        'h' => Ok(ShorthandHorizontalSpace)
        'H' => Ok(ShorthandNotHorizontalSpace)
        // Note: \v is handled above as vertical tab escape
        'V' => Ok(ShorthandNotVerticalSpace)
        'R' => Ok(ShorthandNewline)
        'N' => Ok(ShorthandNotNewline)
        'X' => Ok(ShorthandGrapheme)
        // Anchors
        'b' => Ok(AnchorWordBoundary)
        'B' => Ok(AnchorNotWordBoundary)
        'A' => Ok(AnchorStringStart)
        'z' => Ok(AnchorStringEnd)
        'Z' => Ok(AnchorStringEndBeforeNewline)
        'G' => Ok(AnchorSearchStart)
        'K' => Ok(AnchorKeep)
        // Unicode property \p{...} or \P{...}
        'p' | 'P' => {
          let negated = c == 'P'
          if self.peek() != Some('{') {
            return Err("Expected { after \\p")
          }
          let _ = self.advance()
          let mut name = ""
          while self.peek() != Some('}') {
            match self.advance() {
              Some(ch) => name = name + ch.to_string()
              None => return Err("Unterminated property escape")
            }
          }
          let _ = self.advance() // skip }
          Ok(UnicodeProperty(name, negated))
        }
        // Backreference by number \1-\9
        '1' | '2' | '3' | '4' | '5' | '6' | '7' | '8' | '9' => {
          let mut num = c.to_int() - '0'.to_int()
          while true {
            match self.peek() {
              Some(d) if is_digit(d) => {
                num = num * 10 + (d.to_int() - '0'.to_int())
                let _ = self.advance()

              }
              _ => break
            }
          }
          Ok(BackrefNumber(num))
        }
        // Named backreference \k<name> or \k'name'
        'k' =>
          match self.peek() {
            Some('<') => {
              let _ = self.advance()
              let mut name = ""
              while self.peek() != Some('>') {
                match self.advance() {
                  Some(ch) => name = name + ch.to_string()
                  None => return Err("Unterminated named backreference")
                }
              }
              let _ = self.advance() // skip >
              Ok(BackrefName(name))
            }
            Some('\'') => {
              let _ = self.advance()
              let mut name = ""
              while self.peek() != Some('\'') {
                match self.advance() {
                  Some(ch) => name = name + ch.to_string()
                  None => return Err("Unterminated named backreference")
                }
              }
              let _ = self.advance() // skip '
              Ok(BackrefName(name))
            }
            _ => Err("Expected < or ' after \\k")
          }
        // Subroutine \g<name> or \g<num> or \g'...'
        'g' =>
          match self.peek() {
            Some('<') => {
              let _ = self.advance()
              let mut content = ""
              while self.peek() != Some('>') {
                match self.advance() {
                  Some(ch) => content = content + ch.to_string()
                  None => return Err("Unterminated subroutine call")
                }
              }
              let _ = self.advance() // skip >
              if content == "0" {
                Ok(SubroutineRecursion)
              } else {
                // Try to parse as number
                let mut is_num = true
                let mut num = 0
                let mut negative = false
                for i, ch in content {
                  if i == 0 && ch == '-' {
                    negative = true
                  } else if is_digit(ch) {
                    num = num * 10 + (ch.to_int() - '0'.to_int())
                  } else {
                    is_num = false
                    break
                  }
                }
                if is_num {
                  if negative {
                    // Relative subroutine
                    Ok(SubroutineNumber(-num))
                  } else {
                    Ok(SubroutineNumber(num))
                  }
                } else {
                  Ok(SubroutineName(content))
                }
              }
            }
            Some('\'') => {
              let _ = self.advance()
              let mut content = ""
              while self.peek() != Some('\'') {
                match self.advance() {
                  Some(ch) => content = content + ch.to_string()
                  None => return Err("Unterminated subroutine call")
                }
              }
              let _ = self.advance() // skip '
              if content == "0" {
                Ok(SubroutineRecursion)
              } else {
                Ok(SubroutineName(content))
              }
            }
            _ => Err("Expected < or ' after \\g")
          }
        // Escaped metacharacter or literal
        _ => Ok(TokenKind::Char_(c))
      }
  }
}

///|
/// Parse a group opening (?...)
fn Tokenizer::parse_group_start(self : Tokenizer) -> Result[TokenKind, String] {
  // Already consumed (
  match self.peek() {
    Some('?') => {
      let _ = self.advance()
      match self.peek() {
        // Non-capturing group (?:
        Some(':') => {
          let _ = self.advance()
          Ok(NonCapturingGroupStart)
        }
        // Lookahead (?=
        Some('=') => {
          let _ = self.advance()
          Ok(LookaheadStart)
        }
        // Negative lookahead (?!
        Some('!') => {
          let _ = self.advance()
          Ok(NegativeLookaheadStart)
        }
        // Lookbehind (?<= or named group (?<name>
        Some('<') => {
          let _ = self.advance()
          match self.peek() {
            Some('=') => {
              let _ = self.advance()
              Ok(LookbehindStart)
            }
            Some('!') => {
              let _ = self.advance()
              Ok(NegativeLookbehindStart)
            }
            _ => {
              // Named capturing group (?<name>
              let mut name = ""
              while self.peek() != Some('>') {
                match self.advance() {
                  Some(ch) => name = name + ch.to_string()
                  None => return Err("Unterminated group name")
                }
              }
              let _ = self.advance() // skip >
              Ok(NamedGroupStart(name))
            }
          }
        }
        // Atomic group (?>
        Some('>') => {
          let _ = self.advance()
          Ok(AtomicGroupStart)
        }
        // Absence function (?~
        Some('~') => {
          let _ = self.advance()
          Ok(AbsenceStart)
        }
        // Conditional (?(
        Some('(') => {
          let _ = self.advance()
          // Check for DEFINE
          if self.matches("DEFINE)") {
            self.pos += 7
            Ok(DefineStart)
          } else {
            Ok(ConditionalStart)
          }
        }
        // Comment (?#...)
        Some('#') => {
          let _ = self.advance()
          let mut comment = ""
          while self.peek() != Some(')') {
            match self.advance() {
              Some(ch) => comment = comment + ch.to_string()
              None => return Err("Unterminated comment")
            }
          }
          // Don't consume the )
          Ok(Comment(comment))
        }
        // Named group (?'name'
        Some('\'') => {
          let _ = self.advance()
          let mut name = ""
          while self.peek() != Some('\'') {
            match self.advance() {
              Some(ch) => name = name + ch.to_string()
              None => return Err("Unterminated group name")
            }
          }
          let _ = self.advance() // skip '
          Ok(NamedGroupStart(name))
        }
        // Recursion (?R)
        Some('R') => {
          let _ = self.advance()
          if self.peek() == Some(')') {
            Ok(SubroutineRecursion)
          } else {
            Err("Invalid recursion syntax")
          }
        }
        // Flag group (?imx) or (?imx:...)
        Some(c) if c == 'i' || c == 'm' || c == 's' || c == 'x' || c == '-' => {
          let mut flags = ""
          while true {
            match self.peek() {
              Some(f) if f == 'i' ||
                f == 'm' ||
                f == 's' ||
                f == 'x' ||
                f == '-' => {
                flags = flags + f.to_string()
                let _ = self.advance()

              }
              _ => break
            }
          }
          match self.peek() {
            Some(':') => {
              let _ = self.advance()
              Ok(FlagGroupScoped(flags))
            }
            Some(')') =>
              // Don't consume ) here, it will be handled as GroupEnd
              Ok(FlagGroup(flags))
            _ => Err("Invalid flag group syntax")
          }
        }
        _ => Err("Unknown group type")
      }
    }
    _ =>
      // Regular capturing group
      Ok(GroupStart)
  }
}

///|
/// Tokenize a pattern string
pub fn tokenize(source : String) -> Result[Array[Token], String] {
  let tokenizer = Tokenizer::new(source)
  while not(tokenizer.at_end()) {
    let start = tokenizer.pos
    match tokenizer.advance() {
      None => break
      Some(c) =>
        match c {
          // Metacharacters
          '.' => tokenizer.add_token(ShorthandAny, start)
          '^' => tokenizer.add_token(AnchorStart, start)
          '$' => tokenizer.add_token(AnchorEnd, start)
          '*' => {
            tokenizer.add_token(ZeroOrMore, start)
            // Check for possessive or lazy modifier
            if tokenizer.peek() == Some('+') {
              let _ = tokenizer.advance()
              tokenizer.add_token(Possessive, tokenizer.pos - 1)
            } else if tokenizer.peek() == Some('?') {
              let _ = tokenizer.advance()
              tokenizer.add_token(Lazy, tokenizer.pos - 1)
            }
          }
          '+' => {
            tokenizer.add_token(OneOrMore, start)
            // Check for possessive or lazy modifier
            if tokenizer.peek() == Some('+') {
              let _ = tokenizer.advance()
              tokenizer.add_token(Possessive, tokenizer.pos - 1)
            } else if tokenizer.peek() == Some('?') {
              let _ = tokenizer.advance()
              tokenizer.add_token(Lazy, tokenizer.pos - 1)
            }
          }
          '?' => {
            tokenizer.add_token(ZeroOrOne, start)
            // Check for possessive or lazy modifier
            if tokenizer.peek() == Some('+') {
              let _ = tokenizer.advance()
              tokenizer.add_token(Possessive, tokenizer.pos - 1)
            } else if tokenizer.peek() == Some('?') {
              let _ = tokenizer.advance()
              tokenizer.add_token(Lazy, tokenizer.pos - 1)
            }
          }
          '|' => tokenizer.add_token(Alternation, start)
          // Groups
          '(' =>
            match tokenizer.parse_group_start() {
              Ok(kind) => tokenizer.add_token(kind, start)
              Err(e) => return Err(e)
            }
          ')' => tokenizer.add_token(GroupEnd, start)
          // Character class
          '[' => {
            tokenizer.add_token(CharClassStart, start)
            if tokenizer.peek() == Some('^') {
              let _ = tokenizer.advance()
              tokenizer.add_token(CharClassNegate, tokenizer.pos - 1)
            }
            // Handle `]` as first character in class (literal)
            if tokenizer.peek() == Some(']') {
              let bracket_start = tokenizer.pos
              let _ = tokenizer.advance()
              tokenizer.add_token(TokenKind::Char_(']'), bracket_start)
            }
          }
          ']' => tokenizer.add_token(CharClassEnd, start)
          // Quantifier range {n,m} or literal {
          '{' =>
            // Check if this looks like a quantifier (starts with digit)
            match tokenizer.peek() {
              Some(d) if is_digit(d) => {
                let mut min = 0
                // Parse minimum
                while true {
                  match tokenizer.peek() {
                    Some(d) if is_digit(d) => {
                      min = min * 10 + (d.to_int() - '0'.to_int())
                      let _ = tokenizer.advance()

                    }
                    _ => break
                  }
                }
                let mut max : Int? = None
                // Check for comma
                if tokenizer.peek() == Some(',') {
                  let _ = tokenizer.advance()
                  // Parse maximum
                  let mut max_val = 0
                  let mut has_max = false
                  while true {
                    match tokenizer.peek() {
                      Some(d) if is_digit(d) => {
                        max_val = max_val * 10 + (d.to_int() - '0'.to_int())
                        has_max = true
                        let _ = tokenizer.advance()

                      }
                      _ => break
                    }
                  }
                  if has_max {
                    max = Some(max_val)
                  }
                } else {
                  // {n} is equivalent to {n,n}
                  max = Some(min)
                }
                // Expect closing }
                if tokenizer.peek() != Some('}') {
                  // Not a valid quantifier, treat as literal
                  tokenizer.pos = start + 1
                  tokenizer.add_token(TokenKind::Char_('{'), start)
                } else {
                  let _ = tokenizer.advance()
                  tokenizer.add_token(QuantifierRange(min, max), start)
                  // Check for lazy or possessive modifier
                  if tokenizer.peek() == Some('?') {
                    let _ = tokenizer.advance()
                    tokenizer.add_token(Lazy, tokenizer.pos - 1)
                  } else if tokenizer.peek() == Some('+') {
                    let _ = tokenizer.advance()
                    tokenizer.add_token(Possessive, tokenizer.pos - 1)
                  }
                }
              }
              // Not a quantifier, treat as literal character
              _ => tokenizer.add_token(TokenKind::Char_('{'), start)
            }
          // Escape sequence
          '\\' =>
            match tokenizer.parse_escape() {
              Ok(kind) => tokenizer.add_token(kind, start)
              Err(e) => return Err(e)
            }
          // POSIX class [:name:] - handled inside character class
          // For now, treat as literal character
          _ => tokenizer.add_token(TokenKind::Char_(c), start)
        }
    }
  }
  tokenizer.add_token(EOF, tokenizer.pos)
  Ok(tokenizer.tokens)
}
