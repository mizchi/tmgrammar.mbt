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

```mbt test
let result = to_pattern("hello")
inspect(result, content="Ok(\"hello\")")
```

## Character Classes

```mbt test
let result = to_pattern("[a-z]+")
inspect(result, content="Ok(\"[a-z]+\")")
```

## Groups and Quantifiers

```mbt test
let result = to_pattern("(?:foo|bar)+")
inspect(result, content="Ok(\"(?:foo|bar)+\")")
```

## Named Groups

```mbt test
let result = to_pattern("(?<word>[a-z]+)")
inspect(result, content="Ok(\"(?<word>[a-z]+)\")")
```

## Lookahead/Lookbehind

```mbt test
let result = to_pattern("foo(?=bar)")
inspect(result, content="Ok(\"foo(?=bar)\")")
```

## Unicode Properties

```mbt test
let result = to_pattern("\\p{Letter}")
inspect(result, content="Ok(\"\\\\p{Letter}\")")
```

## Full API

```moonbit
// Convert pattern with default options (ES2024 target)
let result = to_pattern("pattern")

// Convert with flags
let result = to_pattern("pattern", flags="im")

// Convert with specific target
let result = to_pattern("pattern", target=ES2018)

// Get full details (pattern and flags)
let details = to_regexp_details("pattern", flags="i")
// details.pattern: String
// details.flags: String
```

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

## See Also

- [Original oniguruma-to-es](https://github.com/slevithan/oniguruma-to-es)
- [oniguruma-parser](https://github.com/slevithan/oniguruma-parser)
