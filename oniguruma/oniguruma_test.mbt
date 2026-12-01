///|
/// Tests for Oniguruma to ES conversion
test "simple literal pattern" {
  let result = to_pattern("hello")
  debug_inspect(result, content="Ok(\"hello\")")
}

///|
test "character class" {
  let result = to_pattern("[a-z]")
  debug_inspect(result, content="Ok(\"[a-z]\")")
}

///|
test "negated character class" {
  let result = to_pattern("[^0-9]")
  debug_inspect(result, content="Ok(\"[^0-9]\")")
}

///|
test "quantifiers" {
  let result = to_pattern("a+")
  debug_inspect(result, content="Ok(\"a+\")")
}

///|
test "alternation" {
  let result = to_pattern("foo|bar")
  debug_inspect(result, content="Ok(\"foo|bar\")")
}

///|
test "groups" {
  let result = to_pattern("(abc)")
  debug_inspect(result, content="Ok(\"(abc)\")")
}

///|
test "non-capturing group" {
  let result = to_pattern("(?:abc)")
  debug_inspect(result, content="Ok(\"(?:abc)\")")
}

///|
test "named group" {
  let result = to_pattern("(?<name>abc)")
  debug_inspect(result, content="Ok(\"(?<name>abc)\")")
}

///|
test "shorthand classes" {
  let result = to_pattern("\\d+")
  debug_inspect(result, content="Ok(\"\\\\d+\")")
}

///|
test "word boundary" {
  let result = to_pattern("\\bword\\b")
  debug_inspect(result, content="Ok(\"\\\\bword\\\\b\")")
}

///|
test "anchors" {
  let result = to_pattern("^start")
  debug_inspect(result, content="Ok(\"^start\")")
}

///|
test "lookahead" {
  let result = to_pattern("foo(?=bar)")
  debug_inspect(result, content="Ok(\"foo(?=bar)\")")
}

///|
test "negative lookahead" {
  let result = to_pattern("foo(?!bar)")
  debug_inspect(result, content="Ok(\"foo(?!bar)\")")
}

///|
test "lookbehind" {
  let result = to_pattern("(?<=foo)bar")
  debug_inspect(result, content="Ok(\"(?<=foo)bar\")")
}

///|
test "unicode property" {
  let result = to_pattern("\\p{Letter}")
  debug_inspect(result, content="Ok(\"\\\\p{Letter}\")")
}

///|
test "escape sequences" {
  let result = to_pattern("\\n\\r\\t")
  debug_inspect(result, content="Ok(\"\\\\n\\\\r\\\\t\")")
}

///|
test "quantifier with range" {
  let result = to_pattern("a{2,5}")
  debug_inspect(result, content="Ok(\"a{2,5}\")")
}

///|
test "lazy quantifier" {
  let result = to_pattern("a+?")
  debug_inspect(result, content="Ok(\"a+?\")")
}

///|
test "complex pattern" {
  let result = to_pattern("(?:https?://)?(?:www\\.)?([a-z]+)\\.com")
  match result {
    Ok(_) => ()
    Err(e) => println("Error: \{e}")
  }
}
