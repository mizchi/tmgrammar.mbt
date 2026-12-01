///|
/// TUI Example - demonstrates ANSI terminal highlighting
fn main {
  println("=== TUI Module Demo ===\n")

  // Basic colorize examples
  println("--- Basic Colors ---")
  println(@tui.colorize("Red text", fg=@tui.Red))
  println(@tui.colorize("Green text", fg=@tui.Green))
  println(@tui.colorize("Blue text", fg=@tui.Blue))
  println(@tui.colorize("Yellow text", fg=@tui.Yellow))
  println(@tui.colorize("Magenta text", fg=@tui.Magenta))
  println(@tui.colorize("Cyan text", fg=@tui.Cyan))
  println("")

  // Bright colors
  println("--- Bright Colors ---")
  println(@tui.colorize("Bright Red", fg=@tui.BrightRed))
  println(@tui.colorize("Bright Green", fg=@tui.BrightGreen))
  println(@tui.colorize("Bright Blue", fg=@tui.BrightBlue))
  println("")

  // Styles
  println("--- Styles ---")
  println(@tui.colorize("Bold text", fg=@tui.White, style=@tui.Bold))
  println(@tui.colorize("Italic text", fg=@tui.White, style=@tui.Italic))
  println(@tui.colorize("Underline text", fg=@tui.White, style=@tui.Underline))
  println(@tui.colorize("Dim text", fg=@tui.White, style=@tui.Dim))
  println("")

  // Combined styles
  println("--- Combined Styles ---")
  println(@tui.colorize("Bold Red", fg=@tui.Red, style=@tui.Bold))
  println(@tui.colorize("Italic Green", fg=@tui.Green, style=@tui.Italic))
  println(
    @tui.colorize(
      "Bold Blue on Yellow",
      fg=@tui.Blue,
      bg=@tui.Yellow,
      style=@tui.Bold,
    ),
  )
  println("")

  // RGB colors (TrueColor - requires terminal support)
  println("--- RGB Colors (TrueColor) ---")
  println(@tui.colorize("Orange (RGB)", fg=@tui.Rgb(255, 165, 0)))
  println(@tui.colorize("Pink (RGB)", fg=@tui.Rgb(255, 105, 180)))
  println(@tui.colorize("Teal (RGB)", fg=@tui.Rgb(0, 128, 128)))
  println("")

  // 256 colors
  println("--- 256 Colors ---")
  println(@tui.colorize("Color 196 (Red)", fg=@tui.Color256(196)))
  println(@tui.colorize("Color 46 (Green)", fg=@tui.Color256(46)))
  println(@tui.colorize("Color 21 (Blue)", fg=@tui.Color256(21)))
  println("")

  // Themed output with tokens
  println("--- Dark Theme ---")
  let dark_lines = create_sample_tokens()
  println(@tui.render_to_ansi(dark_lines, @tui.dark_theme()))
  println("")

  println("--- Light Theme ---")
  let light_lines = create_sample_tokens()
  println(@tui.render_to_ansi(light_lines, @tui.light_theme()))
  println("")

  println("--- Monokai Theme (TrueColor) ---")
  let monokai_lines = create_sample_tokens()
  println(@tui.render_to_ansi(monokai_lines, @tui.monokai_theme()))
  println("")

  // With line numbers
  println("--- With Line Numbers ---")
  let code_lines = create_multiline_code()
  let options = @tui.TermRenderOptions::new(line_numbers=true)
  println(@tui.render_to_ansi(code_lines, @tui.dark_theme(), options~))
  println("")

  println("=== Demo Complete ===")
}

///|
fn create_sample_tokens() -> Array[@tui.TermLine] {
  [
    @tui.TermLine::new([
      @tui.TermToken::new("fn ", scopes=["keyword"]),
      @tui.TermToken::new("main", scopes=["entity.name.function"]),
      @tui.TermToken::new("() ", scopes=["punctuation"]),
      @tui.TermToken::new("{", scopes=["punctuation"]),
    ]),
    @tui.TermLine::new([
      @tui.TermToken::new("  ", scopes=[]),
      @tui.TermToken::new("// This is a comment", scopes=["comment"]),
    ]),
    @tui.TermLine::new([
      @tui.TermToken::new("  ", scopes=[]),
      @tui.TermToken::new("let ", scopes=["keyword"]),
      @tui.TermToken::new("x", scopes=["variable"]),
      @tui.TermToken::new(" = ", scopes=["punctuation"]),
      @tui.TermToken::new("42", scopes=["constant.numeric"]),
    ]),
    @tui.TermLine::new([
      @tui.TermToken::new("  ", scopes=[]),
      @tui.TermToken::new("let ", scopes=["keyword"]),
      @tui.TermToken::new("msg", scopes=["variable"]),
      @tui.TermToken::new(" = ", scopes=["punctuation"]),
      @tui.TermToken::new("\"Hello, World!\"", scopes=["string"]),
    ]),
    @tui.TermLine::new([@tui.TermToken::new("}", scopes=["punctuation"])]),
  ]
}

///|
fn create_multiline_code() -> Array[@tui.TermLine] {
  [
    @tui.TermLine::new([
      @tui.TermToken::new("pub ", scopes=["keyword"]),
      @tui.TermToken::new("fn ", scopes=["keyword"]),
      @tui.TermToken::new("fibonacci", scopes=["entity.name.function"]),
      @tui.TermToken::new("(", scopes=["punctuation"]),
      @tui.TermToken::new("n", scopes=["variable.parameter"]),
      @tui.TermToken::new(": ", scopes=["punctuation"]),
      @tui.TermToken::new("Int", scopes=["entity.name.type"]),
      @tui.TermToken::new(") -> ", scopes=["punctuation"]),
      @tui.TermToken::new("Int", scopes=["entity.name.type"]),
      @tui.TermToken::new(" {", scopes=["punctuation"]),
    ]),
    @tui.TermLine::new([
      @tui.TermToken::new("  ", scopes=[]),
      @tui.TermToken::new("if ", scopes=["keyword.control"]),
      @tui.TermToken::new("n", scopes=["variable"]),
      @tui.TermToken::new(" <= ", scopes=["keyword.operator"]),
      @tui.TermToken::new("1", scopes=["constant.numeric"]),
      @tui.TermToken::new(" {", scopes=["punctuation"]),
    ]),
    @tui.TermLine::new([
      @tui.TermToken::new("    ", scopes=[]),
      @tui.TermToken::new("return ", scopes=["keyword.control"]),
      @tui.TermToken::new("n", scopes=["variable"]),
    ]),
    @tui.TermLine::new([@tui.TermToken::new("  }", scopes=["punctuation"])]),
    @tui.TermLine::new([
      @tui.TermToken::new("  ", scopes=[]),
      @tui.TermToken::new("fibonacci", scopes=["support.function"]),
      @tui.TermToken::new("(", scopes=["punctuation"]),
      @tui.TermToken::new("n", scopes=["variable"]),
      @tui.TermToken::new(" - ", scopes=["keyword.operator"]),
      @tui.TermToken::new("1", scopes=["constant.numeric"]),
      @tui.TermToken::new(") + ", scopes=["punctuation"]),
      @tui.TermToken::new("fibonacci", scopes=["support.function"]),
      @tui.TermToken::new("(", scopes=["punctuation"]),
      @tui.TermToken::new("n", scopes=["variable"]),
      @tui.TermToken::new(" - ", scopes=["keyword.operator"]),
      @tui.TermToken::new("2", scopes=["constant.numeric"]),
      @tui.TermToken::new(")", scopes=["punctuation"]),
    ]),
    @tui.TermLine::new([@tui.TermToken::new("}", scopes=["punctuation"])]),
  ]
}
