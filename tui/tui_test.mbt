///| Tests for TUI ANSI highlighter

///|
test "AnsiColor::to_fg returns correct codes" {
  assert_eq(@tui.Black.to_fg(), "30")
  assert_eq(@tui.Red.to_fg(), "31")
  assert_eq(@tui.BrightBlue.to_fg(), "94")
  assert_eq(@tui.Rgb(255, 128, 0).to_fg(), "38;2;255;128;0")
  assert_eq(@tui.Color256(196).to_fg(), "38;5;196")
}

///|
test "AnsiColor::to_bg returns correct codes" {
  assert_eq(@tui.Black.to_bg(), "40")
  assert_eq(@tui.Red.to_bg(), "41")
  assert_eq(@tui.BrightBlue.to_bg(), "104")
  assert_eq(@tui.Rgb(255, 128, 0).to_bg(), "48;2;255;128;0")
}

///|
test "colorize applies ANSI codes" {
  let result = @tui.colorize("hello", fg=@tui.Red)
  assert_true(result.contains("\u001b["))
  assert_true(result.contains("31"))
  assert_true(result.contains("\u001b[0m"))
  assert_true(result.contains("hello"))
}

///|
test "colorize with style" {
  let result = @tui.colorize("bold", fg=@tui.Blue, style=@tui.Bold)
  assert_true(result.contains("1")) // Bold code
  assert_true(result.contains("34")) // Blue fg code
}

///|
test "TermTheme::get_color finds matching rule" {
  let theme = @tui.TermTheme::new("test", rules=[
    @tui.TermThemeRule::new("keyword", @tui.TermColor::new(fg=@tui.Blue)),
    @tui.TermThemeRule::new(
      "keyword.control",
      @tui.TermColor::new(fg=@tui.Magenta),
    ),
  ])

  // Should match more specific rule
  let color1 = theme.get_color(["keyword.control.if", "source.js"])
  assert_true(color1.fg is Some(@tui.Magenta))

  // Should match general rule
  let color2 = theme.get_color(["keyword.other", "source.js"])
  assert_true(color2.fg is Some(@tui.Blue))
}

///|
test "tokenize_plain splits by newlines" {
  let lines = @tui.tokenize_plain("hello\nworld")
  assert_eq(lines.length(), 2)
  assert_eq(lines[0].tokens[0].content, "hello")
  assert_eq(lines[1].tokens[0].content, "world")
}

///|
test "render_to_ansi produces output" {
  let lines = [
    @tui.TermLine::new([
      @tui.TermToken::new("const", scopes=["keyword"]),
      @tui.TermToken::new(" ", scopes=[]),
      @tui.TermToken::new("x", scopes=["variable"]),
    ]),
  ]
  let result = @tui.render_to_ansi(lines, @tui.dark_theme())
  assert_true(result.contains("const"))
  assert_true(result.contains("x"))
}

///|
test "render_to_ansi with line numbers" {
  let lines = [
    @tui.TermLine::new([@tui.TermToken::new("line1")]),
    @tui.TermLine::new([@tui.TermToken::new("line2")]),
  ]
  let options = @tui.TermRenderOptions::new(line_numbers=true)
  let result = @tui.render_to_ansi(lines, @tui.dark_theme(), options~)
  assert_true(result.contains("1"))
  assert_true(result.contains("2"))
  assert_true(result.contains("│"))
}

///|
test "dark_theme has rules" {
  let theme = @tui.dark_theme()
  assert_eq(theme.name, "dark")
  assert_true(theme.rules.length() > 0)
}

///|
test "light_theme has rules" {
  let theme = @tui.light_theme()
  assert_eq(theme.name, "light")
  assert_true(theme.rules.length() > 0)
}

///|
test "monokai_theme has rules" {
  let theme = @tui.monokai_theme()
  assert_eq(theme.name, "monokai")
  assert_true(theme.rules.length() > 0)
}
