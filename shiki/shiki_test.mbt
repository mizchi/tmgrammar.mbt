///| Tests for shiki-compatible HTML highlighter

///|
test "escape_html escapes special characters" {
  assert_eq(escape_html("<div>"), "&lt;div&gt;")
  assert_eq(escape_html("a & b"), "a &amp; b")
  assert_eq(escape_html("\"quote\""), "&quot;quote&quot;")
  assert_eq(escape_html("it's"), "it&#39;s")
}

///|
test "tokenize_plain splits by newlines" {
  let lines = tokenize_plain("hello\nworld")
  assert_eq(lines.length(), 2)
  assert_eq(lines[0].tokens[0].content, "hello")
  assert_eq(lines[1].tokens[0].content, "world")
}

///|
test "tokenize_plain handles single line" {
  let lines = tokenize_plain("hello")
  assert_eq(lines.length(), 1)
  assert_eq(lines[0].tokens[0].content, "hello")
}

///|
test "Theme::get_color finds matching rule" {
  let theme = Theme::new("test", rules=[
    ThemeRule::new("keyword", ThemeColor::new(foreground="#FF0000")),
    ThemeRule::new("keyword.control", ThemeColor::new(foreground="#00FF00")),
  ])

  // Should match more specific rule
  let color1 = theme.get_color(["keyword.control.if", "source.js"])
  assert_eq(color1.foreground, Some("#00FF00"))

  // Should match general rule
  let color2 = theme.get_color(["keyword.other", "source.js"])
  assert_eq(color2.foreground, Some("#FF0000"))

  // Should fall back to default
  let color3 = theme.get_color(["string", "source.js"])
  assert_eq(color3.foreground, Some("#D4D4D4"))
}

///|
test "render_to_html generates valid shiki HTML" {
  let lines = [
    HighlightedLine::new([
      HighlightToken::new("const", scopes=["keyword"]),
      HighlightToken::new(" ", scopes=[]),
      HighlightToken::new("x", scopes=["variable"]),
    ]),
  ]
  let theme = Theme::new(
    "test-theme",
    foreground="#FFFFFF",
    background="#000000",
    rules=[
      ThemeRule::new("keyword", ThemeColor::new(foreground="#FF0000")),
      ThemeRule::new("variable", ThemeColor::new(foreground="#00FF00")),
    ],
  )
  let html = render_to_html(lines, theme)

  // Check structure
  assert_true(html.has_prefix("<pre class=\"shiki test-theme\""))
  assert_true(html.contains("background-color:#000000"))
  assert_true(html.contains("<code>"))
  assert_true(html.contains("<span class=\"line\">"))
  assert_true(html.contains("</code></pre>"))
}

///|
test "render_to_html escapes content" {
  let lines = [
    HighlightedLine::new([HighlightToken::new("<script>alert(1)</script>")]),
  ]
  let theme = dark_plus_theme()
  let html = render_to_html(lines, theme)
  assert_true(html.contains("&lt;script&gt;"))
  assert_false(html.contains("<script>"))
}

///|
test "render_to_html with line numbers" {
  let lines = [
    HighlightedLine::new([HighlightToken::new("line1")]),
    HighlightedLine::new([HighlightToken::new("line2")]),
  ]
  let theme = dark_plus_theme()
  let options = RenderOptions::new(line_numbers=true)
  let html = render_to_html(lines, theme, options~)
  assert_true(html.contains("data-line=\"1\""))
  assert_true(html.contains("data-line=\"2\""))
}

///|
test "render_to_html with language attribute" {
  let lines = [HighlightedLine::new([HighlightToken::new("code")])]
  let theme = dark_plus_theme()
  let options = RenderOptions::new(language="javascript")
  let html = render_to_html(lines, theme, options~)
  assert_true(html.contains("data-language=\"javascript\""))
}

///|
test "dark_plus_theme has expected colors" {
  let theme = dark_plus_theme()
  assert_eq(theme.name, "dark-plus")
  assert_eq(theme.foreground, "#D4D4D4")
  assert_eq(theme.background, "#1E1E1E")
  assert_true(theme.rules.length() > 0)
}

///|
test "light_plus_theme has expected colors" {
  let theme = light_plus_theme()
  assert_eq(theme.name, "light-plus")
  assert_eq(theme.foreground, "#000000")
  assert_eq(theme.background, "#FFFFFF")
  assert_true(theme.rules.length() > 0)
}
