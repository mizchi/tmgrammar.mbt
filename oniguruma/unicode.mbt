///| Unicode property maps and POSIX class definitions
/// Based on oniguruma-parser unicode.ts and oniguruma-to-es unicode.js

// ============================================
// POSIX Character Classes
// ============================================

///|
/// POSIX class name to Unicode property/pattern mapping
/// Returns the equivalent Unicode pattern for each POSIX class
pub fn posix_to_unicode(name : String, negated : Bool) -> String {
  let pattern = match name {
    "alnum" => "\\p{Alpha}\\p{Nd}"
    "alpha" => "\\p{Alpha}"
    "ascii" => "\\x00-\\x7F"
    "blank" => "\\p{Zs}\\t"
    "cntrl" => "\\p{Cc}"
    "digit" => "\\p{Nd}"
    "graph" => "[^\\p{space}\\p{Cc}\\p{Cn}\\p{Cs}]"
    "lower" => "\\p{Lower}"
    "print" => "[\\p{Graph}\\p{Zs}]"
    "punct" => "\\p{P}"
    "space" => "\\p{space}"
    "upper" => "\\p{Upper}"
    "word" => "\\p{Alpha}\\p{M}\\p{Nd}\\p{Pc}"
    "xdigit" => "0-9A-Fa-f"
    _ => name
  }
  if negated {
    "[^\{pattern}]"
  } else {
    "[\{pattern}]"
  }
}

// ============================================
// JavaScript Unicode Properties (ES2024)
// ============================================

///|
/// Map Oniguruma property name to JavaScript property name
pub fn map_unicode_property(name : String) -> String? {
  // General Categories
  match name.to_lower() {
    // Letters
    "l" | "letter" => Some("L")
    "lu" | "uppercase_letter" => Some("Lu")
    "ll" | "lowercase_letter" => Some("Ll")
    "lt" | "titlecase_letter" => Some("Lt")
    "lm" | "modifier_letter" => Some("Lm")
    "lo" | "other_letter" => Some("Lo")
    "lc" | "cased_letter" => Some("LC")
    // Marks
    "m" | "mark" => Some("M")
    "mn" | "nonspacing_mark" => Some("Mn")
    "mc" | "spacing_mark" => Some("Mc")
    "me" | "enclosing_mark" => Some("Me")
    // Numbers
    "n" | "number" => Some("N")
    "nd" | "decimal_number" => Some("Nd")
    "nl" | "letter_number" => Some("Nl")
    "no" | "other_number" => Some("No")
    // Punctuation
    "p" | "punctuation" => Some("P")
    "pc" | "connector_punctuation" => Some("Pc")
    "pd" | "dash_punctuation" => Some("Pd")
    "ps" | "open_punctuation" => Some("Ps")
    "pe" | "close_punctuation" => Some("Pe")
    "pi" | "initial_punctuation" => Some("Pi")
    "pf" | "final_punctuation" => Some("Pf")
    "po" | "other_punctuation" => Some("Po")
    // Symbols
    "s" | "symbol" => Some("S")
    "sm" | "math_symbol" => Some("Sm")
    "sc" | "currency_symbol" => Some("Sc")
    "sk" | "modifier_symbol" => Some("Sk")
    "so" | "other_symbol" => Some("So")
    // Separators
    "z" | "separator" => Some("Z")
    "zs" | "space_separator" => Some("Zs")
    "zl" | "line_separator" => Some("Zl")
    "zp" | "paragraph_separator" => Some("Zp")
    // Other
    "c" | "other" => Some("C")
    "cc" | "control" => Some("Cc")
    "cf" | "format" => Some("Cf")
    "cs" | "surrogate" => Some("Cs")
    "co" | "private_use" => Some("Co")
    "cn" | "unassigned" => Some("Cn")
    // Binary Properties
    "ascii" => Some("ASCII")
    "alpha" | "alphabetic" => Some("Alpha")
    "any" => Some("Any")
    "assigned" => Some("Assigned")
    "emoji" => Some("Emoji")
    "emoji_component" => Some("Emoji_Component")
    "emoji_modifier" => Some("Emoji_Modifier")
    "emoji_modifier_base" => Some("Emoji_Modifier_Base")
    "emoji_presentation" => Some("Emoji_Presentation")
    "extended_pictographic" => Some("Extended_Pictographic")
    "hex" | "hex_digit" => Some("Hex_Digit")
    "id_continue" | "idc" => Some("ID_Continue")
    "id_start" | "ids" => Some("ID_Start")
    "lower" | "lowercase" => Some("Lower")
    "upper" | "uppercase" => Some("Upper")
    "white_space" | "wspace" | "space" => Some("White_Space")
    "xid_continue" | "xidc" => Some("XID_Continue")
    "xid_start" | "xids" => Some("XID_Start")
    "ahex" | "ascii_hex_digit" => Some("ASCII_Hex_Digit")
    "bidi_control" | "bidi_c" => Some("Bidi_Control")
    "dash" => Some("Dash")
    "deprecated" | "dep" => Some("Deprecated")
    "diacritic" | "dia" => Some("Diacritic")
    "extender" | "ext" => Some("Extender")
    "grapheme_base" | "gr_base" => Some("Grapheme_Base")
    "grapheme_extend" | "gr_ext" => Some("Grapheme_Extend")
    "ideographic" | "ideo" => Some("Ideographic")
    "ids_binary_operator" | "idsb" => Some("IDS_Binary_Operator")
    "ids_trinary_operator" | "idst" => Some("IDS_Trinary_Operator")
    "join_control" | "join_c" => Some("Join_Control")
    "logical_order_exception" | "loe" => Some("Logical_Order_Exception")
    "math" => Some("Math")
    "noncharacter_code_point" | "nchar" => Some("Noncharacter_Code_Point")
    "pattern_syntax" | "pat_syn" => Some("Pattern_Syntax")
    "pattern_white_space" | "pat_ws" => Some("Pattern_White_Space")
    "quotation_mark" | "qmark" => Some("Quotation_Mark")
    "radical" => Some("Radical")
    "regional_indicator" | "ri" => Some("Regional_Indicator")
    "sentence_terminal" | "sterm" => Some("Sentence_Terminal")
    "soft_dotted" | "sd" => Some("Soft_Dotted")
    "terminal_punctuation" | "term" => Some("Terminal_Punctuation")
    "unified_ideograph" | "uideo" => Some("Unified_Ideograph")
    "variation_selector" | "vs" => Some("Variation_Selector")
    // Script values (common ones)
    "latin" => Some("Script=Latin")
    "greek" => Some("Script=Greek")
    "cyrillic" => Some("Script=Cyrillic")
    "arabic" => Some("Script=Arabic")
    "hebrew" => Some("Script=Hebrew")
    "han" => Some("Script=Han")
    "hiragana" => Some("Script=Hiragana")
    "katakana" => Some("Script=Katakana")
    "hangul" => Some("Script=Hangul")
    "thai" => Some("Script=Thai")
    "common" => Some("Script=Common")
    "inherited" => Some("Script=Inherited")
    _ => None
  }
}

///|
/// Normalize a Unicode property name (lowercase, remove underscores/hyphens)
pub fn normalize_property_name(name : String) -> String {
  let mut result = ""
  for c in name {
    match c {
      '_' | '-' => ()
      _ => result = result + c.to_string().to_lower()
    }
  }
  result
}

// ============================================
// Case Folding
// ============================================

///|
/// Special case folding pairs that differ from simple case conversion
/// These are cases where Unicode case folding is more complex
pub struct CaseFoldPair {
  lower : Int32 // Code point
  upper : Int32 // Code point
}

///|
/// Get special case folding pairs
/// Returns pairs of code points that should be treated as equivalent
/// when doing case-insensitive matching
pub fn get_case_fold_pairs() -> Array[CaseFoldPair] {
  [
    // German sharp s
    { lower: 0x00DF, upper: 0x1E9E, }, // ß ↔ ẞ
    // Long s
    { lower: 0x0073, upper: 0x017F, }, // s ↔ ſ
    // Kelvin sign
    { lower: 0x006B, upper: 0x212A, }, // k ↔ K (Kelvin)
    // Angstrom sign
    { lower: 0x00E5, upper: 0x212B, }, // å ↔ Å (Angstrom)
    // Greek small letter iota with dialytika and tonos
    { lower: 0x0390, upper: 0x0390, }, // ΐ (no uppercase)
    // Greek small letter upsilon with dialytika and tonos
    { lower: 0x03B0, upper: 0x03B0, }, // ΰ (no uppercase)
    // Greek final sigma
    { lower: 0x03C2, upper: 0x03A3, }, // ς ↔ Σ
    // Greek small letter omega
    { lower: 0x03C9, upper: 0x03A9, }, // ω ↔ Ω
    { lower: 0x03C9, upper: 0x2126, }, // ω ↔ Ω (Ohm sign)
  ]
}

///|
/// Check if a code point has special case folding behavior
pub fn has_special_case_folding(cp : Int32) -> Bool {
  match cp {
    0x00DF | 0x1E9E => true // ß, ẞ
    0x0073 | 0x017F => true // s, ſ
    0x006B | 0x212A => true // k, K (Kelvin)
    0x00E5 | 0x212B => true // å, Å (Angstrom)
    0x0130 | 0x0131 => true // İ, ı (Turkish)
    0x03C2 | 0x03A3 => true // ς, Σ (Greek)
    0x03C9 | 0x03A9 | 0x2126 => true // ω, Ω, Ω
    _ => false
  }
}

// ============================================
// Character Escapes
// ============================================

///|
/// Map escape character to its meaning
pub fn escape_char_value(c : Char) -> Int32? {
  match c {
    'n' => Some(0x0A) // newline
    'r' => Some(0x0D) // carriage return
    't' => Some(0x09) // tab
    'f' => Some(0x0C) // form feed
    'v' => Some(0x0B) // vertical tab
    'a' => Some(0x07) // bell
    'e' => Some(0x1B) // escape
    '0' => Some(0x00) // null
    _ => None
  }
}

///|
/// Check if a character is a regex metacharacter that needs escaping
pub fn is_metachar(c : Char) -> Bool {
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
    | '/' => true
    _ => false
  }
}

///|
/// Check if a character is valid in a character class without escaping
pub fn is_safe_in_char_class(c : Char) -> Bool {
  match c {
    ']' | '\\' | '^' | '-' => false
    _ => true
  }
}

// ============================================
// Code Point Utilities
// ============================================

///|
/// Check if code point is in the BMP (Basic Multilingual Plane)
pub fn is_bmp(cp : Int32) -> Bool {
  cp >= 0 && cp <= 0xFFFF
}

///|
/// Check if code point is a surrogate
pub fn is_surrogate(cp : Int32) -> Bool {
  cp >= 0xD800 && cp <= 0xDFFF
}

///|
/// Check if code point is a high surrogate
pub fn is_high_surrogate(cp : Int32) -> Bool {
  cp >= 0xD800 && cp <= 0xDBFF
}

///|
/// Check if code point is a low surrogate
pub fn is_low_surrogate(cp : Int32) -> Bool {
  cp >= 0xDC00 && cp <= 0xDFFF
}

///|
/// Convert code point to UTF-16 surrogate pair if needed
pub fn to_utf16(cp : Int32) -> (Int32, Int32?) {
  if cp <= 0xFFFF {
    (cp, None)
  } else {
    let cp2 = cp - 0x10000
    let high = 0xD800 + (cp2 >> 10)
    let low = 0xDC00 + (cp2 & 0x3FF)
    (high, Some(low))
  }
}

///|
/// Format code point as hex escape (\xNN or \u{NNNN})
pub fn format_code_point(cp : Int32) -> String {
  if cp <= 0xFF {
    let hex = cp.to_string() // TODO: proper hex formatting
    "\\x\{hex}"
  } else if cp <= 0xFFFF {
    let hex = cp.to_string()
    "\\u\{hex}"
  } else {
    let hex = cp.to_string()
    "\\u{\{hex}}"
  }
}
