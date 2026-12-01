///|
/// Auto-generated tests for Elixir TextMate grammar patterns
test "elixir: pattern_0_comment" {
  let pattern = "#.*$"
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
test "elixir: pattern_1_doc_attribute" {
  let pattern = "@(moduledoc|doc|typedoc|spec|callback|macrocallback|type|typep|opaque)\\b"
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
test "elixir: pattern_2_module_attribute" {
  let pattern = "@[a-z_][a-zA-Z0-9_]*"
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
test "elixir: pattern_3_string_double" {
  let pattern = "\"(?:[^\"\\\\]|\\\\.)*\""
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
test "elixir: pattern_4_interpolation" {
  let pattern = "#\\{[^}]*\\}"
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
test "elixir: pattern_5_atom" {
  let pattern = ":[a-zA-Z_][a-zA-Z0-9_]*[?!]?"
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
test "elixir: pattern_6_definition_keywords" {
  let pattern = "\\b(def|defp|defmacro|defmacrop|defmodule|defprotocol|defimpl|defstruct|defguard|defguardp|defdelegate|defexception|defoverridable)\\b"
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
test "elixir: pattern_7_control_keywords" {
  let pattern = "\\b(do|end|case|cond|if|unless|else|when|quote|unquote|unquote_splicing|try|catch|rescue|after|raise|reraise|throw|receive|for|with|fn|and|or|not|in)\\b"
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
test "elixir: pattern_8_import_keywords" {
  let pattern = "\\b(import|require|use|alias)\\b"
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
test "elixir: pattern_9_boolean_nil" {
  let pattern = "\\b(true|false|nil)\\b"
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
test "elixir: pattern_10_module_name" {
  let pattern = "\\b([A-Z][a-zA-Z0-9_]*)\\b"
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
test "elixir: pattern_11_function_call" {
  let pattern = "\\b([a-z_][a-zA-Z0-9_]*[?!]?)\\s*\\("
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
test "elixir: pattern_12_number_hex" {
  let pattern = "\\b0[xX][0-9a-fA-F]+\\b"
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
test "elixir: pattern_13_number_float" {
  let pattern = "\\b[0-9]+\\.[0-9]+([eE][+-]?[0-9]+)?\\b"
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
test "elixir: pattern_14_number_int" {
  let pattern = "\\b[0-9]+(_[0-9]+)*\\b"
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
test "elixir: pattern_15_special_vars" {
  let pattern = "\\b(__MODULE__|__DIR__|__ENV__|__CALLER__|__STACKTRACE__)\\b"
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
