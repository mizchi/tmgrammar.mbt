# Tokenizer Pattern Matching Experiment

## Overview

This document describes an experiment to rewrite the regex tokenizer using MoonBit's string pattern matching feature, with the expectation that it would compile to an efficient state machine.

## Hypothesis

MoonBit's `loop` construct with string pattern matching (e.g., `['.', ..rest]`, `['\\', 'd', ..rest]`) should compile to a DFA (Deterministic Finite Automaton), similar to how lexer generators work. This would potentially be faster than the imperative index-based approach in `tokenizer.mbt`.

## Implementation

The experimental tokenizer is in `oniguruma/experimental_tokenizer_v2.mbt`.

### Key Differences

**v1 (tokenizer.mbt)** - Imperative approach:
```moonbit
fn tokenize(source: String) -> Result[Array[Token], String] {
  let len = source.length()
  let pos = 0
  while pos < len {
    let c = source[pos]
    match c {
      '.' => { tokens.push(...); pos += 1 }
      '\\' => { /* handle escapes */ }
      // ...
    }
  }
}
```

**v2 (experimental_tokenizer_v2.mbt)** - Pattern matching approach:
```moonbit
fn tokenize_v2(source: String) -> Result[Array[Token], String] {
  loop source.view() {
    [] => { break Ok(tokens) }
    ['.', ..rest] => { tokens.push(...); continue rest }
    ['\\', 'd', ..rest] => { tokens.push(...); continue rest }
    // ...
  }
}
```

## Benchmark Results

Tested on: macOS (Darwin 24.5.0)
Date: 2024-12

| Pattern Type | v1 Time | v2 Time | Slowdown |
|--------------|---------|---------|----------|
| simple (`hello`) | 0.04 us | 0.18 us | 4.5x slower |
| escapes (`\d+\.\d+\s*\w+`) | 0.12 us | 0.39 us | 3.2x slower |
| complex (JS keyword pattern) | 0.46 us | 2.21 us | 4.8x slower |
| charclass (`[a-zA-Z0-9_\-\.]+`) | 0.13 us | 0.59 us | 4.5x slower |
| groups (`(?:foo\|bar)+(?<name>[a-z]+)?`) | 0.57 us | 1.31 us | 2.3x slower |

## Analysis

The pattern matching version is consistently **2-5x slower** than the imperative version.

### Possible Causes

1. **StringView Creation Overhead**
   - Each `continue rest` creates a new StringView
   - v1 just increments an integer index

2. **No DFA Optimization**
   - The MoonBit compiler may not be optimizing the pattern matching into a state machine
   - Each pattern match may be evaluated sequentially

3. **Helper Function Calls**
   - v2 requires helper functions for complex parsing (hex digits, identifiers, etc.)
   - These create additional call overhead

4. **StringBuilder Allocations**
   - Collecting string values requires StringBuilder in v2
   - v1 can slice the original string directly

5. **Pattern Ordering**
   - Without DFA optimization, pattern order affects performance
   - Frequently matched patterns should come first

## Recommendations for MoonBit Team

If the MoonBit team is interested in making pattern matching competitive for lexer implementation:

1. **Compile string patterns to a state machine**
   - Analyze all patterns at compile time
   - Generate a DFA that dispatches to the appropriate branch

2. **Optimize StringView slicing**
   - Make `..rest` patterns zero-copy
   - Avoid creating new StringView objects

3. **Support `@longest` or `@first` attributes**
   - `@longest`: Match the longest pattern (like `flex`)
   - `@first`: Match the first applicable pattern (current behavior)

4. **Provide a `@inline` hint for helper functions**
   - Allow inlining of helper functions in the state machine

## Conclusion

For now, the imperative tokenizer (v1) remains the production implementation. The pattern matching approach, while more elegant and readable, does not currently provide the expected performance benefits.

The experimental implementation is preserved in `experimental_tokenizer_v2.mbt` for:
- Reference implementation
- Future re-evaluation if MoonBit adds DFA optimization
- Demonstration of the pattern matching API usage

## Files

- Production: `oniguruma/tokenizer.mbt`
- Experimental: `oniguruma/experimental_tokenizer_v2.mbt`
- Benchmarks: `oniguruma/bench_test.mbt`

## Running Benchmarks

```bash
moon bench --target native oniguruma
```
