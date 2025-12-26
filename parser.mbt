///| Parser for Oniguruma regex patterns
/// Converts tokens into an AST

///|
/// Parser state
priv struct Parser {
  tokens : Array[Token]
  mut pos : Int
  mut capture_count : Int
  captures : Array[String?] // name for each capture group
}

///|
/// Create a new parser
fn Parser::new(tokens : Array[Token]) -> Parser {
  { tokens, pos: 0, capture_count: 0, captures: [] }
}

///|
/// Check if a token kind is EOF
fn is_eof(kind : TokenKind) -> Bool {
  match kind {
    EOF => true
    _ => false
  }
}

///|
/// Check if we're at end of tokens
fn Parser::at_end(self : Parser) -> Bool {
  self.pos >= self.tokens.length() || is_eof(self.tokens[self.pos].kind)
}

///|
/// Peek current token
fn Parser::peek(self : Parser) -> TokenKind {
  if self.pos >= self.tokens.length() {
    EOF
  } else {
    self.tokens[self.pos].kind
  }
}

///|
/// Advance and return current token kind
fn Parser::advance(self : Parser) -> TokenKind {
  if self.at_end() {
    EOF
  } else {
    let kind = self.tokens[self.pos].kind
    self.pos += 1
    kind
  }
}

///|
/// Check if current token is Alternation
fn Parser::is_alternation(self : Parser) -> Bool {
  match self.peek() {
    Alternation => true
    _ => false
  }
}

///|
/// Check if current token is GroupEnd
fn Parser::is_group_end(self : Parser) -> Bool {
  match self.peek() {
    GroupEnd => true
    _ => false
  }
}

///|
/// Check if current token is CharClassEnd
fn Parser::is_char_class_end(self : Parser) -> Bool {
  match self.peek() {
    CharClassEnd => true
    _ => false
  }
}

///|
/// Check if current token is CharClassNegate
fn Parser::is_char_class_negate(self : Parser) -> Bool {
  match self.peek() {
    CharClassNegate => true
    _ => false
  }
}

///|
/// Check if current token is CharClassRange
fn Parser::is_char_class_range(self : Parser) -> Bool {
  match self.peek() {
    CharClassRange => true
    _ => false
  }
}

///|
/// Consume alternation token if present
fn Parser::match_alternation(self : Parser) -> Bool {
  if self.is_alternation() {
    let _ = self.advance()
    true
  } else {
    false
  }
}

///|
/// Consume group end token if present
fn Parser::match_group_end(self : Parser) -> Bool {
  if self.is_group_end() {
    let _ = self.advance()
    true
  } else {
    false
  }
}

///|
/// Consume char class end token if present
fn Parser::match_char_class_end(self : Parser) -> Bool {
  if self.is_char_class_end() {
    let _ = self.advance()
    true
  } else {
    false
  }
}

///|
/// Consume char class negate token if present
fn Parser::match_char_class_negate(self : Parser) -> Bool {
  if self.is_char_class_negate() {
    let _ = self.advance()
    true
  } else {
    false
  }
}

///|
/// Parse the entire pattern
pub fn parse(pattern : String, flags : String) -> Result[Regex, String] {
  match tokenize(pattern) {
    Err(e) => Err(e)
    Ok(tokens) => {
      let parser = Parser::new(tokens)
      match parser.parse_pattern() {
        Err(e) => Err(e)
        Ok(node) => {
          let parsed_flags = parse_flags(flags)
          Ok({ pattern: node, flags: parsed_flags })
        }
      }
    }
  }
}

///|
/// Parse flags string into Flags struct
fn parse_flags(flags : String) -> Flags {
  let result = Flags::default()
  for c in flags {
    match c {
      'i' => result.ignore_case = true
      'm' => result.multiline = true
      's' => result.dot_all = true
      'x' => result.extended = true
      'g' => result.global = true
      'y' => result.sticky = true
      'u' => result.unicode = true
      'v' => result.unicode_sets = true
      _ => ()
    }
  }
  result
}

///|
/// Parse a pattern (top-level alternation)
fn Parser::parse_pattern(self : Parser) -> Result[Node, String] {
  let alts : Array[Node] = []
  match self.parse_alternative() {
    Err(e) => return Err(e)
    Ok(alt) => alts.push(alt)
  }
  while self.match_alternation() {
    match self.parse_alternative() {
      Err(e) => return Err(e)
      Ok(alt) => alts.push(alt)
    }
  }
  if alts.length() == 1 {
    Ok(alts[0])
  } else {
    Ok(Node::Pattern(alts))
  }
}

///|
/// Parse an alternative (sequence of terms)
fn Parser::parse_alternative(self : Parser) -> Result[Node, String] {
  let nodes : Array[Node] = []
  while not(self.at_end()) {
    match self.peek() {
      Alternation | GroupEnd | EOF => break
      _ =>
        match self.parse_term() {
          Err(e) => return Err(e)
          Ok(node) => nodes.push(node)
        }
    }
  }
  if nodes.length() == 1 {
    Ok(nodes[0])
  } else {
    Ok(Node::Alternative(nodes))
  }
}

///|
/// Parse a term (atom with optional quantifier)
fn Parser::parse_term(self : Parser) -> Result[Node, String] {
  match self.parse_atom() {
    Err(e) => Err(e)
    Ok(atom) =>
      // Check for quantifier
      match self.peek() {
        ZeroOrMore => {
          let _ = self.advance()
          let (greedy, possessive) = self.parse_quantifier_modifier()
          Ok(Quantified(atom, { min: 0, max: None, greedy, possessive }))
        }
        OneOrMore => {
          let _ = self.advance()
          let (greedy, possessive) = self.parse_quantifier_modifier()
          Ok(Quantified(atom, { min: 1, max: None, greedy, possessive }))
        }
        ZeroOrOne => {
          let _ = self.advance()
          let (greedy, possessive) = self.parse_quantifier_modifier()
          Ok(Quantified(atom, { min: 0, max: Some(1), greedy, possessive }))
        }
        QuantifierRange(min, max) => {
          let _ = self.advance()
          let (greedy, possessive) = self.parse_quantifier_modifier()
          Ok(Quantified(atom, { min, max, greedy, possessive }))
        }
        _ => Ok(atom)
      }
  }
}

///|
/// Parse quantifier modifier (lazy or possessive)
fn Parser::parse_quantifier_modifier(self : Parser) -> (Bool, Bool) {
  match self.peek() {
    Lazy => {
      let _ = self.advance()
      (false, false) // lazy
    }
    Possessive => {
      let _ = self.advance()
      (true, true) // possessive
    }
    _ => (true, false) // greedy (default)
  }
}

///|
/// Parse an atom (single element)
fn Parser::parse_atom(self : Parser) -> Result[Node, String] {
  match self.advance() {
    // Character literals
    TokenKind::Char_(c) => Ok(Node::Character(c))
    // Escape sequences
    EscapeChar(c) => Ok(Node::Character(c))
    EscapeHex(cp) => Ok(Node::CharacterEscape(cp))
    EscapeUnicode(cp) => Ok(Node::CharacterEscape(cp))
    EscapeOctal(cp) => Ok(Node::CharacterEscape(cp))
    EscapeControl(c) => {
      // Control character: \cX -> X & 0x1F
      let cp = c.to_int() & 0x1F
      Ok(Node::CharacterEscape(cp))
    }
    // Character classes
    ShorthandDigit => Ok(CharacterSet(Digit(false)))
    ShorthandNotDigit => Ok(CharacterSet(Digit(true)))
    ShorthandWord => Ok(CharacterSet(Word(false)))
    ShorthandNotWord => Ok(CharacterSet(Word(true)))
    ShorthandSpace => Ok(CharacterSet(Space(false)))
    ShorthandNotSpace => Ok(CharacterSet(Space(true)))
    ShorthandHorizontalSpace => Ok(CharacterSet(HorizontalSpace(false)))
    ShorthandNotHorizontalSpace => Ok(CharacterSet(HorizontalSpace(true)))
    ShorthandVerticalSpace => Ok(CharacterSet(VerticalSpace(false)))
    ShorthandNotVerticalSpace => Ok(CharacterSet(VerticalSpace(true)))
    ShorthandNewline => Ok(CharacterSet(CharacterSetKind::Newline))
    ShorthandNotNewline => Ok(CharacterSet(NotNewline))
    ShorthandGrapheme => Ok(CharacterSet(Grapheme))
    ShorthandAny => Ok(CharacterSet(CharacterSetKind::Any))
    // Unicode properties
    UnicodeProperty(name, negated) =>
      // Parse property name (may contain = for category=value)
      if name.contains("=") {
        let parts = name.split("=").collect()
        if parts.length() == 2 {
          Ok(
            Node::UnicodeProperty(
              parts[0].to_string(),
              parts[1].to_string(),
              negated,
            ),
          )
        } else {
          Ok(Node::UnicodeProperty("General_Category", name, negated))
        }
      } else {
        Ok(Node::UnicodeProperty("General_Category", name, negated))
      }
    // POSIX classes
    PosixClass(name, negated) => Ok(Node::PosixClass(name, negated))
    // Anchors
    AnchorStart => Ok(Assertion(AssertionKind::Start))
    AnchorEnd => Ok(Assertion(AssertionKind::End))
    AnchorWordBoundary => Ok(Assertion(WordBoundary))
    AnchorNotWordBoundary => Ok(Assertion(NotWordBoundary))
    AnchorStringStart => Ok(Assertion(AssertionKind::StringStart))
    AnchorStringEnd => Ok(Assertion(AssertionKind::StringEnd))
    AnchorStringEndBeforeNewline => Ok(Assertion(StringEndBeforeNewline))
    AnchorSearchStart => Ok(Assertion(SearchStart))
    AnchorKeep => Ok(Node::Keep)
    // Backreferences
    BackrefNumber(n) => Ok(Backreference(BackreferenceKind::Number(n)))
    BackrefName(name) => Ok(Backreference(BackreferenceKind::Name(name)))
    // Subroutines
    SubroutineNumber(n) => Ok(Subroutine(SubroutineKind::Number(n)))
    SubroutineName(name) => Ok(Subroutine(SubroutineKind::Name(name)))
    SubroutineRecursion => Ok(Subroutine(SubroutineKind::Recursion))
    // Character class
    CharClassStart => self.parse_character_class()
    // Groups
    GroupStart => self.parse_group(Capturing(None))
    NonCapturingGroupStart => self.parse_group(NonCapturing)
    NamedGroupStart(name) => self.parse_group(Capturing(Some(name)))
    AtomicGroupStart => self.parse_group(Atomic)
    LookaheadStart => self.parse_lookaround(LookaroundKind::Lookahead)
    NegativeLookaheadStart => self.parse_lookaround(NegativeLookahead)
    LookbehindStart => self.parse_lookaround(LookaroundKind::Lookbehind)
    NegativeLookbehindStart => self.parse_lookaround(NegativeLookbehind)
    AbsenceStart => self.parse_absence()
    // Flag groups
    FlagGroup(flags) => {
      // Inline flag toggle, followed by )
      if not(self.match_group_end()) {
        return Err("Expected ) after flag group")
      }
      let parsed = parse_flags(flags)
      Ok(Directive(DirectiveKind::Flags(parsed)))
    }
    FlagGroupScoped(flags) => {
      // Scoped flags (?imx:...)
      let parsed = parse_flags(flags)
      match self.parse_pattern() {
        Err(e) => Err(e)
        Ok(content) => {
          if not(self.match_group_end()) {
            return Err("Expected ) after scoped flag group")
          }
          Ok(Directive(FlagsScoped(parsed, [content])))
        }
      }
    }
    Comment(_) => {
      // Comments are skipped in parsing, consume closing )
      if not(self.match_group_end()) {
        return Err("Expected ) after comment")
      }
      // Return empty alternative
      Ok(Node::Alternative([]))
    }
    // Define and conditional groups (complex, simplified here)
    DefineStart => {
      // Skip until matching )
      let mut depth = 1
      while depth > 0 && not(self.at_end()) {
        match self.advance() {
          GroupStart
          | NonCapturingGroupStart
          | AtomicGroupStart
          | LookaheadStart
          | NegativeLookaheadStart
          | LookbehindStart
          | NegativeLookbehindStart
          | AbsenceStart
          | DefineStart
          | ConditionalStart => depth += 1
          NamedGroupStart(_) | FlagGroupScoped(_) => depth += 1
          GroupEnd => depth -= 1
          _ => ()
        }
      }
      // DEFINE group produces no match
      Ok(Node::Alternative([]))
    }
    ConditionalStart =>
      // Simplified: treat as non-capturing group
      match self.parse_pattern() {
        Err(e) => Err(e)
        Ok(content) => {
          if not(self.match_group_end()) {
            // Try to find closing paren
            while not(self.at_end()) && not(self.match_group_end()) {
              let _ = self.advance()

            }
          }
          Ok(Group(NonCapturing, [content]))
        }
      }
    // Standalone `]` is a literal character (outside of character class)
    CharClassEnd => Ok(Node::Character(']'))
    EOF => Err("Unexpected end of pattern")
    _ => Err("Unexpected token")
  }
}

///|
/// Parse a character class [...]
fn Parser::parse_character_class(self : Parser) -> Result[Node, String] {
  let negated = self.match_char_class_negate()
  let elements : Array[CharacterClassElement] = []
  while not(self.at_end()) && not(self.is_char_class_end()) {
    match self.parse_char_class_element() {
      Err(e) => return Err(e)
      Ok(elem) => elements.push(elem)
    }
  }
  if not(self.match_char_class_end()) {
    return Err("Unterminated character class")
  }
  Ok(CharacterClass(negated, elements))
}

///|
/// Check if next token is a dash (for character class range)
fn Parser::is_dash(self : Parser) -> Bool {
  match self.peek() {
    TokenKind::Char_('-') => true
    _ => false
  }
}

///|
/// Parse a single character class element
fn Parser::parse_char_class_element(
  self : Parser,
) -> Result[CharacterClassElement, String] {
  match self.advance() {
    TokenKind::Char_(c) =>
      // Check for range: a-z
      if self.is_dash() && not(self.is_char_class_end()) {
        let _ = self.advance() // consume -
        // Check if next is end of class (then - is literal)
        if self.is_char_class_end() {
          self.pos -= 1 // put back -
          Ok(CharacterClassElement::Single(c))
        } else {
          match self.advance() {
            TokenKind::Char_(end_c) =>
              Ok(CharacterClassElement::Range(c, end_c))
            _ => Err("Invalid character class range")
          }
        }
      } else {
        Ok(CharacterClassElement::Single(c))
      }
    EscapeChar(c) => Ok(CharacterClassElement::Single(c))
    EscapeHex(cp) => Ok(CharacterClassElement::SingleEscape(cp))
    EscapeUnicode(cp) => Ok(CharacterClassElement::SingleEscape(cp))
    EscapeOctal(cp) => Ok(CharacterClassElement::SingleEscape(cp))
    EscapeControl(c) => {
      let cp = c.to_int() & 0x1F
      Ok(CharacterClassElement::SingleEscape(cp))
    }
    ShorthandDigit => Ok(CharacterClassElement::CharacterSet(Digit(false)))
    ShorthandNotDigit => Ok(CharacterClassElement::CharacterSet(Digit(true)))
    ShorthandWord => Ok(CharacterClassElement::CharacterSet(Word(false)))
    ShorthandNotWord => Ok(CharacterClassElement::CharacterSet(Word(true)))
    ShorthandSpace => Ok(CharacterClassElement::CharacterSet(Space(false)))
    ShorthandNotSpace => Ok(CharacterClassElement::CharacterSet(Space(true)))
    ShorthandHorizontalSpace =>
      Ok(CharacterClassElement::CharacterSet(HorizontalSpace(false)))
    ShorthandNotHorizontalSpace =>
      Ok(CharacterClassElement::CharacterSet(HorizontalSpace(true)))
    ShorthandVerticalSpace =>
      Ok(CharacterClassElement::CharacterSet(VerticalSpace(false)))
    ShorthandNotVerticalSpace =>
      Ok(CharacterClassElement::CharacterSet(VerticalSpace(true)))
    UnicodeProperty(name, negated) =>
      Ok(
        CharacterClassElement::UnicodeProperty(
          "General_Category", name, negated,
        ),
      )
    PosixClass(name, negated) =>
      Ok(CharacterClassElement::PosixClass(name, negated))
    // Metacharacters inside character class are literal
    ShorthandAny => Ok(CharacterClassElement::Single('.'))
    ZeroOrMore => Ok(CharacterClassElement::Single('*'))
    OneOrMore => Ok(CharacterClassElement::Single('+'))
    ZeroOrOne => Ok(CharacterClassElement::Single('?'))
    AnchorStart => Ok(CharacterClassElement::Single('^')) // ^ not at start is literal
    AnchorEnd => Ok(CharacterClassElement::Single('$'))
    Alternation => Ok(CharacterClassElement::Single('|'))
    GroupStart => Ok(CharacterClassElement::Single('('))
    GroupEnd => Ok(CharacterClassElement::Single(')'))
    // Quantifier range tokens are treated as literal when in character class
    QuantifierRange(_, _) => Ok(CharacterClassElement::Single('{'))
    // Lazy/Possessive modifiers are literal in character class
    Lazy => Ok(CharacterClassElement::Single('?'))
    Possessive => Ok(CharacterClassElement::Single('+'))
    // Other special tokens as literals
    CharClassEnd => Ok(CharacterClassElement::Single(']'))
    CharClassNegate => Ok(CharacterClassElement::Single('^'))
    CharClassStart => {
      // Nested character class
      let negated = self.match_char_class_negate()
      let nested_elems : Array[CharacterClassElement] = []
      while not(self.at_end()) && not(self.is_char_class_end()) {
        match self.parse_char_class_element() {
          Err(e) => return Err(e)
          Ok(elem) => nested_elems.push(elem)
        }
      }
      if not(self.match_char_class_end()) {
        return Err("Unterminated nested character class")
      }
      Ok(CharacterClassElement::Nested(negated, nested_elems))
    }
    CharClassRange =>
      // - at start is literal
      Ok(CharacterClassElement::Single('-'))
    _ => Err("Unexpected token in character class")
  }
}

///|
/// Parse a group
fn Parser::parse_group(self : Parser, kind : GroupKind) -> Result[Node, String] {
  // Track capture number for capturing groups
  match kind {
    Capturing(name) => {
      self.capture_count += 1
      self.captures.push(name)
    }
    _ => ()
  }
  match self.parse_pattern() {
    Err(e) => Err(e)
    Ok(content) => {
      if not(self.match_group_end()) {
        return Err("Unterminated group")
      }
      Ok(Group(kind, [content]))
    }
  }
}

///|
/// Parse a lookaround assertion
fn Parser::parse_lookaround(
  self : Parser,
  kind : LookaroundKind,
) -> Result[Node, String] {
  match self.parse_pattern() {
    Err(e) => Err(e)
    Ok(content) => {
      if not(self.match_group_end()) {
        return Err("Unterminated lookaround")
      }
      Ok(LookaroundAssertion(kind, [content]))
    }
  }
}

///|
/// Parse an absence function (?~...)
fn Parser::parse_absence(self : Parser) -> Result[Node, String] {
  match self.parse_pattern() {
    Err(e) => Err(e)
    Ok(content) => {
      if not(self.match_group_end()) {
        return Err("Unterminated absence function")
      }
      Ok(AbsenceFunction([content]))
    }
  }
}
