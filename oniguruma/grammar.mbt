///| TextMate Grammar types for plugin system
/// Allows loading and using TextMate grammar definitions

///|
/// A TextMate grammar rule
pub struct GrammarRule {
  /// Pattern to match (Oniguruma regex)
  pattern : String?
  /// Begin pattern for multi-line matches
  begin : String?
  /// End pattern for multi-line matches
  end : String?
  /// While pattern for multi-line matches
  while_ : String?
  /// Scope name to apply
  name : String?
  /// Content scope name
  content_name : String?
  /// Capture scopes for match/begin/end
  captures : Array[(Int32, String)]
  /// Begin captures
  begin_captures : Array[(Int32, String)]
  /// End captures
  end_captures : Array[(Int32, String)]
  /// Nested patterns
  patterns : Array[GrammarRule]
  /// Include reference (e.g., "#identifier", "$self")
  include_ : String?
}

///|
/// Default empty rule
pub fn GrammarRule::new() -> GrammarRule {
  {
    pattern: None,
    begin: None,
    end: None,
    while_: None,
    name: None,
    content_name: None,
    captures: [],
    begin_captures: [],
    end_captures: [],
    patterns: [],
    include_: None,
  }
}

///|
/// Create a simple match rule
pub fn GrammarRule::simple(pat : String, name? : String) -> GrammarRule {
  { ..GrammarRule::new(), pattern: Some(pat), name, }
}

///|
/// Create a begin/end rule
pub fn GrammarRule::begin_end(
  begin : String,
  end : String,
  name? : String,
  content_name? : String,
  patterns~ : Array[GrammarRule] = [],
) -> GrammarRule {
  {
    ..GrammarRule::new(),
    begin: Some(begin),
    end: Some(end),
    name,
    content_name,
    patterns,
  }
}

///|
/// Create an include rule
pub fn GrammarRule::include_ref(reference : String) -> GrammarRule {
  { ..GrammarRule::new(), include_: Some(reference), }
}

///|
/// A TextMate grammar definition
pub struct Grammar {
  /// Unique scope name (e.g., "source.javascript")
  scope_name : String
  /// Display name
  name : String
  /// File extensions (e.g., [".js", ".mjs"])
  file_types : Array[String]
  /// Top-level patterns
  patterns : Array[GrammarRule]
  /// Named pattern repository
  repository : Map[String, GrammarRule]
}

///|
/// Create a new grammar
pub fn Grammar::new(
  scope_name : String,
  name~ : String = "",
  file_types~ : Array[String] = [],
  patterns~ : Array[GrammarRule] = [],
) -> Grammar {
  { scope_name, name, file_types, patterns, repository: {}, }
}

///|
/// Add a repository entry
pub fn Grammar::with_repository(
  self : Grammar,
  name : String,
  rule : GrammarRule,
) -> Grammar {
  let repo = self.repository
  repo[name] = rule
  { ..self, repository: repo, }
}

///|
/// Compiled grammar with pre-converted patterns
pub struct CompiledGrammar {
  /// Original grammar
  grammar : Grammar
  /// Pre-compiled patterns (pattern index -> JS pattern)
  compiled_patterns : Map[Int32, String]
  /// Errors encountered during compilation
  errors : Array[(Int32, String)]
}

///|
/// Compile a grammar by converting all patterns to JS RegExp
pub fn Grammar::compile(
  self : Grammar,
  target~ : Target = ES2024,
) -> CompiledGrammar {
  let compiled : Map[Int32, String] = {}
  let errors : Array[(Int32, String)] = []
  let mut index = 0

  // Helper to compile a single pattern
  fn compile_pattern(pat : String?) -> Unit {
    match pat {
      Some(p) =>
        match to_pattern(p, target~) {
          Ok(compiled_pattern) => compiled[index] = compiled_pattern
          Err(e) => errors.push((index, e))
        }
      None => ()
    }
    index += 1
  }

  // Compile all patterns in rules recursively
  fn compile_rule(rule : GrammarRule) -> Unit {
    compile_pattern(rule.pattern)
    compile_pattern(rule.begin)
    compile_pattern(rule.end)
    compile_pattern(rule.while_)
    for nested in rule.patterns {
      compile_rule(nested)
    }
  }

  // Compile top-level patterns
  for rule in self.patterns {
    compile_rule(rule)
  }

  // Compile repository patterns
  for entry in self.repository {
    compile_rule(entry.1)
  }
  { grammar: self, compiled_patterns: compiled, errors, }
}

///|
/// Get all patterns from a grammar (for testing)
pub fn Grammar::all_patterns(self : Grammar) -> Array[String] {
  let result : Array[String] = []
  fn collect_from_rule(rule : GrammarRule) -> Unit {
    match rule.pattern {
      Some(p) => result.push(p)
      None => ()
    }
    match rule.begin {
      Some(p) => result.push(p)
      None => ()
    }
    match rule.end {
      Some(p) => result.push(p)
      None => ()
    }
    match rule.while_ {
      Some(p) => result.push(p)
      None => ()
    }
    for nested in rule.patterns {
      collect_from_rule(nested)
    }
  }

  for rule in self.patterns {
    collect_from_rule(rule)
  }
  for entry in self.repository {
    collect_from_rule(entry.1)
  }
  result
}

///|
/// Grammar plugin interface - implement this to create a grammar plugin
pub trait GrammarPlugin {
  /// Get the grammar definition
  fn grammar(Self) -> Grammar

  /// Get the scope name
  fn scope_name(Self) -> String
}
