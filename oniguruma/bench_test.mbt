///| Benchmarks for oniguruma_to_mbt

// ============================================
// Tokenizer v1 (current) vs v2 (pattern matching) Comparison
// ============================================

///|
test "bench: tokenize simple - v1 vs v2" (b : @bench.T) {
  b.bench(name="v1_simple", fn() { b.keep(tokenize("hello").unwrap()) })
  b.bench(name="v2_simple", fn() { b.keep(tokenize_v2("hello").unwrap()) })
}

///|
test "bench: tokenize escapes - v1 vs v2" (b : @bench.T) {
  let pattern = "\\d+\\.\\d+\\s*\\w+"
  b.bench(name="v1_escapes", fn() { b.keep(tokenize(pattern).unwrap()) })
  b.bench(name="v2_escapes", fn() { b.keep(tokenize_v2(pattern).unwrap()) })
}

///|
test "bench: tokenize complex - v1 vs v2" (b : @bench.T) {
  let pattern = "(?<![$_[:alnum:]])(?:(?<=\\.\\.\\.)|(?<!\\.))(abstract|declare)(?![$_[:alnum:]])"
  b.bench(name="v1_complex", fn() { b.keep(tokenize(pattern).unwrap()) })
  b.bench(name="v2_complex", fn() { b.keep(tokenize_v2(pattern).unwrap()) })
}

///|
test "bench: tokenize char class - v1 vs v2" (b : @bench.T) {
  let pattern = "[a-zA-Z0-9_\\-\\.]+"
  b.bench(name="v1_charclass", fn() { b.keep(tokenize(pattern).unwrap()) })
  b.bench(name="v2_charclass", fn() { b.keep(tokenize_v2(pattern).unwrap()) })
}

///|
test "bench: tokenize groups - v1 vs v2" (b : @bench.T) {
  let pattern = "(?:foo|bar)+(?<name>[a-z]+)?"
  b.bench(name="v1_groups", fn() { b.keep(tokenize(pattern).unwrap()) })
  b.bench(name="v2_groups", fn() { b.keep(tokenize_v2(pattern).unwrap()) })
}

// ============================================
// Full Pipeline Benchmarks
// ============================================

///|
test "bench: simple pattern" (b : @bench.T) {
  b.bench(name="simple", fn() { b.keep(to_pattern("hello").unwrap()) })
}

///|
test "bench: character class" (b : @bench.T) {
  b.bench(name="char_class", fn() {
    b.keep(to_pattern("[a-zA-Z0-9_]+").unwrap())
  })
}

///|
test "bench: groups and quantifiers" (b : @bench.T) {
  b.bench(name="groups", fn() {
    b.keep(to_pattern("(?:foo|bar)+(?<name>[a-z]+)?").unwrap())
  })
}

///|
test "bench: lookahead/lookbehind" (b : @bench.T) {
  b.bench(name="lookaround", fn() {
    b.keep(to_pattern("(?<=start).*?(?=end)").unwrap())
  })
}

///|
test "bench: complex JS pattern" (b : @bench.T) {
  let pattern = "(?<![$_[:alnum:]])(?:(?<=\\.\\.\\.)|(?<!\\.))(abstract|declare|override|public|protected|private|readonly|static)(?![$_[:alnum:]])(?:(?=\\.\\.\\.)|(?!\\.))"
  b.bench(name="complex_js", fn() { b.keep(to_pattern(pattern).unwrap()) })
}

///|
test "bench: unicode property" (b : @bench.T) {
  b.bench(name="unicode_prop", fn() {
    b.keep(to_pattern("\\p{Letter}+").unwrap())
  })
}

///|
test "bench: multiple patterns comparison" (b : @bench.T) {
  b.bench(name="simple_literal", fn() { b.keep(to_pattern("hello").unwrap()) })
  b.bench(name="with_escapes", fn() {
    b.keep(to_pattern("\\d+\\.\\d+").unwrap())
  })
  b.bench(name="alternation", fn() {
    b.keep(to_pattern("foo|bar|baz").unwrap())
  })
  b.bench(name="nested_groups", fn() {
    b.keep(to_pattern("((a+)(b+))+").unwrap())
  })
}
