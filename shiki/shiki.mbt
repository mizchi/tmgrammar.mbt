///| Shiki-compatible HTML highlighter
/// Generates HTML output compatible with shiki's format

///|
/// A highlighted token with scope and content
pub struct HighlightToken {
  /// The text content
  content : String
  /// TextMate scope names (e.g., ["keyword.control", "source.js"])
  scopes : Array[String]
}

///|
pub fn HighlightToken::new(
  content : String,
  scopes~ : Array[String] = [],
) -> HighlightToken {
  { content, scopes, }
}

///|
/// A line of highlighted tokens
pub struct HighlightedLine {
  tokens : Array[HighlightToken]
}

///|
pub fn HighlightedLine::new(tokens : Array[HighlightToken]) -> HighlightedLine {
  { tokens, }
}

///|
/// Theme color definition
pub struct ThemeColor {
  /// Foreground color (hex, e.g., "#D4D4D4")
  foreground : String?
  /// Background color (hex)
  background : String?
  /// Font style (e.g., "italic", "bold", "underline")
  font_style : String?
}

///|
pub fn ThemeColor::new(
  foreground? : String,
  background? : String,
  font_style? : String,
) -> ThemeColor {
  { foreground, background, font_style, }
}

///|
/// Theme rule mapping scope to colors
pub struct ThemeRule {
  /// Scope selector (e.g., "keyword", "string.quoted")
  scope : String
  /// Colors for this scope
  color : ThemeColor
}

///|
pub fn ThemeRule::new(scope : String, color : ThemeColor) -> ThemeRule {
  { scope, color, }
}

///|
/// A syntax highlighting theme
pub struct Theme {
  /// Theme name
  name : String
  /// Default foreground color
  foreground : String
  /// Default background color
  background : String
  /// Scope-specific rules
  rules : Array[ThemeRule]
}

///|
pub fn Theme::new(
  name : String,
  foreground~ : String = "#D4D4D4",
  background~ : String = "#1E1E1E",
  rules~ : Array[ThemeRule] = [],
) -> Theme {
  { name, foreground, background, rules, }
}

///|
/// Find matching color for a token's scopes
pub fn Theme::get_color(self : Theme, scopes : Array[String]) -> ThemeColor {
  let mut best_match : ThemeColor? = None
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
    None => ThemeColor::new(foreground=self.foreground)
  }
}

///|
/// HTML rendering options
pub struct RenderOptions {
  /// Include line numbers
  line_numbers : Bool
  /// Custom CSS class for pre element
  pre_class : String?
  /// Custom CSS class for code element
  code_class : String?
  /// Language identifier
  language : String?
}

///|
pub fn RenderOptions::new(
  line_numbers~ : Bool = false,
  pre_class? : String,
  code_class? : String,
  language? : String,
) -> RenderOptions {
  { line_numbers, pre_class, code_class, language, }
}

///|
/// Default render options
pub fn RenderOptions::default() -> RenderOptions {
  RenderOptions::new()
}

///|
/// Render highlighted lines to shiki-compatible HTML
pub fn render_to_html(
  lines : Array[HighlightedLine],
  theme : Theme,
  options~ : RenderOptions = RenderOptions::default(),
) -> String {
  let buf = StringBuilder::new()

  // Pre element with theme styling
  buf.write_string("<pre class=\"shiki ")
  buf.write_string(theme.name)
  match options.pre_class {
    Some(cls) => {
      buf.write_char(' ')
      buf.write_string(cls)
    }
    None => ()
  }
  buf.write_string("\" style=\"background-color:")
  buf.write_string(theme.background)
  buf.write_string(";color:")
  buf.write_string(theme.foreground)
  buf.write_string("\">")

  // Code element
  buf.write_string("<code")
  match options.code_class {
    Some(cls) => {
      buf.write_string(" class=\"")
      buf.write_string(cls)
      buf.write_char('"')
    }
    None => ()
  }
  match options.language {
    Some(lang) => {
      buf.write_string(" data-language=\"")
      buf.write_string(lang)
      buf.write_char('"')
    }
    None => ()
  }
  buf.write_char('>')

  // Render each line
  for i, line in lines {
    buf.write_string("<span class=\"line\"")
    if options.line_numbers {
      buf.write_string(" data-line=\"")
      buf.write_string((i + 1).to_string())
      buf.write_char('"')
    }
    buf.write_char('>')

    // Render tokens in line
    for token in line.tokens {
      render_token_to_buf(token, theme, buf)
    }
    buf.write_string("</span>")
    if i < lines.length() - 1 {
      buf.write_char('\n')
    }
  }
  buf.write_string("</code></pre>")
  buf.to_string()
}

///|
/// Render a single token to buffer
fn render_token_to_buf(
  token : HighlightToken,
  theme : Theme,
  buf : StringBuilder,
) -> Unit {
  let color = theme.get_color(token.scopes)

  // Check if we need any styling
  let has_style = color.foreground is Some(_) ||
    color.background is Some(_) ||
    color.font_style is Some(_)
  if has_style {
    buf.write_string("<span style=\"")
    let mut needs_separator = false
    match color.foreground {
      Some(fg) => {
        buf.write_string("color:")
        buf.write_string(fg)
        needs_separator = true
      }
      None => ()
    }
    match color.background {
      Some(bg) => {
        if needs_separator {
          buf.write_char(';')
        }
        buf.write_string("background-color:")
        buf.write_string(bg)
        needs_separator = true
      }
      None => ()
    }
    match color.font_style {
      Some(style) => {
        if needs_separator {
          buf.write_char(';')
        }
        if style == "italic" {
          buf.write_string("font-style:italic")
        } else if style == "bold" {
          buf.write_string("font-weight:bold")
        } else if style == "underline" {
          buf.write_string("text-decoration:underline")
        }
      }
      None => ()
    }
    buf.write_string("\">")
    write_escaped_html(token.content, buf)
    buf.write_string("</span>")
  } else {
    write_escaped_html(token.content, buf)
  }
}

///|
/// Escape HTML special characters
fn write_escaped_html(s : String, buf : StringBuilder) -> Unit {
  for c in s {
    match c {
      '<' => buf.write_string("&lt;")
      '>' => buf.write_string("&gt;")
      '&' => buf.write_string("&amp;")
      '"' => buf.write_string("&quot;")
      '\'' => buf.write_string("&#39;")
      _ => buf.write_char(c)
    }
  }
}

///|
/// Escape HTML special characters (string version)
pub fn escape_html(s : String) -> String {
  let buf = StringBuilder::new()
  write_escaped_html(s, buf)
  buf.to_string()
}

///|
/// Built-in dark theme (similar to VS Code Dark+)
pub fn dark_plus_theme() -> Theme {
  Theme::new("dark-plus", foreground="#D4D4D4", background="#1E1E1E", rules=[
    ThemeRule::new("comment", ThemeColor::new(foreground="#6A9955")),
    ThemeRule::new("string", ThemeColor::new(foreground="#CE9178")),
    ThemeRule::new("constant.numeric", ThemeColor::new(foreground="#B5CEA8")),
    ThemeRule::new("constant.language", ThemeColor::new(foreground="#569CD6")),
    ThemeRule::new("keyword", ThemeColor::new(foreground="#569CD6")),
    ThemeRule::new("keyword.control", ThemeColor::new(foreground="#C586C0")),
    ThemeRule::new("keyword.operator", ThemeColor::new(foreground="#D4D4D4")),
    ThemeRule::new("storage", ThemeColor::new(foreground="#569CD6")),
    ThemeRule::new("storage.type", ThemeColor::new(foreground="#569CD6")),
    ThemeRule::new(
      "entity.name.function",
      ThemeColor::new(foreground="#DCDCAA"),
    ),
    ThemeRule::new("entity.name.type", ThemeColor::new(foreground="#4EC9B0")),
    ThemeRule::new("entity.name.class", ThemeColor::new(foreground="#4EC9B0")),
    ThemeRule::new("variable", ThemeColor::new(foreground="#9CDCFE")),
    ThemeRule::new("variable.parameter", ThemeColor::new(foreground="#9CDCFE")),
    ThemeRule::new("support.function", ThemeColor::new(foreground="#DCDCAA")),
    ThemeRule::new("support.type", ThemeColor::new(foreground="#4EC9B0")),
    ThemeRule::new("punctuation", ThemeColor::new(foreground="#D4D4D4")),
  ])
}

///|
/// Built-in light theme (similar to VS Code Light+)
pub fn light_plus_theme() -> Theme {
  Theme::new("light-plus", foreground="#000000", background="#FFFFFF", rules=[
    ThemeRule::new("comment", ThemeColor::new(foreground="#008000")),
    ThemeRule::new("string", ThemeColor::new(foreground="#A31515")),
    ThemeRule::new("constant.numeric", ThemeColor::new(foreground="#098658")),
    ThemeRule::new("constant.language", ThemeColor::new(foreground="#0000FF")),
    ThemeRule::new("keyword", ThemeColor::new(foreground="#0000FF")),
    ThemeRule::new("keyword.control", ThemeColor::new(foreground="#AF00DB")),
    ThemeRule::new("keyword.operator", ThemeColor::new(foreground="#000000")),
    ThemeRule::new("storage", ThemeColor::new(foreground="#0000FF")),
    ThemeRule::new("storage.type", ThemeColor::new(foreground="#0000FF")),
    ThemeRule::new(
      "entity.name.function",
      ThemeColor::new(foreground="#795E26"),
    ),
    ThemeRule::new("entity.name.type", ThemeColor::new(foreground="#267F99")),
    ThemeRule::new("entity.name.class", ThemeColor::new(foreground="#267F99")),
    ThemeRule::new("variable", ThemeColor::new(foreground="#001080")),
    ThemeRule::new("variable.parameter", ThemeColor::new(foreground="#001080")),
    ThemeRule::new("support.function", ThemeColor::new(foreground="#795E26")),
    ThemeRule::new("support.type", ThemeColor::new(foreground="#267F99")),
    ThemeRule::new("punctuation", ThemeColor::new(foreground="#000000")),
  ])
}

///|
/// Simple tokenizer that creates plain tokens (no highlighting)
pub fn tokenize_plain(code : String) -> Array[HighlightedLine] {
  let lines : Array[HighlightedLine] = []
  let current_line : Array[HighlightToken] = []
  let current_token = StringBuilder::new()
  for c in code {
    if c == '\n' {
      if current_token.to_string().length() > 0 {
        current_line.push(HighlightToken::new(current_token.to_string()))
        current_token.reset()
      }
      lines.push(HighlightedLine::new(current_line.copy()))
      current_line.clear()
    } else {
      current_token.write_char(c)
    }
  }

  // Handle last line
  if current_token.to_string().length() > 0 {
    current_line.push(HighlightToken::new(current_token.to_string()))
  }
  if current_line.length() > 0 {
    lines.push(HighlightedLine::new(current_line.copy()))
  }
  lines
}
