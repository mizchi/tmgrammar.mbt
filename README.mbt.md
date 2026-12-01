# mizchi/tmgrammar

TextMate grammar based syntax highlighter for MoonBit.

Built on [oniguruma-to-es](https://github.com/slevithan/oniguruma-to-es) - converts Oniguruma regex patterns to JavaScript RegExp compatible patterns.

**Supported targets:** js, wasm, native

## Installation

```bash
moon add mizchi/tmgrammar
```

## Module Structure

```
tmgrammar/
├── oniguruma/   # Oniguruma regex to JS RegExp converter
├── shiki/       # Shiki-compatible HTML highlighter
├── tui/         # Terminal ANSI highlighter
└── grammars/    # Language grammar definitions (37 languages)
```

## Basic Usage

### Oniguruma Module

```json
{
  "import": [
    "mizchi/tmgrammar/oniguruma"
  ]
}
```

```moonbit nocheck
// Convert pattern with default options (ES2024 target)

///|
let result = @oniguruma.to_pattern("hello")

// Convert with flags

///|
let result = @oniguruma.to_pattern("pattern", flags="im")

// Convert with specific target

///|
let result = @oniguruma.to_pattern("pattern", target=@oniguruma.ES2018)
```

### Shiki Module

```json
{
  "import": [
    "mizchi/tmgrammar/shiki"
  ]
}
```

```moonbit nocheck
// Create highlighted lines

///|
let lines = [
  @shiki.HighlightedLine::new([
    @shiki.HighlightToken::new("const", scopes=["keyword"]),
    @shiki.HighlightToken::new(" x", scopes=["variable"]),
  ]),
]

// Render to HTML with theme

///|
let html = @shiki.render_to_html(lines, @shiki.dark_plus_theme())
```

### TUI Module (Terminal ANSI)

```json
{
  "import": [
    "mizchi/tmgrammar/tui"
  ]
}
```

```moonbit nocheck
// Basic colorization

///|
let colored = @tui.colorize("Hello", fg=@tui.Red, style=@tui.Bold)

// RGB TrueColor support

///|
let rgb_text = @tui.colorize("Orange", fg=@tui.Rgb(255, 165, 0))

// Render tokens with theme

///|
let lines = [
  @tui.TermLine::new([
    @tui.TermToken::new("fn ", scopes=["keyword"]),
    @tui.TermToken::new("main", scopes=["entity.name.function"]),
  ]),
]

///|
let output = @tui.render_to_ansi(lines, @tui.dark_theme())

// With line numbers

///|
let options = @tui.TermRenderOptions::new(line_numbers=true)

///|
let output = @tui.render_to_ansi(lines, @tui.monokai_theme(), options~)
```

Available themes: `dark_theme()`, `light_theme()`, `monokai_theme()`

## Grammar Plugin System

Each language grammar is available as a separate module, allowing you to load only the languages you need:

```json
{
  "import": [
    { "path": "mizchi/tmgrammar/grammars/javascript", "alias": "js_grammar" },
    { "path": "mizchi/tmgrammar/grammars/typescript", "alias": "ts_grammar" }
  ]
}
```

```moonbit nocheck
// Get grammar definition

///|
let js = @js_grammar.grammar()

// Compile all patterns to JS RegExp

///|
let compiled = js.compile()

// Access raw patterns

///|
let patterns = @js_grammar.all_patterns()

///|
let count = @js_grammar.pattern_count()
```

### Available Grammar Modules (37 languages)

**Systems & Native**
- `grammars/c` - C
- `grammars/cpp` - C++
- `grammars/rust` - Rust
- `grammars/go` - Go
- `grammars/swift` - Swift

**JVM**
- `grammars/java` - Java
- `grammars/kotlin` - Kotlin
- `grammars/scala` - Scala

**.NET**
- `grammars/csharp` - C#

**Scripting**
- `grammars/javascript` - JavaScript/JSX
- `grammars/typescript` - TypeScript/TSX
- `grammars/python` - Python
- `grammars/ruby` - Ruby
- `grammars/php` - PHP
- `grammars/lua` - Lua
- `grammars/bash` - Bash/Shell

**Functional**
- `grammars/haskell` - Haskell
- `grammars/elixir` - Elixir

**Mobile**
- `grammars/dart` - Dart/Flutter

**Web Frontend**
- `grammars/html` - HTML
- `grammars/css` - CSS
- `grammars/scss` - SCSS
- `grammars/vue` - Vue
- `grammars/svelte` - Svelte
- `grammars/astro` - Astro

**Data & Config**
- `grammars/json` - JSON
- `grammars/yaml` - YAML
- `grammars/toml` - TOML
- `grammars/xml` - XML
- `grammars/protobuf` - Protocol Buffers
- `grammars/graphql` - GraphQL
- `grammars/sql` - SQL

**DevOps & Tooling**
- `grammars/docker` - Dockerfile
- `grammars/make` - Makefile

**Other**
- `grammars/markdown` - Markdown
- `grammars/vim` - Vim script
- `grammars/moonbit` - MoonBit

## Supported Features

- Literals and escape sequences
- Character classes `[a-z]`, `[^0-9]`
- Shorthand classes `\d`, `\w`, `\s`
- Quantifiers `*`, `+`, `?`, `{n,m}`
- Lazy quantifiers `*?`, `+?`
- Groups `()`, `(?:)`, `(?<name>)`
- Lookahead `(?=)`, `(?!)`
- Lookbehind `(?<=)`, `(?<!)`
- Unicode properties `\p{...}`, `\P{...}`
- Anchors `^`, `$`, `\b`, `\B`
- Alternation `|`

## TextMate Grammar Support

Tested against real-world TextMate grammar patterns from [shikijs/textmate-grammars-themes](https://github.com/shikijs/textmate-grammars-themes):

| Language | Patterns | Passed | Success Rate |
|----------|----------|--------|--------------|
| JavaScript | 346 | 346 | 100% |
| TypeScript | 333 | 333 | 100% |
| Swift | 329 | 319 | 97% |
| PHP | 320 | 256 | 80% |
| C++ | 216 | 183 | 85% |
| Python | 216 | 216 | 100% |
| Ruby | 205 | 204 | 99% |
| C | 171 | 171 | 100% |
| Bash | 144 | 141 | 98% |
| Java | 140 | 140 | 100% |
| CSS | 136 | 135 | 99% |
| Go | 125 | 99 | 79% |
| Markdown | 123 | 123 | 100% |
| Lua | 112 | 112 | 100% |
| Scala | 112 | 112 | 100% |
| HTML | 112 | 109 | 97% |
| Svelte | 109 | 109 | 100% |
| SCSS | 104 | 104 | 100% |
| Rust | 89 | 89 | 100% |
| Vue | 72 | 72 | 100% |
| Vim | 66 | 66 | 100% |
| SQL | 66 | 66 | 100% |
| GraphQL | 62 | 62 | 100% |
| Kotlin | 58 | 58 | 100% |
| Make | 51 | 51 | 100% |
| YAML | 45 | 44 | 98% |
| TOML | 44 | 44 | 100% |
| MoonBit | 43 | 43 | 100% |
| Astro | 35 | 35 | 100% |
| Haskell | 35 | 35 | 100% |
| Protobuf | 33 | 33 | 100% |
| XML | 31 | 31 | 100% |
| Elixir | 26 | 26 | 100% |
| Dart | 26 | 26 | 100% |
| C# | 24 | 24 | 100% |
| JSON | 19 | 19 | 100% |
| Docker | 7 | 7 | 100% |
| **Total** | **4003** | **3861** | **96%** |

*Note: PHP/C++/Go have complex patterns using advanced Oniguruma features.*

CI runs every test and checks that the 142 unsupported patterns in the table are the only failures. Run `python3 scripts/check_grammar_tests.py js` locally to verify the same baseline.

## See Also

- [Original oniguruma-to-es](https://github.com/slevithan/oniguruma-to-es)
- [oniguruma-parser](https://github.com/slevithan/oniguruma-parser)
