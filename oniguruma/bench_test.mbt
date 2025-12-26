///| Benchmarks for oniguruma_to_mbt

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
