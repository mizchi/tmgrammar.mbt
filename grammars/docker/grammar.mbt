///| Auto-generated grammar module for docker
///  Generated from docker.tmLanguage.json

///|
/// Get the docker grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.dockerfile",
    name="docker",
    file_types=[],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("^\\s*\\b(?i:(FROM))\\b.*?\\b(?i:(AS))\\b"),
    @lib.GrammarRule::simple(
      "^\\s*(?i:(ONBUILD)\\s+)?(?i:(ADD|ARG|CMD|COPY|ENTRYPOINT|ENV|EXPOSE|FROM|HEALTHCHECK|LABEL|MAINTAINER|RUN|SHELL|STOPSIGNAL|USER|VOLUME|WORKDIR))\\s",
    ),
    @lib.GrammarRule::simple("^\\s*(?i:(ONBUILD)\\s+)?(?i:(CMD|ENTRYPOINT))\\s"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple("^(\\s*)((#).*$\\n?)"),
    @lib.GrammarRule::simple("\\\\."),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "^\\s*\\b(?i:(FROM))\\b.*?\\b(?i:(AS))\\b", "^\\s*(?i:(ONBUILD)\\s+)?(?i:(ADD|ARG|CMD|COPY|ENTRYPOINT|ENV|EXPOSE|FROM|HEALTHCHECK|LABEL|MAINTAINER|RUN|SHELL|STOPSIGNAL|USER|VOLUME|WORKDIR))\\s",
    "^\\s*(?i:(ONBUILD)\\s+)?(?i:(CMD|ENTRYPOINT))\\s", "\"", "'", "^(\\s*)((#).*$\\n?)",
    "\\\\.",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  7
}
