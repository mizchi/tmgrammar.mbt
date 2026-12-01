///| TUI - Terminal User Interface highlighter
/// Outputs syntax highlighting using ANSI escape codes

// ANSI escape code constants

///|
fn esc() -> String {
  "\u001b["
}

///|
fn reset() -> String {
  "\u001b[0m"
}

///|
/// ANSI color codes (foreground)
pub(all) enum AnsiColor {
  Black
  Red
  Green
  Yellow
  Blue
  Magenta
  Cyan
  White
  BrightBlack
  BrightRed
  BrightGreen
  BrightYellow
  BrightBlue
  BrightMagenta
  BrightCyan
  BrightWhite
  Rgb(Int32, Int32, Int32)
  Color256(Int32)
  Default
}

///|
/// Convert AnsiColor to foreground escape code
pub fn AnsiColor::to_fg(self : AnsiColor) -> String {
  match self {
    Black => "30"
    Red => "31"
    Green => "32"
    Yellow => "33"
    Blue => "34"
    Magenta => "35"
    Cyan => "36"
    White => "37"
    BrightBlack => "90"
    BrightRed => "91"
    BrightGreen => "92"
    BrightYellow => "93"
    BrightBlue => "94"
    BrightMagenta => "95"
    BrightCyan => "96"
    BrightWhite => "97"
    Rgb(r, g, b) => "38;2;\{r};\{g};\{b}"
    Color256(n) => "38;5;\{n}"
    Default => "39"
  }
}

///|
/// Convert AnsiColor to background escape code
pub fn AnsiColor::to_bg(self : AnsiColor) -> String {
  match self {
    Black => "40"
    Red => "41"
    Green => "42"
    Yellow => "43"
    Blue => "44"
    Magenta => "45"
    Cyan => "46"
    White => "47"
    BrightBlack => "100"
    BrightRed => "101"
    BrightGreen => "102"
    BrightYellow => "103"
    BrightBlue => "104"
    BrightMagenta => "105"
    BrightCyan => "106"
    BrightWhite => "107"
    Rgb(r, g, b) => "48;2;\{r};\{g};\{b}"
    Color256(n) => "48;5;\{n}"
    Default => "49"
  }
}

///|
/// Text style attributes
pub(all) enum AnsiStyle {
  Bold
  Dim
  Italic
  Underline
  None
}

///|
fn AnsiStyle::to_code(self : AnsiStyle) -> String {
  match self {
    Bold => "1"
    Dim => "2"
    Italic => "3"
    Underline => "4"
    None => "0"
  }
}

///|
/// Terminal theme color definition
pub struct TermColor {
  fg : AnsiColor?
  bg : AnsiColor?
  style : AnsiStyle?
}

///|
pub fn TermColor::new(
  fg? : AnsiColor,
  bg? : AnsiColor,
  style? : AnsiStyle,
) -> TermColor {
  { fg, bg, style, }
}

///|
/// Terminal theme rule
pub struct TermThemeRule {
  scope : String
  color : TermColor
}

///|
pub fn TermThemeRule::new(scope : String, color : TermColor) -> TermThemeRule {
  { scope, color, }
}

///|
/// Terminal theme
pub struct TermTheme {
  name : String
  default_fg : AnsiColor
  default_bg : AnsiColor
  rules : Array[TermThemeRule]
}

///|
pub fn TermTheme::new(
  name : String,
  default_fg~ : AnsiColor = White,
  default_bg~ : AnsiColor = Default,
  rules~ : Array[TermThemeRule] = [],
) -> TermTheme {
  { name, default_fg, default_bg, rules, }
}

///|
/// Find matching color for scopes
pub fn TermTheme::get_color(
  self : TermTheme,
  scopes : Array[String],
) -> TermColor {
  let mut best_match : TermColor? = None
  let mut best_score = 0
  for rule in self.rules {
    for scope in scopes {
      if scope.has_prefix(rule.scope) || scope == rule.scope {
        let score = rule.scope.length()
        if score > best_score {
          best_score = score
          best_match = Some(rule.color)
        }
      }
    }
  }
  match best_match {
    Some(color) => color
    None => TermColor::new(fg=self.default_fg)
  }
}

///|
/// A highlighted token (reusing concept from shiki)
pub struct TermToken {
  content : String
  scopes : Array[String]
}

///|
pub fn TermToken::new(
  content : String,
  scopes~ : Array[String] = [],
) -> TermToken {
  { content, scopes, }
}

///|
/// A line of tokens
pub struct TermLine {
  tokens : Array[TermToken]
}

///|
pub fn TermLine::new(tokens : Array[TermToken]) -> TermLine {
  { tokens, }
}

///|
/// Render options for terminal output
pub struct TermRenderOptions {
  line_numbers : Bool
  line_number_fg : AnsiColor
  line_number_separator : String
}

///|
pub fn TermRenderOptions::new(
  line_numbers~ : Bool = false,
  line_number_fg~ : AnsiColor = BrightBlack,
  line_number_separator~ : String = " │ ",
) -> TermRenderOptions {
  { line_numbers, line_number_fg, line_number_separator, }
}

///|
pub fn TermRenderOptions::default() -> TermRenderOptions {
  TermRenderOptions::new()
}

///|
/// Render lines to ANSI-colored string
pub fn render_to_ansi(
  lines : Array[TermLine],
  theme : TermTheme,
  options~ : TermRenderOptions = TermRenderOptions::default(),
) -> String {
  let buf = StringBuilder::new()
  let line_count = lines.length()
  let line_width = line_count.to_string().length()
  for i, line in lines {
    // Line numbers
    if options.line_numbers {
      let line_num = (i + 1).to_string()
      let padding = line_width - line_num.length()

      // Apply line number color
      buf.write_string(esc())
      buf.write_string(options.line_number_fg.to_fg())
      buf.write_char('m')
      for j = 0; j < padding; j = j + 1 {
        buf.write_char(' ')
      }
      buf.write_string(line_num)
      buf.write_string(options.line_number_separator)
      buf.write_string(reset())
    }

    // Render tokens
    for token in line.tokens {
      render_token_to_buf(token, theme, buf)
    }
    if i < line_count - 1 {
      buf.write_char('\n')
    }
  }
  buf.to_string()
}

///|
/// Render a single token with ANSI codes
fn render_token_to_buf(
  token : TermToken,
  theme : TermTheme,
  buf : StringBuilder,
) -> Unit {
  let color = theme.get_color(token.scopes)
  let has_style = color.fg is Some(_) ||
    color.bg is Some(_) ||
    color.style is Some(_)
  if has_style {
    buf.write_string(esc())
    let mut first = true
    match color.style {
      Some(style) if not(style is None) => {
        buf.write_string(style.to_code())
        first = false
      }
      _ => ()
    }
    match color.fg {
      Some(fg) => {
        if not(first) {
          buf.write_char(';')
        }
        buf.write_string(fg.to_fg())
        first = false
      }
      None => ()
    }
    match color.bg {
      Some(bg) => {
        if not(first) {
          buf.write_char(';')
        }
        buf.write_string(bg.to_bg())
      }
      None => ()
    }
    buf.write_char('m')
    buf.write_string(token.content)
    buf.write_string(reset())
  } else {
    buf.write_string(token.content)
  }
}

///|
/// Apply ANSI color to a string
pub fn colorize(
  s : String,
  fg? : AnsiColor,
  bg? : AnsiColor,
  style? : AnsiStyle,
) -> String {
  let buf = StringBuilder::new()
  buf.write_string(esc())
  let mut first = true
  match style {
    Some(st) if not(st is None) => {
      buf.write_string(st.to_code())
      first = false
    }
    _ => ()
  }
  match fg {
    Some(f) => {
      if not(first) {
        buf.write_char(';')
      }
      buf.write_string(f.to_fg())
      first = false
    }
    None => ()
  }
  match bg {
    Some(b) => {
      if not(first) {
        buf.write_char(';')
      }
      buf.write_string(b.to_bg())
    }
    None => ()
  }
  buf.write_char('m')
  buf.write_string(s)
  buf.write_string(reset())
  buf.to_string()
}

///|
/// Built-in dark theme for terminal
pub fn dark_theme() -> TermTheme {
  TermTheme::new("dark", default_fg=White, rules=[
    TermThemeRule::new("comment", TermColor::new(fg=BrightBlack, style=Italic)),
    TermThemeRule::new("string", TermColor::new(fg=Green)),
    TermThemeRule::new("constant.numeric", TermColor::new(fg=Cyan)),
    TermThemeRule::new("constant.language", TermColor::new(fg=Blue)),
    TermThemeRule::new("keyword", TermColor::new(fg=Blue, style=Bold)),
    TermThemeRule::new("keyword.control", TermColor::new(fg=Magenta)),
    TermThemeRule::new("keyword.operator", TermColor::new(fg=White)),
    TermThemeRule::new("storage", TermColor::new(fg=Blue)),
    TermThemeRule::new("storage.type", TermColor::new(fg=Blue)),
    TermThemeRule::new("entity.name.function", TermColor::new(fg=Yellow)),
    TermThemeRule::new("entity.name.type", TermColor::new(fg=Cyan)),
    TermThemeRule::new("entity.name.class", TermColor::new(fg=Cyan, style=Bold)),
    TermThemeRule::new("variable", TermColor::new(fg=White)),
    TermThemeRule::new("variable.parameter", TermColor::new(fg=BrightWhite)),
    TermThemeRule::new("support.function", TermColor::new(fg=Yellow)),
    TermThemeRule::new("support.type", TermColor::new(fg=Cyan)),
    TermThemeRule::new("punctuation", TermColor::new(fg=White)),
  ])
}

///|
/// Built-in light theme for terminal
pub fn light_theme() -> TermTheme {
  TermTheme::new("light", default_fg=Black, rules=[
    TermThemeRule::new("comment", TermColor::new(fg=BrightBlack, style=Italic)),
    TermThemeRule::new("string", TermColor::new(fg=Red)),
    TermThemeRule::new("constant.numeric", TermColor::new(fg=Cyan)),
    TermThemeRule::new("constant.language", TermColor::new(fg=Blue)),
    TermThemeRule::new("keyword", TermColor::new(fg=Blue, style=Bold)),
    TermThemeRule::new("keyword.control", TermColor::new(fg=Magenta)),
    TermThemeRule::new("keyword.operator", TermColor::new(fg=Black)),
    TermThemeRule::new("storage", TermColor::new(fg=Blue)),
    TermThemeRule::new("storage.type", TermColor::new(fg=Blue)),
    TermThemeRule::new("entity.name.function", TermColor::new(fg=Magenta)),
    TermThemeRule::new("entity.name.type", TermColor::new(fg=Cyan)),
    TermThemeRule::new("entity.name.class", TermColor::new(fg=Cyan, style=Bold)),
    TermThemeRule::new("variable", TermColor::new(fg=Black)),
    TermThemeRule::new("variable.parameter", TermColor::new(fg=BrightBlack)),
    TermThemeRule::new("support.function", TermColor::new(fg=Magenta)),
    TermThemeRule::new("support.type", TermColor::new(fg=Cyan)),
    TermThemeRule::new("punctuation", TermColor::new(fg=Black)),
  ])
}

///|
/// Monokai-inspired theme for terminal
pub fn monokai_theme() -> TermTheme {
  TermTheme::new("monokai", default_fg=White, rules=[
    TermThemeRule::new(
      "comment",
      TermColor::new(fg=Rgb(117, 113, 94), style=Italic),
    ),
    TermThemeRule::new("string", TermColor::new(fg=Rgb(230, 219, 116))),
    TermThemeRule::new(
      "constant.numeric",
      TermColor::new(fg=Rgb(174, 129, 255)),
    ),
    TermThemeRule::new(
      "constant.language",
      TermColor::new(fg=Rgb(174, 129, 255)),
    ),
    TermThemeRule::new("keyword", TermColor::new(fg=Rgb(249, 38, 114))),
    TermThemeRule::new("keyword.control", TermColor::new(fg=Rgb(249, 38, 114))),
    TermThemeRule::new("storage", TermColor::new(fg=Rgb(249, 38, 114))),
    TermThemeRule::new(
      "storage.type",
      TermColor::new(fg=Rgb(102, 217, 239), style=Italic),
    ),
    TermThemeRule::new(
      "entity.name.function",
      TermColor::new(fg=Rgb(166, 226, 46)),
    ),
    TermThemeRule::new(
      "entity.name.type",
      TermColor::new(fg=Rgb(102, 217, 239)),
    ),
    TermThemeRule::new(
      "entity.name.class",
      TermColor::new(fg=Rgb(166, 226, 46), style=Underline),
    ),
    TermThemeRule::new("variable", TermColor::new(fg=White)),
    TermThemeRule::new(
      "support.function",
      TermColor::new(fg=Rgb(102, 217, 239)),
    ),
    TermThemeRule::new("punctuation", TermColor::new(fg=White)),
  ])
}

///|
/// Simple tokenizer for plain text (no highlighting)
pub fn tokenize_plain(code : String) -> Array[TermLine] {
  let lines : Array[TermLine] = []
  let current_line : Array[TermToken] = []
  let current_token = StringBuilder::new()
  for c in code {
    if c == '\n' {
      if current_token.to_string().length() > 0 {
        current_line.push(TermToken::new(current_token.to_string()))
        current_token.reset()
      }
      lines.push(TermLine::new(current_line.copy()))
      current_line.clear()
    } else {
      current_token.write_char(c)
    }
  }

  // Handle last line
  if current_token.to_string().length() > 0 {
    current_line.push(TermToken::new(current_token.to_string()))
  }
  if current_line.length() > 0 {
    lines.push(TermLine::new(current_line.copy()))
  }
  lines
}
