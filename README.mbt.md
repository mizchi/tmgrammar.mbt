# mizchi/oniguruma_to_mbt

MoonBit implementation of [oniguruma-to-es](https://github.com/slevithan/oniguruma-to-es) - converts Oniguruma regex patterns to JavaScript RegExp compatible patterns.

## Installation

```bash
moon add mizchi/oniguruma_to_mbt
```

Add to your `moon.pkg.json`:

```json
{
  "import": [
    "mizchi/oniguruma_to_mbt"
  ]
}
```

## Basic Usage

```mbt check
///|
test {
  let result = to_pattern("hello")
  inspect(result, content="Ok(\"hello\")")
}
```

## Character Classes

```mbt check
///|
test {
  let result = to_pattern("[a-z]+")
  inspect(result, content="Ok(\"[a-z]+\")")
}
```

## Groups and Quantifiers

```mbt check
///|
test {
  let result = to_pattern("(?:foo|bar)+")
  inspect(result, content="Ok(\"(?:foo|bar)+\")")
}
```

## Named Groups

```mbt check
///|
test {
  let result = to_pattern("(?<word>[a-z]+)")
  inspect(result, content="Ok(\"(?<word>[a-z]+)\")")
}
```

## Lookahead/Lookbehind

```mbt check
///|
test {
  let result = to_pattern("foo(?=bar)")
  inspect(result, content="Ok(\"foo(?=bar)\")")
}
```

## Unicode Properties

```mbt check
///|
test {
  let result = to_pattern("\\p{Letter}")
  inspect(result, content="Ok(\"\\\\p{Letter}\")")
}
```

## Full API

```moonbit
// Convert pattern with default options (ES2024 target)

///|
let result = to_pattern("pattern")

// Convert with flags

///|
let result = to_pattern("pattern", flags="im")

// Convert with specific target

///|
let result = to_pattern("pattern", target=ES2018)

// Get full details (pattern and flags)

///|
let details = to_regexp_details("pattern", flags="i")
// details.pattern: String
// details.flags: String
```

## Grammar Plugin System

Each language grammar is available as a separate module, allowing you to load only the languages you need:

```json
{
  "import": [
    "mizchi/oniguruma_to_mbt",
    { "path": "mizchi/oniguruma_to_mbt/grammars/javascript", "alias": "js_grammar" },
    { "path": "mizchi/oniguruma_to_mbt/grammars/typescript", "alias": "ts_grammar" }
  ]
}
```

```moonbit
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

### Available Grammar Modules

- `grammars/javascript` - JavaScript/JSX
- `grammars/typescript` - TypeScript/TSX
- `grammars/python` - Python
- `grammars/rust` - Rust
- `grammars/go` - Go
- `grammars/c` - C
- `grammars/cpp` - C++
- `grammars/java` - Java
- `grammars/ruby` - Ruby
- `grammars/php` - PHP
- `grammars/swift` - Swift
- `grammars/kotlin` - Kotlin
- `grammars/scala` - Scala
- `grammars/lua` - Lua
- `grammars/sql` - SQL
- `grammars/html` - HTML
- `grammars/css` - CSS
- `grammars/scss` - SCSS
- `grammars/json` - JSON
- `grammars/yaml` - YAML
- `grammars/toml` - TOML
- `grammars/xml` - XML
- `grammars/markdown` - Markdown
- `grammars/bash` - Bash/Shell
- `grammars/docker` - Dockerfile
- `grammars/make` - Makefile
- `grammars/vim` - Vim script
- `grammars/graphql` - GraphQL
- `grammars/vue` - Vue
- `grammars/svelte` - Svelte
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
| XML | 31 | 31 | 100% |
| JSON | 19 | 19 | 100% |
| Docker | 7 | 7 | 100% |
| **Total** | **3907** | **3765** | **96%** |

*Note: PHP/C++/Go have complex patterns using advanced Oniguruma features.*

## See Also

- [Original oniguruma-to-es](https://github.com/slevithan/oniguruma-to-es)
- [oniguruma-parser](https://github.com/slevithan/oniguruma-parser)
