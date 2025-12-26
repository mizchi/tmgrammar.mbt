///|
/// Auto-generated tests for docker TextMate grammar patterns
///  Generated from docker.tmLanguage.json
test "docker: pattern_0___s__b__i__FROM___b____b__i__A" {
  let pattern = "^\\s*\\b(?i:(FROM))\\b.*?\\b(?i:(AS))\\b"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "docker: pattern_1___s___i__ONBUILD__s_____i__ADD" {
  let pattern = "^\\s*(?i:(ONBUILD)\\s+)?(?i:(ADD|ARG|CMD|COPY|ENTRYPOINT|ENV|EXPOSE|FROM|HEALTHCHECK|LABEL|MAINTAINER|RUN|SHELL|STOPSIGNAL|USER|VOLUME|WORKDIR))\\s"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "docker: pattern_2___s___i__ONBUILD__s_____i__CMD" {
  let pattern = "^\\s*(?i:(ONBUILD)\\s+)?(?i:(CMD|ENTRYPOINT))\\s"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "docker: pattern_3__" {
  let pattern = "\""
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "docker: pattern_4__" {
  let pattern = "'"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "docker: pattern_5____s__________n__" {
  let pattern = "^(\\s*)((#).*$\\n?)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "docker: pattern_6____" {
  let pattern = "\\\\."
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}
