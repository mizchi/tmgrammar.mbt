///| AST node types for Oniguruma regex patterns
/// Based on oniguruma-parser AST structure

///|
/// Target ES version for code generation
pub enum Target {
  ES2018 // Basic Unicode support
  ES2024 // Unicode Sets (flag v)
  ES2025 // Flag groups, atomic groups
}

///|
/// Result of regex conversion
pub struct RegExpDetails {
  pattern : String
  flags : String
}

///|
/// Options for parsing and conversion
pub struct Options {
  flags : String
  target : Target
  // TextMate compatibility options
  tm_grammar : Bool // Allow orphan backreferences
}

///|
/// Default options
pub fn Options::default() -> Options {
  { flags: "", target: ES2024, tm_grammar: false, }
}

///|
/// Parse/conversion error
pub enum ParseError {
  SyntaxError(String, Int32) // message, position
  TransformError(String)
  UnsupportedFeature(String)
}

// ============================================
// Token Types
// ============================================

///|
/// Token kind for lexer
pub(all) enum TokenKind {
  // Literals
  Char_(Char) // renamed to avoid conflict with Char type
  // Escaped sequences
  EscapeChar(Char) // \n, \t, etc.
  EscapeHex(Int32) // \xNN
  EscapeUnicode(Int32) // \uNNNN, \u{NNNN}
  EscapeOctal(Int32) // \NNN
  EscapeControl(Char) // \cX
  // Character classes
  CharClassStart // [
  CharClassEnd // ]
  CharClassNegate // ^
  CharClassRange // -
  // Shorthand classes
  ShorthandDigit // \d
  ShorthandNotDigit // \D
  ShorthandWord // \w
  ShorthandNotWord // \W
  ShorthandSpace // \s
  ShorthandNotSpace // \S
  ShorthandHorizontalSpace // \h
  ShorthandNotHorizontalSpace // \H
  ShorthandVerticalSpace // \v
  ShorthandNotVerticalSpace // \V
  ShorthandNewline // \R
  ShorthandNotNewline // \N
  ShorthandGrapheme // \X
  ShorthandAny // . (dot)
  // Unicode properties
  UnicodeProperty(String, Bool) // name, negated
  // POSIX classes
  PosixClass(String, Bool) // name, negated
  // Groups
  GroupStart // (
  GroupEnd // )
  NonCapturingGroupStart // (?:
  NamedGroupStart(String) // (?<name>
  AtomicGroupStart // (?>
  LookaheadStart // (?=
  NegativeLookaheadStart // (?!
  LookbehindStart // (?<=
  NegativeLookbehindStart // (?<!
  AbsenceStart // (?~
  ConditionalStart // (?(
  DefineStart // (?(DEFINE)
  // Backreferences
  BackrefNumber(Int32) // \1, \2, etc.
  BackrefName(String) // \k<name>
  // Subroutines
  SubroutineNumber(Int32) // \g<1>
  SubroutineName(String) // \g<name>
  SubroutineRecursion // \g<0>, (?R)
  // Quantifiers
  ZeroOrMore // *
  OneOrMore // +
  ZeroOrOne // ?
  QuantifierRange(Int32, Int32?) // {n,m}
  Possessive // + after quantifier
  Lazy // ? after quantifier
  // Anchors
  AnchorStart // ^
  AnchorEnd // $
  AnchorWordBoundary // \b
  AnchorNotWordBoundary // \B
  AnchorStringStart // \A
  AnchorStringEnd // \z
  AnchorStringEndBeforeNewline // \Z
  AnchorSearchStart // \G
  AnchorKeep // \K
  // Alternation
  Alternation // |
  // Flags/Directives
  FlagGroup(String) // (?imx)
  FlagGroupScoped(String) // (?imx:...)
  // Special
  Comment(String) // (?#...)
  EOF
}

///|
/// Token with position
pub struct Token {
  kind : TokenKind
  start : Int32
  end : Int32
}

// ============================================
// AST Node Types
// ============================================

///|
/// Root node containing the regex pattern
pub struct Regex {
  pattern : Node
  flags : Flags
}

///|
/// Regex flags
pub struct Flags {
  mut ignore_case : Bool // i
  mut multiline : Bool // m
  mut dot_all : Bool // s
  mut extended : Bool // x
  mut global : Bool // g
  mut sticky : Bool // y
  mut unicode : Bool // u
  mut unicode_sets : Bool // v
}

///|
/// Default flags
pub fn Flags::default() -> Flags {
  {
    ignore_case: false,
    multiline: false,
    dot_all: false,
    extended: false,
    global: false,
    sticky: false,
    unicode: false,
    unicode_sets: false,
  }
}

///|
/// Main AST node enum
pub enum Node {
  // Pattern containers
  Pattern(Array[Node]) // Root pattern (sequence of alternatives)
  Alternative(Array[Node]) // Sequence of nodes
  // Groups
  Group(GroupKind, Array[Node])
  // Characters
  Character(Char)
  CharacterEscape(Int32) // Unicode code point
  // Character classes
  CharacterClass(Bool, Array[CharacterClassElement]) // negated, elements
  CharacterSet(CharacterSetKind)
  UnicodeProperty(String, String, Bool) // category, value, negated
  PosixClass(String, Bool) // name, negated
  // Quantifiers
  Quantified(Node, Quantifier)
  // Backreferences
  Backreference(BackreferenceKind)
  // Subroutines
  Subroutine(SubroutineKind)
  // Anchors/Assertions
  Assertion(AssertionKind)
  LookaroundAssertion(LookaroundKind, Array[Node])
  // Special
  AbsenceFunction(Array[Node])
  Directive(DirectiveKind)
  Keep // \K
  // Alternation (for internal use)
  Disjunction(Array[Node])
}

///|
/// Group kinds
pub enum GroupKind {
  Capturing(String?) // None = numbered, Some(name) = named
  NonCapturing
  Atomic
}

///|
/// Character class element
pub enum CharacterClassElement {
  Single(Char)
  SingleEscape(Int32) // Code point
  Range(Char, Char)
  RangeEscape(Int32, Int32) // Code points
  Nested(Bool, Array[CharacterClassElement]) // negated, elements
  CharacterSet(CharacterSetKind)
  UnicodeProperty(String, String, Bool)
  PosixClass(String, Bool)
  Intersection(Array[CharacterClassElement]) // &&
  Subtraction(Array[CharacterClassElement]) // --
}

///|
/// Character set kinds (\d, \w, \s, etc.)
pub enum CharacterSetKind {
  Digit(Bool) // negated
  Word(Bool)
  Space(Bool)
  HorizontalSpace(Bool)
  VerticalSpace(Bool)
  Newline // \R
  NotNewline // \N
  Grapheme // \X
  Any // .
}

///|
/// Quantifier specification
pub struct Quantifier {
  min : Int32
  max : Int32? // None = unbounded
  greedy : Bool
  possessive : Bool
}

///|
/// Backreference kinds
pub enum BackreferenceKind {
  Number(Int32)
  Name(String)
  Relative(Int32) // \k<-1>
}

///|
/// Subroutine/recursion kinds
pub enum SubroutineKind {
  Number(Int32)
  Name(String)
  Relative(Int32)
  Recursion // \g<0> or (?R)
}

///|
/// Simple assertion kinds
pub enum AssertionKind {
  Start // ^
  End // $
  WordBoundary // \b
  NotWordBoundary // \B
  StringStart // \A
  StringEnd // \z
  StringEndBeforeNewline // \Z
  SearchStart // \G
}

///|
/// Lookaround assertion kinds
pub enum LookaroundKind {
  Lookahead
  NegativeLookahead
  Lookbehind
  NegativeLookbehind
}

///|
/// Directive kinds (inline flags)
pub enum DirectiveKind {
  Flags(Flags) // (?imx)
  FlagsScoped(Flags, Array[Node]) // (?imx:...)
}

// ============================================
// AST Construction Helpers
// ============================================

///|
/// Create a character node
pub fn Node::char(c : Char) -> Node {
  Character(c)
}

///|
/// Create a character escape node
pub fn Node::char_escape(cp : Int32) -> Node {
  CharacterEscape(cp)
}

///|
/// Create an alternative (sequence)
pub fn Node::alt(nodes : Array[Node]) -> Node {
  Alternative(nodes)
}

///|
/// Create a pattern (alternatives)
pub fn Node::pattern(alts : Array[Node]) -> Node {
  Pattern(alts)
}

///|
/// Create a capturing group
pub fn Node::capturing_group(nodes : Array[Node]) -> Node {
  Group(Capturing(None), nodes)
}

///|
/// Create a named capturing group
pub fn Node::named_group(name : String, nodes : Array[Node]) -> Node {
  Group(Capturing(Some(name)), nodes)
}

///|
/// Create a non-capturing group
pub fn Node::non_capturing_group(nodes : Array[Node]) -> Node {
  Group(NonCapturing, nodes)
}

///|
/// Create an atomic group
pub fn Node::atomic_group(nodes : Array[Node]) -> Node {
  Group(Atomic, nodes)
}

///|
/// Create a quantified node
pub fn Node::quantify(
  node : Node,
  min : Int32,
  max : Int32?,
  greedy~ : Bool = true,
  possessive~ : Bool = false,
) -> Node {
  Quantified(node, { min, max, greedy, possessive, })
}

///|
/// Create a zero-or-more quantifier
pub fn Node::zero_or_more(node : Node, greedy~ : Bool = true) -> Node {
  Node::quantify(node, 0, None, greedy~)
}

///|
/// Create a one-or-more quantifier
pub fn Node::one_or_more(node : Node, greedy~ : Bool = true) -> Node {
  Node::quantify(node, 1, None, greedy~)
}

///|
/// Create a zero-or-one quantifier
pub fn Node::optional(node : Node, greedy~ : Bool = true) -> Node {
  Node::quantify(node, 0, Some(1), greedy~)
}

///|
/// Create a character class
pub fn Node::char_class(
  negated : Bool,
  elements : Array[CharacterClassElement],
) -> Node {
  CharacterClass(negated, elements)
}
