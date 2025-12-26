///|
/// Auto-generated tests for php TextMate grammar patterns
///  Generated from php.tmLanguage.json
test "php: pattern_0___i_____________php___s__names" {
  let pattern = "(?i)(?:^|(?<=<\\?php))\\s*(namespace)\\s+([0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)(?=\\s*;)"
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
test "php: pattern_1___" {
  let pattern = "\\\\"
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
test "php: pattern_2___i_____________php___s__names" {
  let pattern = "(?i)(?:^|(?<=<\\?php))\\s*(namespace)\\s+"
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
test "php: pattern_3_______________" {
  let pattern = "(?<=})|(?=\\?>)"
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
test "php: pattern_4___i__0_9___a_z_x7F__x_10FFFF__" {
  let pattern = "(?i)[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+"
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
test "php: pattern_5___" {
  let pattern = "\\{"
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
test "php: pattern_6__________" {
  let pattern = "}|(?=\\?>)"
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
test "php: pattern_7__S_" {
  let pattern = "\\S+"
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
test "php: pattern_8__s____use_b_" {
  let pattern = "\\s+(?=use\\b)"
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
test "php: pattern_9___i__buse_b" {
  let pattern = "(?i)\\buse\\b"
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
test "php: pattern_10_____________________" {
  let pattern = "(?<=})|(?=;)|(?=\\?>)"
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
test "php: pattern_11__b_const_function__b" {
  let pattern = "\\b(const|function)\\b"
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
test "php: pattern_12__" {
  let pattern = "}"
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
test "php: pattern_13___i__b_as__s__final_abstract_p" {
  let pattern = "(?i)\\b(as)\\s+(final|abstract|public|private|protected|static)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)"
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
test "php: pattern_14___i__b_as__s____a_z_x7F__x_10F" {
  let pattern = "(?i)\\b(as)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)"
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
test "php: pattern_15_____final_abstract_public_priv" {
  let pattern = "^(?:final|abstract|public|private|protected|static)$"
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
test "php: pattern_16___" {
  let pattern = ".+"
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
test "php: pattern_17___i__b_insteadof__s____a_z_x7F" {
  let pattern = "(?i)\\b(insteadof)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)"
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
test "php: pattern_18__" {
  let pattern = ";"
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
test "php: pattern_19___i__b_trait__s____a_z_x7F__x_" {
  let pattern = "(?i)\\b(trait)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)"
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
test "php: pattern_20__________" {
  let pattern = "(?=}|\\?>)"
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
test "php: pattern_21___i__b_interface__s____a_z_x7F" {
  let pattern = "(?i)\\b(interface)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)"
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
test "php: pattern_22___i__b_enum__s____a_z_x7F__x_1" {
  let pattern = "(?i)\\b(enum)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?:\\s*(:)\\s*(int|string)\\b)?"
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
test "php: pattern_23___i__b_case__s____a_z_x7F__x_1" {
  let pattern = "(?i)\\b(case)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)"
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
test "php: pattern_24___i__b__________final_abstract" {
  let pattern = "(?i)\\b(?:((?:(?:final|abstract|readonly)\\s+)*)(class)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)|(new)\\b\\s*(#\\[.*])?\\s*(?:(readonly)\\s+)?\\b(class)\\b)"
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
test "php: pattern_25_final_abstract" {
  let pattern = "final|abstract"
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
test "php: pattern_26_readonly" {
  let pattern = "readonly"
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
test "php: pattern_27_____class__s_____" {
  let pattern = "(?<=class)\\s*(\\()"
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
test "php: pattern_28___________" {
  let pattern = "\\)|(?=\\?>)"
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
test "php: pattern_29__s__b_yield_s_from__b" {
  let pattern = "\\s*\\b(yield\\s+from)\\b"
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
test "php: pattern_30__b_break_case_continue_declare" {
  let pattern = "\\b(break|case|continue|declare|default|die|do|else(if)?|end(declare|for(each)?|if|switch|while)|exit|for(each)?|if|return|switch|use|while|yield)\\b"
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
test "php: pattern_31___i__b____require_include_____" {
  let pattern = "(?i)\\b((?:require|include)(?:_once)?)(\\s+|(?=\\())"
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
test "php: pattern_32_______s________" {
  let pattern = "(?=[;\\s]|$|\\?>)"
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
test "php: pattern_33__b_catch__s_____" {
  let pattern = "\\b(catch)\\s*(\\()"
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
test "php: pattern_34___" {
  let pattern = "\\)"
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
test "php: pattern_35___i___0_9___a_z_x7F__x_10FFFF_" {
  let pattern = "(?i)([0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*\\|\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)*)\\s*((\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?"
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
test "php: pattern_36___" {
  let pattern = "\\|"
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
test "php: pattern_37___i________a_z_x7F__x_10FFFF__" {
  let pattern = "(?i)(?=[\\\\_a-z\\x7F-\\x{10FFFF}])"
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
test "php: pattern_38___i____a_z_x7F__x_10FFFF___0_9" {
  let pattern = "(?i)([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?![0-9\\\\_a-z\\x7F-\\x{10FFFF}])"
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
test "php: pattern_39__b_catch_try_throw_exception_f" {
  let pattern = "\\b(catch|try|throw|exception|finally)\\b"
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
test "php: pattern_40___i__b_function__s_______s____" {
  let pattern = "(?i)\\b(function)\\s*(?=&?\\s*\\()"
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
test "php: pattern_41_____s____" {
  let pattern = "(?=\\s*\\{)"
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
test "php: pattern_42______s_____" {
  let pattern = "(&)?\\s*(\\()"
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
test "php: pattern_43___i__use__s_____" {
  let pattern = "(?i)(use)\\s*(\\()"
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
test "php: pattern_44__" {
  let pattern = ","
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
test "php: pattern_45___i_________s__________a_z_x7F" {
  let pattern = "(?i)((?:(&)\\s*)?(\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(?=[),])"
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
test "php: pattern_46___i_____s________s____0_9___a_" {
  let pattern = "(?i)(:)\\s*((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)(?=\\s*(?:\\{|/[*/]|#|$))"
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
test "php: pattern_47___i__b_fn__s_______s____" {
  let pattern = "(?i)\\b(fn)\\s*(?=&?\\s*\\()"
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
test "php: pattern_48___" {
  let pattern = "=>"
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
test "php: pattern_49________s_______" {
  let pattern = "(?:(&)\\s*)?(\\()"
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
test "php: pattern_50___i_____s________s____0_9___a_" {
  let pattern = "(?i)(:)\\s*((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)(?=\\s*(?:=>|/[*/]|#|$))"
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
test "php: pattern_51________final_abstract_public_p" {
  let pattern = "((?:(?:final|abstract|public|private|protected)\\s+)*)(function)\\s+(__construct)\\s*(\\()"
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
test "php: pattern_52___i______s____s_______s_______" {
  let pattern = "(?i)(\\))\\s*(:\\s*(?:\\?\\s*)?(?!\\s)[\\&()0-9\\\\_a-z|\\x7F-\\x{10FFFF}\\s]+(?<!\\s))?(?=\\s*(?:\\{|/[*/]|#|$|;))"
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
test "php: pattern_53_final_abstract_public_private_" {
  let pattern = "final|abstract|public|private|protected"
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
test "php: pattern_54___i________p___ublic_rivate_ro" {
  let pattern = "(?i)((?:(?:p(?:ublic|rivate|rotected)(?:\\(set\\))?|readonly)(?:\\s+|(?=\\?)))++)(?:((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)\\s+)?((?:(&)\\s*)?(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)"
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
test "php: pattern_55_____s__________________" {
  let pattern = "(?=\\s*(?:[),]|/[*/]|#))"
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
test "php: pattern_56_p___ublic_rivate_rotected_____" {
  let pattern = "p(?:ublic|rivate|rotected)(?:\\(set\\))?|readonly"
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
test "php: pattern_57__" {
  let pattern = "="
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
test "php: pattern_58________final_abstract_public_p" {
  let pattern = "((?:(?:final|abstract|public|private|protected|static)\\s+)*)(function)\\s+(?i:(__(?:call|construct|debugInfo|destruct|get|set|isset|unset|toString|clone|set_state|sleep|wakeup|autoload|invoke|callStatic|serialize|unserialize))|(&)?\\s*([A-Z_a-z\\x7F-\\x{10FFFF}][0-9A-Z_a-z\\x7F-\\x{10FFFF}]*))\\s*(\\()"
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
test "php: pattern_59___i_________s_____s________s__" {
  let pattern = "(?i)(\\))(?:\\s*(:)\\s*((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+))?(?=\\s*(?:\\{|/[*/]|#|$|;))"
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
test "php: pattern_60_final_abstract_public_private_" {
  let pattern = "final|abstract|public|private|protected|static"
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
test "php: pattern_61__b_static__b" {
  let pattern = "\\b(static)\\b"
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
test "php: pattern_62__b_never__b" {
  let pattern = "\\b(never)\\b"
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
test "php: pattern_63___i________p___ublic_rivate_ro" {
  let pattern = "(?i)((?:(?:p(?:ublic|rivate|rotected)(?:\\(set\\))?|static|readonly)(?:\\s+|(?=\\?)))++)((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)?\\s+((\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)"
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
test "php: pattern_64_p___ublic_rivate_rotected_____" {
  let pattern = "p(?:ublic|rivate|rotected)(?:\\(set\\))?|static|readonly"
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
test "php: pattern_65__array_________" {
  let pattern = "(array)(\\()(\\))"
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
test "php: pattern_66__array__s_____" {
  let pattern = "(array)\\s*(\\()"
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
test "php: pattern_67___i______s__array_real_double_" {
  let pattern = "(?i)(\\()\\s*(array|real|double|float|int(?:eger)?|bool(?:ean)?|string|object|binary|unset)\\s*(\\))"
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
test "php: pattern_68___i__b_array_real_double_float" {
  let pattern = "(?i)\\b(array|real|double|float|int(eger)?|bool(ean)?|string|class|var|function|interface|trait|parent|self|object|mixed)\\b"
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
test "php: pattern_69___i__bconst_b" {
  let pattern = "(?i)\\bconst\\b"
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
test "php: pattern_70___i__b_global_abstract_final_p" {
  let pattern = "(?i)\\b(global|abstract|final|private|protected|public|static)\\b"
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
test "php: pattern_71__" {
  let pattern = ":"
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
test "php: pattern_72___i__bclone_b" {
  let pattern = "(?i)\\bclone\\b"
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
test "php: pattern_73_______" {
  let pattern = "\\.\\.\\."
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
test "php: pattern_74_____" {
  let pattern = "\\.=?"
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
test "php: pattern_75___i_________________a_z__" {
  let pattern = "(?i)(=)(&)|(&)(?=[$_a-z])"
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
test "php: pattern_76__" {
  let pattern = "@"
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
test "php: pattern_77_____________" {
  let pattern = "===?|!==?|<>"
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
test "php: pattern_78_______________________________" {
  let pattern = "(?:|[-+]|\\*\\*?|[%\\&/^|]|<<|>>|\\?\\?)="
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
test "php: pattern_79_____________" {
  let pattern = "<=>?|>=|[<>]"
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
test "php: pattern_80________" {
  let pattern = "--|\\+\\+"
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
test "php: pattern_81________________" {
  let pattern = "[-+]|\\*\\*?|[%/]"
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
test "php: pattern_82___i______________b_and_or_xor_" {
  let pattern = "(?i)(!|&&|\\|\\|)|\\b(and|or|xor|as)\\b"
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
test "php: pattern_83______________" {
  let pattern = "<<|>>|[\\&^|~]"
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
test "php: pattern_84___i__b_instanceof__s_________a" {
  let pattern = "(?i)\\b(instanceof)\\s+(?=[$\\\\_a-z])"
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
test "php: pattern_85___i_______0_9___a_z_x7F__x_10F" {
  let pattern = "(?i)(?=[^$0-9\\\\_a-z\\x7F-\\x{10FFFF}])"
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
test "php: pattern_86___i__goto__s____a_z_x7F__x_10F" {
  let pattern = "(?i)(goto)\\s+([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)"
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
test "php: pattern_87___i___s____a_z_x7F__x_10FFFF__" {
  let pattern = "(?i)^\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*(?<!default|else))\\s*:(?!:)"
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
test "php: pattern_88___" {
  let pattern = "\\["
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
test "php: pattern_89__________" {
  let pattern = "]|(?=\\?>)"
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
test "php: pattern_90___" {
  let pattern = "\\("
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
test "php: pattern_91____" {
  let pattern = "#\\["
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
test "php: pattern_92__" {
  let pattern = "]"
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
test "php: pattern_93___0_9A_Z___a_z_x7F__x_10FFFF__" {
  let pattern = "([0-9A-Z\\\\_a-z\\x7F-\\x{10FFFF}]+)\\s*(\\()"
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
test "php: pattern_94___i_________a_z_x7F__x_10FFFF_" {
  let pattern = "(?i)(?=\\\\?[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*\\\\)"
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
test "php: pattern_95___i____a_z_x7F__x_10FFFF___0_9" {
  let pattern = "(?i)([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?(?![0-9\\\\_a-z\\x7F-\\x{10FFFF}])"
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
test "php: pattern_96___i_______b_Attribute_Sensitiv" {
  let pattern = "(?i)(\\\\)?\\b(Attribute|SensitiveParameter|AllowDynamicProperties|ReturnTypeWillChange|Override|Deprecated)\\b"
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
test "php: pattern_97___i__b_const__s___________s___" {
  let pattern = "(?i)\\b(const)\\s+(?:((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)\\s+)?([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)"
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
test "php: pattern_98___i__extends__s_" {
  let pattern = "(?i)(extends)\\s+"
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
test "php: pattern_99___i______0_9A_Z___a_z_x7F__x_1" {
  let pattern = "(?i)(?=[^0-9A-Z\\\\_a-z\\x7F-\\x{10FFFF}])"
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
test "php: pattern_100___i__implements__s_" {
  let pattern = "(?i)(implements)\\s+"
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
test "php: pattern_101___i_______" {
  let pattern = "(?i)(?=\\{)"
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
test "php: pattern_102__________s_" {
  let pattern = "/\\*\\*(?=\\s)"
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
test "php: pattern_103____" {
  let pattern = "\\*/"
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
test "php: pattern_104____" {
  let pattern = "/\\*"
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
test "php: pattern_105____s_________" {
  let pattern = "(^\\s+)?(?=//)"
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
test "php: pattern_106_____G_" {
  let pattern = "(?!\\G)"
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
test "php: pattern_107___" {
  let pattern = "//"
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
test "php: pattern_108__n________" {
  let pattern = "\\n|(?=\\?>)"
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
test "php: pattern_109____s_______________" {
  let pattern = "(^\\s+)?(?=#)(?!#\\[)"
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
test "php: pattern_110__" {
  let pattern = "#"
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
test "php: pattern_111___i__b_TRUE_FALSE_NULL____FILE" {
  let pattern = "(?i)\\b(TRUE|FALSE|NULL|__(FILE|DIR|FUNCTION|CLASS|METHOD|LINE|NAMESPACE)__|ON|OFF|YES|NO|NL|BR|TAB)\\b"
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
test "php: pattern_112___i___a_z_x7F__x_10FFFF___0_9_" {
  let pattern = "(?i)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*"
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
test "php: pattern_113__________0_9A_Z_a_z_x7F__x_10F" {
  let pattern = "(\\\\?(?<![0-9A-Z_a-z\\x7F-\\x{10FFFF}])[A-Z_a-z\\x7F-\\x{10FFFF}][0-9A-Z_a-z\\x7F-\\x{10FFFF}]*(?:\\\\[A-Z_a-z\\x7F-\\x{10FFFF}][0-9A-Z_a-z\\x7F-\\x{10FFFF}]*)+)\\s*(\\()"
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
test "php: pattern_114___________0_9A_Z_a_z_x7F__x_10" {
  let pattern = "(\\\\)?(?<![0-9A-Z_a-z\\x7F-\\x{10FFFF}])([A-Z_a-z\\x7F-\\x{10FFFF}][0-9A-Z_a-z\\x7F-\\x{10FFFF}]*)\\s*(\\()"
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
test "php: pattern_115___i__b_print_echo__b" {
  let pattern = "(?i)\\b(print|echo)\\b"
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
test "php: pattern_116___i___________s____0_9___a_z_x" {
  let pattern = "(?i)(?:((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)\\s+)?((?:(&)\\s*)?(\\.\\.\\.)(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?=\\s*(?:[),]|/[*/]|#|$))"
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
test "php: pattern_117___i________s____0_9___a_z_x7F_" {
  let pattern = "(?i)((?:\\?\\s*)?[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\))(?:\\s*[\\&|]\\s*(?:[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+|\\(\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(?:\\s*&\\s*[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)+\\s*\\)))+)\\s+((?:(&)\\s*)?(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)"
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
test "php: pattern_118___i_________s_________a_z_x7F_" {
  let pattern = "(?i)((?:(&)\\s*)?(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?=\\s*(?:[),]|/[*/]|#|$))"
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
test "php: pattern_119___i_________s_________a_z_x7F_" {
  let pattern = "(?i)((?:(&)\\s*)?(\\$)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(=)\\s*"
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
test "php: pattern_120___i________s________a_z_x7F__x" {
  let pattern = "(?i)(?=<<<\\s*(\"?)([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(\\1)\\s*$)"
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
test "php: pattern_121________s____A_Z_a_z___0_9A_Z_a" {
  let pattern = "(?=<<<\\s*'([A-Z_a-z]+[0-9A-Z_a-z]*)'\\s*$)"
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
test "php: pattern_122_______s______HTML___2___s___" {
  let pattern = "(<<<)\\s*(\"?)(HTML)(\\2)(\\s*)$"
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
test "php: pattern_123___s___3_____0_9A_Z_a_z_x7F__x_" {
  let pattern = "^\\s*(\\3)(?![0-9A-Z_a-z\\x7F-\\x{10FFFF}])"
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
test "php: pattern_124_______s______XML___2___s___" {
  let pattern = "(<<<)\\s*(\"?)(XML)(\\2)(\\s*)$"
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
test "php: pattern_125_______s_______DS_QL___2___s___" {
  let pattern = "(<<<)\\s*(\"?)([DS]QL)(\\2)(\\s*)$"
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
test "php: pattern_126_______s______J___AVASCRIPT_S__" {
  let pattern = "(<<<)\\s*(\"?)(J(?:AVASCRIPT|S))(\\2)(\\s*)$"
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
test "php: pattern_127_______s______JSON___2___s___" {
  let pattern = "(<<<)\\s*(\"?)(JSON)(\\2)(\\s*)$"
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
test "php: pattern_128_______s______CSS___2___s___" {
  let pattern = "(<<<)\\s*(\"?)(CSS)(\\2)(\\s*)$"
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
test "php: pattern_129_______s______REGEXP____2___s__" {
  let pattern = "(<<<)\\s*(\"?)(REGEXP?)(\\2)(\\s*)$"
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
test "php: pattern_130______1_2___________" {
  let pattern = "(\\\\){1,2}[]$.\\[^{}]"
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
test "php: pattern_131______d____d______" {
  let pattern = "(\\{)\\d+(,\\d+)?(})"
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
test "php: pattern_132____________" {
  let pattern = "\\[(?:\\^?])?"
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
test "php: pattern_133___________" {
  let pattern = "\\\\[]'\\[\\\\]"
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
test "php: pattern_134_______" {
  let pattern = "[$*+^]"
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
test "php: pattern_135___i________s_____s______t____0" {
  let pattern = "(?i)(?<=^|\\s)(#)\\s(?=[-\\t !,.0-9?_a-z\\x7F-\\x{10FFFF}[^\\x00-\\x7F]]*$)"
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
test "php: pattern_136__" {
  let pattern = "$"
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
test "php: pattern_137_______s______BLADE___2___s___" {
  let pattern = "(<<<)\\s*(\"?)(BLADE)(\\2)(\\s*)$"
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
test "php: pattern_138___i_______s________a_z_x7F__x_" {
  let pattern = "(?i)(<<<)\\s*(\"?)([_a-z\\x7F-\\x{10FFFF}]+[0-9_a-z\\x7F-\\x{10FFFF}]*)(\\2)(\\s*)"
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
test "php: pattern_139___i____a_z_x7F__x_10FFFF___0_9" {
  let pattern = "(?i)([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?(?=[^0-9\\\\_a-z\\x7F-\\x{10FFFF}])"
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
test "php: pattern_140___i__new__s____class_b____0_9_" {
  let pattern = "(?i)(new)\\s+(?!class\\b)([$0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)(?![(0-9\\\\_a-z\\x7F-\\x{10FFFF}])"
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
test "php: pattern_141___i__parent_static_self_____0_" {
  let pattern = "(?i)(parent|static|self)(?![0-9_a-z\\x7F-\\x{10FFFF}])"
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
test "php: pattern_142___i__new__s____class_b____0_9_" {
  let pattern = "(?i)(new)\\s+(?!class\\b)([$0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)\\s*(\\()"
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
test "php: pattern_143____0_7__1_3_" {
  let pattern = "\\\\[0-7]{1,3}"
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
test "php: pattern_144___x_h_1_2_" {
  let pattern = "\\\\x\\h{1,2}"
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
test "php: pattern_145___u___h__" {
  let pattern = "\\\\u\\{\\h+}"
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
test "php: pattern_146_______efnrtv_" {
  let pattern = "\\\\[$\\\\efnrtv]"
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
test "php: pattern_147_____________" {
  let pattern = "\\{(?=\\$.*?})"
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
test "php: pattern_148____" {
  let pattern = "\\\\\""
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
test "php: pattern_149___i_________a_z_x7F__x_10FFFF_" {
  let pattern = "(?i)((\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(?=\\s*\\()"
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
test "php: pattern_150__s____match_b_" {
  let pattern = "\\s+(?=match\\b)"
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
test "php: pattern_151__bmatch_b" {
  let pattern = "\\bmatch\\b"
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
test "php: pattern_152___i_____________s____a_z_x7F__" {
  let pattern = "(?i)(?<=^|[(,])\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(:)(?!:)"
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
test "php: pattern_153___i_____namespace____a_z_x7F__" {
  let pattern = "(?i)(?:(namespace)|[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?(\\\\)"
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
test "php: pattern_154___i_____0_9_a_z_x7F__x_10FFFF_" {
  let pattern = "(?i)(?![0-9_a-z\\x7F-\\x{10FFFF}]*\\\\)"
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
test "php: pattern_155_______s___HTML____s___" {
  let pattern = "(<<<)\\s*'(HTML)'(\\s*)$"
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
test "php: pattern_156___s___2_____0_9A_Z_a_z_x7F__x_" {
  let pattern = "^\\s*(\\2)(?![0-9A-Z_a-z\\x7F-\\x{10FFFF}])"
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
test "php: pattern_157_______s___XML____s___" {
  let pattern = "(<<<)\\s*'(XML)'(\\s*)$"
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
test "php: pattern_158_______s____DS_QL____s___" {
  let pattern = "(<<<)\\s*'([DS]QL)'(\\s*)$"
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
test "php: pattern_159_______s___J___AVASCRIPT_S_____" {
  let pattern = "(<<<)\\s*'(J(?:AVASCRIPT|S))'(\\s*)$"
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
test "php: pattern_160_______s___JSON____s___" {
  let pattern = "(<<<)\\s*'(JSON)'(\\s*)$"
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
test "php: pattern_161_______s___CSS____s___" {
  let pattern = "(<<<)\\s*'(CSS)'(\\s*)$"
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
test "php: pattern_162_______s___REGEXP_____s___" {
  let pattern = "(<<<)\\s*'(REGEXP?)'(\\s*)$"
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
test "php: pattern_163_______s___BLADE____s___" {
  let pattern = "(<<<)\\s*'(BLADE)'(\\s*)$"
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
test "php: pattern_164___i_______s_____a_z_x7F__x_10F" {
  let pattern = "(?i)(<<<)\\s*'([_a-z\\x7F-\\x{10FFFF}]+[0-9_a-z\\x7F-\\x{10FFFF}]*)'(\\s*)"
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
test "php: pattern_165_____" {
  let pattern = "\\?\\?"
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
test "php: pattern_166_0_Xx__h______h___" {
  let pattern = "0[Xx]\\h+(?:_\\h+)*"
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
test "php: pattern_167_0_Bb__01_______01____" {
  let pattern = "0[Bb][01]+(?:_[01]+)*"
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
test "php: pattern_168_0_Oo__0_7_______0_7____" {
  let pattern = "0[Oo][0-7]+(?:_[0-7]+)*"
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
test "php: pattern_169_0______0_7____" {
  let pattern = "0(?:_?[0-7]+)+"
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
test "php: pattern_170_____0_9_______0_9___________0_" {
  let pattern = "(?:[0-9]+(?:_[0-9]+)*)?(\\.)[0-9]+(?:_[0-9]+)*(?:[Ee][-+]?[0-9]+(?:_[0-9]+)*)?|[0-9]+(?:_[0-9]+)*(\\.)(?:[0-9]+(?:_[0-9]+)*)?(?:[Ee][-+]?[0-9]+(?:_[0-9]+)*)?|[0-9]+(?:_[0-9]+)*[Ee][-+]?[0-9]+(?:_[0-9]+)*"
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
test "php: pattern_171_0__1_9_______0_9____" {
  let pattern = "0|[1-9](?:_?[0-9]+)*"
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
test "php: pattern_172_________s________" {
  let pattern = "(\\??->)\\s*(\\$?\\{)"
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
test "php: pattern_173___i_________s____a_z_x7F__x_10" {
  let pattern = "(?i)(\\??->)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(\\()"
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
test "php: pattern_174___i_________s__________a_z_x7F" {
  let pattern = "(?i)(\\??->)\\s*((\\$+)?[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?"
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
test "php: pattern_175______s____" {
  let pattern = "&(?=\\s*\\$)"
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
test "php: pattern_176___i_____0_9___a_z_x7F__x_10FFF" {
  let pattern = "(?i)(?=[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+(::)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?)"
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
test "php: pattern_177___i______s____a_z_x7F__x_10FFF" {
  let pattern = "(?i)(::)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)?"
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
test "php: pattern_178___" {
  let pattern = "\\?"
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
test "php: pattern_179______" {
  let pattern = "[\\&|]"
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
test "php: pattern_180___i__b_null_int_float_bool_str" {
  let pattern = "(?i)\\b(null|int|float|bool|string|array|object|callable|iterable|true|false|mixed|void)\\b"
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
test "php: pattern_181___i__b_parent_self__b" {
  let pattern = "(?i)\\b(parent|self)\\b"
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
test "php: pattern_182______s____________________n__" {
  let pattern = "^(?!\\s*\\*).*?(?:(?=\\*/)|$\\n?)"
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
test "php: pattern_183___s____s___access__s___p___ubl" {
  let pattern = "^\\s*\\*\\s*(@access)\\s+((p(?:ublic|rivate|rotected))|(.+))\\s*$"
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
test "php: pattern_184___xlink__s______s__" {
  let pattern = "(@xlink)\\s+(.+)\\s*$"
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
test "php: pattern_185______global_param_property___r" {
  let pattern = "(@(?:global|param|property(-(read|write))?|return|throws|var))\\s+(?=[(?A-Z\\\\_a-z\\x7F-\\x{10FFFF}])"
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
test "php: pattern_186_____s_____" {
  let pattern = "(?=\\s|\\*/)"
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
test "php: pattern_187___api_abstract_author_category" {
  let pattern = "@(api|abstract|author|category|copyright|example|global|inherit[Dd]oc|internal|license|link|method|property(-(read|write))?|package|param|return|see|since|source|static|subpackage|throws|todo|var|version|uses|deprecated|final|ignore)\\b"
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
test "php: pattern_188______link_inherit_Dd_oc______" {
  let pattern = "\\{(@(link|inherit[Dd]oc)).+?}"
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
test "php: pattern_189___i_____0_9___a_z_x7F__x_10FFF" {
  let pattern = "(?i)\\??[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+([\\&|]\\??[0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)*"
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
test "php: pattern_190__b_string_integer_int_boolean_" {
  let pattern = "\\b(string|integer|int|boolean|bool|float|double|object|mixed|array|resource|void|null|callback|false|true|self|static)\\b"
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
test "php: pattern_191___________________" {
  let pattern = "(\\))(\\[])?|(?=\\*/)"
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
test "php: pattern_192___i___0_9___a_z_x7F__x_10FFFF_" {
  let pattern = "(?i)([0-9\\\\_a-z\\x7F-\\x{10FFFF}]+)(\\[])"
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
test "php: pattern_193_____________________ADSUXeimsu" {
  let pattern = "\"/(?=(\\\\.|[^\"/])++/[ADSUXeimsux]*\")"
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
test "php: pattern_194______ADSUXeimsux______" {
  let pattern = "(/)([ADSUXeimsux]*)(\")"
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
test "php: pattern_195_______________________________" {
  let pattern = "'/(?=(\\\\(?:\\\\(?:\\\\['\\\\]?|[^'])|.)|[^'/])++/[ADSUXeimsux]*')"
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
test "php: pattern_196______ADSUXeimsux______" {
  let pattern = "(/)([ADSUXeimsux]*)(')"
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
test "php: pattern_197___A_Z___a_z_x7F__x_10FFFF___0_" {
  let pattern = "([A-Z\\\\_a-z\\x7F-\\x{10FFFF}][0-9A-Z\\\\_a-z\\x7F-\\x{10FFFF}]*)(?=\\s*::)"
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
test "php: pattern_198__b_self_static_parent__b" {
  let pattern = "\\b(self|static|parent)\\b"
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
test "php: pattern_199___i______s____a_z_x7F__x_10FFF" {
  let pattern = "(?i)(::)\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(\\()"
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
test "php: pattern_200___i______s__class__b" {
  let pattern = "(?i)(::)\\s*(class)\\b"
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
test "php: pattern_201___i______s____________a_z_x7F_" {
  let pattern = "(?i)(::)\\s*(?:((\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)|([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*))?"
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
test "php: pattern_202____________________________" {
  let pattern = "\\\\(?:\\\\(?:\\\\['\\\\]?|[^'])|.)"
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
test "php: pattern_203___s_____SELECT_INSERT_UPDATE_D" {
  let pattern = "\"\\s*(?=(SELECT|INSERT|UPDATE|DELETE|CREATE|REPLACE|ALTER|AND|WITH)\\b)"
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
test "php: pattern_204__" {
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
test "php: pattern_205______________________" {
  let pattern = "(#)(\\\\\"|[^\"])*(?=\"|$)"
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
test "php: pattern_206_______________________" {
  let pattern = "(--)(\\\\\"|[^\"])*(?=\"|$)"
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
test "php: pattern_207__________" {
  let pattern = "\\\\[\"'\\\\`]"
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
test "php: pattern_208_________________________" {
  let pattern = "'(?=((\\\\')|[^\"'])*(\"|$))"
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
test "php: pattern_209_________________________" {
  let pattern = "`(?=((\\\\`)|[^\"`])*(\"|$))"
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
test "php: pattern_210__" {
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
test "php: pattern_211__" {
  let pattern = "`"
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
test "php: pattern_212___s_____SELECT_INSERT_UPDATE_D" {
  let pattern = "'\\s*(?=(SELECT|INSERT|UPDATE|DELETE|CREATE|REPLACE|ALTER|AND|WITH)\\b)"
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
test "php: pattern_213______________________" {
  let pattern = "(#)(\\\\'|[^'])*(?='|$)"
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
test "php: pattern_214_______________________" {
  let pattern = "(--)(\\\\'|[^'])*(?='|$)"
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
test "php: pattern_215_________________________" {
  let pattern = "`(?=((\\\\`)|[^'`])*('|$))"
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
test "php: pattern_216_________________________" {
  let pattern = "\"(?=((\\\\\")|[^\"'])*('|$))"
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
test "php: pattern_217____" {
  let pattern = "\\\\`"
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
test "php: pattern_218________" {
  let pattern = "\\\\['\\\\]"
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
test "php: pattern_219___i__bapc__store_sma_info_comp" {
  let pattern = "(?i)\\bapc_(store|sma_info|compile_file|clear_cache|cas|cache_info|inc|dec|define_constants|delete(_file)?|exists|fetch|load_constants|add|bin_(dump|load)(file)?)\\b"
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
test "php: pattern_220___i__b_compact_count_current_e" {
  let pattern = "(?i)\\b(compact|count|current|end|extract|in_array|key(_exists)?|list|nat(case)?sort|next|pos|prev|range|reset|shuffle|sizeof|[ak]?r?sort|u[ak]?sort|array_(all|any|change_key_case|chunk|column|combine|count_values|fill(_keys)?|filter|find(_key)?|flip|is_list|key_(exists|first|last)|keys|map|multisort|pad|pop|product|push|rand|reduce|reverse|search|shift|slice|splice|sum|unique|unshift|values|u?(diff|intersect)(_u?(key|assoc))?|(walk|replace|merge)(_recursive)?))\\b"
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
test "php: pattern_221___i__b_connection__aborted_sta" {
  let pattern = "(?i)\\b(connection_(aborted|status)|constant|defined?|die|eval|exit|get_browser|__halt_compiler|highlight_(file|string)|hrtime|ignore_user_abort|pack|php_strip_whitespace|show_source|u?sleep|sys_getloadavg|time_(nanosleep|sleep_until)|uniqid|unpack)\\b"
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
test "php: pattern_222___i__bbc_add_ceil_comp__div_po" {
  let pattern = "(?i)\\bbc(add|ceil|comp|(div|pow)(mod)?|floor|mod|mul|round|scale|sqrt|sub)\\b"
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
test "php: pattern_223___i__bblenc_encrypt_b" {
  let pattern = "(?i)\\bblenc_encrypt\\b"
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
test "php: pattern_224___i__bbz_compress_close_open_d" {
  let pattern = "(?i)\\bbz(compress|close|open|decompress|errstr|errno|error|flush|write|read)\\b"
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
test "php: pattern_225___i__b__French_Gregorian_Jewis" {
  let pattern = "(?i)\\b((French|Gregorian|Jewish|Julian)ToJD|cal_(to_jd|info|days_in_month|from_jd)|unixtojd|jdto(unix|jewish)|easter_(da(?:te|ys))|JD(MonthName|To(Gregorian|Julian|French)|DayOfWeek))\\b"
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
test "php: pattern_226___i__b___autoload_class_alias_" {
  let pattern = "(?i)\\b(__autoload|class_alias|(class|interface|method|property|trait|enum)_exists|is_(a|subclass_of)|get_(class(_(vars|methods))?|(called|parent)_class|(mangled_)?object_vars|declared_(classes|interfaces|traits)))\\b"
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
test "php: pattern_227___i__b_com__create_guid_print_" {
  let pattern = "(?i)\\b(com_(create_guid|print_typeinfo|event_sink|load_typelib|get_active_object|message_pump)|variant_(sub|set(_type)?|not|neg|cast|cat|cmp|int|idiv|imp|or|div|date_(from|to)_timestamp|pow|eqv|fix|and|add|abs|round|get_type|xor|mod|mul))\\b"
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
test "php: pattern_228___i__b_isset_unset_eval_empty_" {
  let pattern = "(?i)\\b(isset|unset|eval|empty|list)\\b"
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
test "php: pattern_229___i__bctype__space_cntrl_digit" {
  let pattern = "(?i)\\bctype_(space|cntrl|digit|upper|punct|print|lower|alnum|alpha|graph|xdigit)\\b"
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
test "php: pattern_230___i__bcurl__close_copy_handle_" {
  let pattern = "(?i)\\bcurl_(close|copy_handle|errno|error|escape|exec|getinfo|init|pause|reset|setopt(_array)?|strerror|unescape|upkeep|version|multi_((add|remove)_handle|close|errno|exec|getcontent|info_read|init|select|setopt|strerror)|share_(close|errno|init(_persistent)?|setopt|strerror))\\b"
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
test "php: pattern_231___i__bdba__sync_handlers_nextk" {
  let pattern = "(?i)\\bdba_(sync|handlers|nextkey|close|insert|optimize|open|delete|popen|exists|key_split|firstkey|fetch|list|replace)\\b"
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
test "php: pattern_232___i__bdbx__sort_connect_compar" {
  let pattern = "(?i)\\bdbx_(sort|connect|compare|close|escape_string|error|query|fetch_row)\\b"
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
test "php: pattern_233___i__b_scandir_chdir_chroot_cl" {
  let pattern = "(?i)\\b(scandir|chdir|chroot|closedir|opendir|dir|rewinddir|readdir|getcwd)\\b"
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
test "php: pattern_234___i__beio__sync_fs___sync_file" {
  let pattern = "(?i)\\beio_(sync(fs)?|sync_file_range|symlink|stat(vfs)?|sendfile|set_min_parallel|set_max_(idle|poll_(reqs|time)|parallel)|seek|n(threads|op|pending|reqs|ready)|chown|chmod|custom|close|cancel|truncate|init|open|dup2|unlink|utime|poll|event_loop|f(sync|stat(vfs)?|chown|chmod|truncate|datasync|utime|allocate)|write|lstat|link|rename|realpath|read(ahead|dir|link)?|rmdir|get_(event_stream|last_error)|grp(_(add|cancel|limit))?|mknod|mkdir|busy)\\b"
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
test "php: pattern_235___i__benchant__dict__store_rep" {
  let pattern = "(?i)\\benchant_(dict_(store_replacement|suggest|check|is_in_session|describe|quick_check|add_to_(personal|session)|get_error)|broker_(set_ordering|init|dict_exists|describe|free(_dict)?|list_dicts|request_(pwl_)?dict|get_error))\\b"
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
test "php: pattern_236___i__b_split_i___sql_regcase_e" {
  let pattern = "(?i)\\b(split(i)?|sql_regcase|ereg(i)?(_replace)?)\\b"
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
test "php: pattern_237___i__b__restore_set___e___rror" {
  let pattern = "(?i)\\b((restore|set)_(e(?:rror|xception))_handler|trigger_error|debug_(print_)?backtrace|user_error|error_(log|reporting|(clear|get)_last))\\b"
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
test "php: pattern_238___i__b_shell_exec_system_passt" {
  let pattern = "(?i)\\b(shell_exec|system|passthru|proc_(nice|close|terminate|open|get_status)|escapeshell(arg|cmd)|exec)\\b"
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
test "php: pattern_239___i__b_exif__thumbnail_tagname" {
  let pattern = "(?i)\\b(exif_(thumbnail|tagname|imagetype|read_data)|read_exif_data)\\b"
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
test "php: pattern_240___i__b_finfo__set_flags_close_" {
  let pattern = "(?i)\\b(finfo_(set_flags|close|open|file|buffer)|mime_content_type)\\b"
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
test "php: pattern_241___i__bfilter__has_var_input__a" {
  let pattern = "(?i)\\bfilter_(has_var|input(_array)?|id|var(_array)?|list)\\b"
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
test "php: pattern_242___i__b_f___astcgi_finish_reque" {
  let pattern = "(?i)\\b(f(?:astcgi_finish_request|pm_get_status))\\b"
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
test "php: pattern_243___i__b_call_user__func_method_" {
  let pattern = "(?i)\\b(call_user_(func|method)(_array)?|create_function|unregister_tick_function|forward_static_call(_array)?|function_exists|func_(num_args|get_arg(s)?)|register_(shutdown|tick)_function|get_defined_functions)\\b"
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
test "php: pattern_244___i__b__n__gettext_textdomain_" {
  let pattern = "(?i)\\b((n)?gettext|textdomain|d((?:(n)?|c(n)?)gettext)|bind(textdomain|_textdomain_codeset))\\b"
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
test "php: pattern_245___i__bgmp__scan_01__strval_sig" {
  let pattern = "(?i)\\bgmp_(scan[01]|strval|sign|sub|setbit|sqrt(rem)?|hamdist|neg|nextprime|com|clrbit|cmp|testbit|intval|init|invert|import|or|div(exact)?|div_(qr??|r)|jacobi|popcount|pow(m)?|perfect_(square|power)|prob_prime|export|fact|legendre|and|add|abs|root(rem)?|random(_(bits|range|seed))?|gcd(ext)?|xor|mod|mul|binomial|kronecker|lcm)\\b"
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
test "php: pattern_246___i__bhash___algos_copy_equals" {
  let pattern = "(?i)\\bhash(_(algos|copy|equals|file|final|hkdf|hmac(_(file|algos)?)?|init|pbkdf2|update(_(file|stream))?))?\\b"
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
test "php: pattern_247___i__b_iconv___str_pos_len_rpo" {
  let pattern = "(?i)\\b(iconv(_(str(pos|len|rpos)|substr|[gs]et_encoding|mime_(decode(_headers)?|encode)))?|ob_iconv_handler)\\b"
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
test "php: pattern_248___i__biis___st___art_op____ser" {
  let pattern = "(?i)\\biis_((st(?:art|op))_(serv(?:ice|er))|set_(script_map|server_rights|dir_security|app_settings)|(add|remove)_server|get_(script_map|service_state|server_(rights|by_(comment|path))|dir_security))\\b"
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
test "php: pattern_249___i__bibase__set_event_handler" {
  let pattern = "(?i)\\bibase_(set_event_handler|service_((?:at|de)tach)|server_info|num_(fields|params)|name_result|connect|commit(_ret)?|close|trans|delete_user|drop_db|db_info|pconnect|param_info|prepare|err(code|msg)|execute|query|field_info|fetch_(assoc|object|row)|free_(event_handler|query|result)|wait_event|add_user|affected_rows|rollback(_ret)?|restore|gen_id|modify_user|maintain_db|backup|blob_(cancel|close|create|import|info|open|echo|add|get))\\b"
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
test "php: pattern_250___i__bjson__decode_encode_last" {
  let pattern = "(?i)\\bjson_(decode|encode|last_error(_msg)?|validate)\\b"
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
test "php: pattern_251___i__bldap__start_tls_sort_sea" {
  let pattern = "(?i)\\bldap_(start|tls|sort|search|sasl_bind|set_(option|rebind_proc)|(first|next)_(attribute|entry|reference)|connect|control_paged_result(_response)?|count_entries|compare|close|t61_to_8859|8859_to_t61|dn2ufn|delete|unbind|parse_(re(?:ference|sult))|escape|errno|err2str|error|explode_dn|bind|free_result|list|add|rename|read|get_(option|dn|entries|values(_len)?|attributes)|modify(_batch)?|mod_(add|del|replace))\\b"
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
test "php: pattern_252___i__blibxml__set__streams_con" {
  let pattern = "(?i)\\blibxml_(set_(streams_context|external_entity_loader)|clear_errors|disable_entity_loader|use_internal_errors|get_(errors|last_error))\\b"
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
test "php: pattern_253___i__b_ezmlm_hash_mail__b" {
  let pattern = "(?i)\\b(ezmlm_hash|mail)\\b"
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
test "php: pattern_254___i__b_a__cos_sin_tan_h__sqrt_" {
  let pattern = "(?i)\\b(a?(cos|sin|tan)h?|sqrt|srand|hypot|hexdec|ceil|is_(nan|(in)?finite)|octdec|dec(hex|oct|bin)|deg2rad|pi|pow|exp(m1)?|floor|f(div|mod|pow)|lcg_value|log(1[0p])?|atan2|abs|round|rand|rad2deg|getrandmax|mt_(srand|rand|getrandmax)|max|min|bindec|base_convert|intdiv)\\b"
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
test "php: pattern_255___i__b_m___crypt__cfb_create_i" {
  let pattern = "(?i)\\b(m(?:crypt_(cfb|create_iv|cbc|ofb|decrypt|encrypt|ecb|list_(algorithms|modes)|generic(_((de)?init|end))?|enc_(self_test|is_block_(algorithm|algorithm_mode|mode)|get_(supported_key_sizes|(block|iv|key)_size|(algorithms|modes)_name))|get_(cipher_name|(block|iv|key)_size)|module_(close|self_test|is_block_(algorithm|algorithm_mode|mode)|open|get_(supported_key_sizes|algo_(block|key)_size)))|decrypt_generic))\\b"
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
test "php: pattern_256___i__bmemcache_debug_b" {
  let pattern = "(?i)\\bmemcache_debug\\b"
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
test "php: pattern_257___i__bmhash___count_keygen_s2k" {
  let pattern = "(?i)\\bmhash(_(count|keygen_s2k|get_(hash_name|block_size)))?\\b"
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
test "php: pattern_258___i__b_log__cmd__insert_delete" {
  let pattern = "(?i)\\b(log_(cmd_(insert|delete|update)|killcursor|write_batch|reply|getmore)|bson_((?:de|en)code))\\b"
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
test "php: pattern_259___i__bmysql__stat_set_charset_" {
  let pattern = "(?i)\\bmysql_(stat|set_charset|select_db|num_(fields|rows)|connect|client_encoding|close|create_db|escape_string|thread_id|tablename|insert_id|info|data_seek|drop_db|db_(name|query)|unbuffered_query|pconnect|ping|errno|error|query|field_(seek|name|type|table|flags|len)|fetch_(object|field|lengths|assoc|array|row)|free_result|list_(tables|dbs|processes|fields)|affected_rows|result|real_escape_string|get_(client|host|proto|server)_info)\\b"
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
test "php: pattern_260___i__bmysqlnd_memcache__set_ge" {
  let pattern = "(?i)\\bmysqlnd_memcache_(set|get_config)\\b"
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
test "php: pattern_261___i__bmysqlnd_ms__set__user_pi" {
  let pattern = "(?i)\\bmysqlnd_ms_(set_(user_pick_server|qos)|dump_servers|query_is_select|fabric_select_(shard|global)|get_(stats|last_(used_connection|gtid))|xa_(commit|rollback|gc|begin)|match_wild)\\b"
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
test "php: pattern_262___i__bmysqlnd_qc__set__storage" {
  let pattern = "(?i)\\bmysqlnd_qc_(set_(storage_handler|cache_condition|is_select|user_handlers)|clear_cache|get_(normalized_query_trace_log|core_stats|cache_info|query_trace_log|available_handlers))\\b"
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
test "php: pattern_263___i__bmysqlnd_uh__set__stateme" {
  let pattern = "(?i)\\bmysqlnd_uh_(set_(statement|connection)_proxy|convert_to_mysqlnd)\\b"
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
test "php: pattern_264___i__b_syslog_socket__set__blo" {
  let pattern = "(?i)\\b(syslog|socket_(set_(blocking|timeout)|get_status)|set(raw)?cookie|http_response_code|openlog|headers_(list|sent)|header(_(re(?:gister_callback|move)))?|checkdnsrr|closelog|inet_(ntop|pton)|ip2long|openlog|dns_(check_record|get_(record|mx))|define_syslog_variables|(p)?fsockopen|long2ip|get(servby(name|port)|host(name|by(name(l)?|addr))|protoby(n(?:ame|umber))|mxrr)|http_(clear|get)_last_response_headers|net_get_interfaces|request_parse_body)\\b"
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
test "php: pattern_265___i__bnsapi__virtual_response_" {
  let pattern = "(?i)\\bnsapi_(virtual|response_headers|request_headers)\\b"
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
test "php: pattern_266___i__bopcache__compile_file_in" {
  let pattern = "(?i)\\bopcache_(compile_file|invalidate|is_script_cached|reset|get_(status|configuration))\\b"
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
test "php: pattern_267___i__b_output__add_rewrite_var" {
  let pattern = "(?i)\\b(output_(add_rewrite_var|reset_rewrite_vars)|flush|ob_(start|clean|implicit_flush|end_(clean|flush)|flush|list_handlers|gzhandler|get_(status|contents|clean|flush|length|level)))\\b"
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
test "php: pattern_268___i__bpassword__algos_hash_nee" {
  let pattern = "(?i)\\bpassword_(algos|hash|needs_rehash|verify|get_info)\\b"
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
test "php: pattern_269___i__bpcntl__alarm_async_signa" {
  let pattern = "(?i)\\bpcntl_(alarm|async_signals|errno|exec|r?fork|get_last_error|[gs]et((?:cpuaffin|prior)ity)|signal(_(dispatch|get_handler))?|sig(procmask|timedwait|waitinfo)|strerror|unshare|wait(p?id)?|wexitstatus|wif((?:exit|signal|stopp)ed)|w(stop|term)sig)\\b"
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
test "php: pattern_270___i__b_virtual_getallheaders_a" {
  let pattern = "(?i)\\b(virtual|getallheaders|apache_([gs]etenv|note|child_terminate|lookup_uri|response_headers|reset_timeout|request_headers|get_(version|modules)))\\b"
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
test "php: pattern_271___i__bdom_import_simplexml_b" {
  let pattern = "(?i)\\bdom_import_simplexml\\b"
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
test "php: pattern_272___i__bftp__ssl_connect_systype" {
  let pattern = "(?i)\\bftp_(ssl_connect|systype|site|size|set_option|nlist|nb_(continue|f?(put|get))|ch(dir|mod)|connect|cdup|close|delete|put|pwd|pasv|exec|quit|f(put|get)|login|alloc|rename|raw(list)?|rmdir|get(_option)?|mdtm|mkdir)\\b"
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
test "php: pattern_273___i__bmssql__select_db_num__fi" {
  let pattern = "(?i)\\bmssql_(select_db|num_(fields|rows)|next_result|connect|close|init|data_seek|pconnect|execute|query|field_(seek|name|type|length)|fetch_(object|field|assoc|array|row|batch)|free_(statement|result)|rows_affected|result|guid_string|get_last_message|min_(error|message)_severity|bind)\\b"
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
test "php: pattern_274___i__bodbc__statistics_special" {
  let pattern = "(?i)\\bodbc_(statistics|specialcolumns|setoption|num_(fields|rows)|next_result|connect|columns|columnprivileges|commit|cursor|close(_all)?|tables|tableprivileges|do|data_source|pconnect|primarykeys|procedures|procedurecolumns|prepare|error(msg)?|exec(ute)?|field_(scale|num|name|type|precision|len)|foreignkeys|free_result|fetch_(into|object|array|row)|longreadlen|autocommit|rollback|result(_all)?|gettypeinfo|binmode)\\b"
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
test "php: pattern_275___i__bpreg__split_quote_filter" {
  let pattern = "(?i)\\bpreg_(split|quote|filter|last_error(_msg)?|replace(_callback(_array)?)?|grep|match(_all)?)\\b"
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
test "php: pattern_276___i__b_spl__classes_object_has" {
  let pattern = "(?i)\\b(spl_(classes|object_hash|autoload(_(call|unregister|extensions|functions|register))?)|class_(implements|uses|parents)|iterator_(count|to_array|apply))\\b"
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
test "php: pattern_277___i__bzip__close_open_entry__n" {
  let pattern = "(?i)\\bzip_(close|open|entry_(name|compressionmethod|compressedsize|close|open|filesize|read)|read)\\b"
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
test "php: pattern_278___i__bposix__strerror_set_s_e_" {
  let pattern = "(?i)\\bposix_(strerror|set(s|e?u|[ep]?g)id|ctermid|ttyname|times|isatty|initgroups|uname|errno|kill|e?access|get(sid|cwd|uid|pid|ppid|pwnam|pwuid|pgid|pgrp|euid|egid|login|rlimit|gid|grnam|groups|grgid)|get_last_error|mknod|mkfifo|(sys|f?path)conf|setrlimit)\\b"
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
test "php: pattern_279___i__bset_thread_proc_title_b" {
  let pattern = "(?i)\\bset(thread|proc)title\\b"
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
test "php: pattern_280___i__bpspell__store_replacemen" {
  let pattern = "(?i)\\bpspell_(store_replacement|suggest|save_wordlist|new(_(config|personal))?|check|clear_session|config_(save_repl|create|ignore|(d(?:ata|ict))_dir|personal|runtogether|repl|mode)|add_to_(session|personal))\\b"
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
test "php: pattern_281___i__breadline___completion_fu" {
  let pattern = "(?i)\\breadline(_(completion_function|clear_history|callback_(handler_(install|remove)|read_char)|info|on_new_line|write_history|list_history|add_history|redisplay|read_history))?\\b"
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
test "php: pattern_282___i__brecode___string_file____" {
  let pattern = "(?i)\\brecode(_(string|file))?\\b"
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
test "php: pattern_283___i__brrd_c_disconnect___creat" {
  let pattern = "(?i)\\brrd(c_disconnect|_(create|tune|info|update|error|version|first|fetch|last(update)?|restore|graph|xport))\\b"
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
test "php: pattern_284___i__b_shm___get_has_remove_pu" {
  let pattern = "(?i)\\b(shm_((get|has|remove|put)_var|detach|attach|remove)|sem_(acquire|release|remove|get)|ftok|msg_((get|remove|set|stat)_queue|send|queue_exists|receive))\\b"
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
test "php: pattern_285___i__bsession__status_start_se" {
  let pattern = "(?i)\\bsession_(status|start|set_(save_handler|cookie_params)|save_path|name|commit|cache_(expire|limiter)|is_registered|id|destroy|decode|unset|unregister|encode|write_close|abort|reset|register(_shutdown)?|((?:regener|cre)ate)_id|get_cookie_params|module_name|gc)\\b"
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
test "php: pattern_286___i__bshmop__size_close_open_d" {
  let pattern = "(?i)\\bshmop_(size|close|open|delete|write|read)\\b"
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
test "php: pattern_287___i__bsimplexml__import_dom_lo" {
  let pattern = "(?i)\\bsimplexml_(import_dom|load_(string|file))\\b"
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
test "php: pattern_288___i__b_snmp____walk_oid___real" {
  let pattern = "(?i)\\b(snmp(?:(walk(oid)?|realwalk|get(next)?|set)|_(set_(valueretrieval|quick_print|enum_print|oid_(numeric_print|output_format))|read_mib|get_(valueretrieval|quick_print))|[23]_(set|walk|real_walk|get(next)?)))\\b"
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
test "php: pattern_289___i__b_is_soap_fault_use_soap_" {
  let pattern = "(?i)\\b(is_soap_fault|use_soap_error_handler)\\b"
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
test "php: pattern_290___i__bsocket__accept_addrinfo_" {
  let pattern = "(?i)\\bsocket_(accept|addrinfo_(bind|connect|explain|lookup)|atmark|bind|(clear|last)_error|close|cmsg_space|connect|create(_(listen|pair))?|(ex|im)port_stream|[gs]et_option|[gs]etopt|get(peer|sock)name|listen|read|recv(from|msg)?|select|send(msg|to)?|set_(non)?block|shutdown|strerror|write|wsaprotocol_info_(export|import|release))\\b"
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
test "php: pattern_291___i__bsqlite__single_query_see" {
  let pattern = "(?i)\\bsqlite_(single_query|seek|has_(more|prev)|num_(fields|rows)|next|changes|column|current|close|create_(aggregate|function)|open|unbuffered_query|udf_((?:de|en)code)_binary|popen|prev|escape_string|error_string|exec|valid|key|query|field_name|factory|fetch_(string|single|column_types|object|all|array)|lib(encoding|version)|last_(insert_rowid|error)|array_query|rewind|busy_timeout)\\b"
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
test "php: pattern_292___i__bsqlsrv__send_stream_data" {
  let pattern = "(?i)\\bsqlsrv_(send_stream_data|server_info|has_rows|num_(fields|rows)|next_result|connect|configure|commit|client_info|close|cancel|prepare|errors|execute|query|field_metadata|fetch(_(array|object))?|free_stmt|rows_affected|rollback|get_(config|field)|begin_transaction)\\b"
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
test "php: pattern_293___i__bstream__bucket__new_prep" {
  let pattern = "(?i)\\bstream_(bucket_(new|prepend|append|make_writeable)|context_(create|[gs]et_(options?|default|params))|copy_to_stream|filter_((ap|pre)pend|register|remove)|get_(contents|filters|line|meta_data|transports|wrappers)|is(atty|_local)|notification_callback|register_wrapper|resolve_include_path|select|set_(blocking|chunk_size|(read|write)_buffer|timeout)|socket_(accept|client|enable_crypto|get_name|pair|recvfrom|sendto|server|shutdown)|supports_lock|wrapper_((un)?register|restore))\\b"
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
test "php: pattern_294___i__bsybase__set_message_hand" {
  let pattern = "(?i)\\bsybase_(set_message_handler|select_db|num_(fields|rows)|connect|close|deadlock_retry_count|data_seek|unbuffered_query|pconnect|query|field_seek|fetch_(object|field|assoc|array|row)|free_result|affected_rows|result|get_last_message|min_(client|error|message|server)_severity)\\b"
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
test "php: pattern_295___i__b_taint_is_tainted_untain" {
  let pattern = "(?i)\\b(taint|is_tainted|untaint)\\b"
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
test "php: pattern_296___i__b_tidy___gs_etopt_set_enc" {
  let pattern = "(?i)\\b(tidy_([gs]etopt|set_encoding|save_config|config_count|clean_repair|is_(x(?:html|ml))|diagnose|(access|error|warning)_count|load_config|reset_config|(parse|repair)_(string|file)|get_(status|html(_ver)?|head|config|output|opt_doc|root|release|body))|ob_tidyhandler)\\b"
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
test "php: pattern_297___i__btoken__name_get_all__b" {
  let pattern = "(?i)\\btoken_(name|get_all)\\b"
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
test "php: pattern_298___i__buopz__copy_compose_imple" {
  let pattern = "(?i)\\buopz_(copy|compose|implement|overload|delete|undefine|extend|function|flags|restore|rename|redefine|backup)\\b"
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
test "php: pattern_299___i__b_http_build_query__raw__" {
  let pattern = "(?i)\\b(http_build_query|(raw)?url((?:de|en)code)|parse_url|get_(headers|meta_tags)|base64_((?:de|en)code))\\b"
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
test "php: pattern_300___i__b__bool_double_float_int_" {
  let pattern = "(?i)\\b((bool|double|float|int|str)val|debug_zval_dump|empty|get_(debug_type|defined_vars|resource_(id|type))|[gs]ettype|is_(array|bool|callable|countable|double|float|int(eger)?|iterable|long|null|numeric|object|real|resource|scalar|string)|isset|print_r|(un)?serialize|unset|var_(dump|export))\\b"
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
test "php: pattern_301___i__bwddx__serialize__va___lu" {
  let pattern = "(?i)\\bwddx_(serialize_(va(?:lue|rs))|deserialize|packet_(start|end)|add_vars)\\b"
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
test "php: pattern_302___i__bxhprof__sample_______dis" {
  let pattern = "(?i)\\bxhprof_(sample_)?((?:dis|en)able)\\b"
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
test "php: pattern_303___i__b_utf8_____de_en_code__xm" {
  let pattern = "(?i)\\b(utf8_((?:de|en)code)|xml_(set_((notation|(end|start)_namespace|unparsed_entity)_decl_handler|(character_data|default|element|external_entity_ref|processing_instruction)_handler|object)|parse(_into_struct)?|parser_([gs]et_option|create(_ns)?|free)|error_string|get_(current_((column|line)_number|byte_index)|error_code)))\\b"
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
test "php: pattern_304___i__bxmlrpc__server__call_met" {
  let pattern = "(?i)\\bxmlrpc_(server_(call_method|create|destroy|add_introspection_data|register_(introspection_callback|method))|is_fault|decode(_request)?|parse_method_descriptions|encode(_request)?|[gs]et_type)\\b"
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
test "php: pattern_305___i__bxmlwriter___end_start_wr" {
  let pattern = "(?i)\\bxmlwriter_((end|start|write)_(comment|cdata|dtd(_(attlist|entity|element))?|document|pi|attribute|element)|(start|write)_(attribute|element)_ns|write_raw|set_indent(_string)?|text|output_memory|open_(memory|uri)|full_end_element|flush|)\\b"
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
test "php: pattern_306___i__b_zlib__decode_encode_get" {
  let pattern = "(?i)\\b(zlib_(decode|encode|get_coding_type)|readgzfile|gz(seek|compress|close|tell|inflate|open|decode|deflate|uncompress|puts|passthru|encode|eof|file|write|rewind|read|getc|getss?)|deflate_(add|init)|inflate_(add|get_(read_len|status)|init))\\b"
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
test "php: pattern_307__s____switch_b_" {
  let pattern = "\\s+(?=switch\\b)"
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
test "php: pattern_308__bswitch_b____s________s___" {
  let pattern = "\\bswitch\\b(?!\\s*\\(.*\\)\\s*:)"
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
test "php: pattern_309_____________" {
  let pattern = "(?<!:):(?!:)"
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
test "php: pattern_310___i___s____a_z_x7F__x_10FFFF__" {
  let pattern = "(?i)^\\s*([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)\\s*(?=:(?!:))"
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
test "php: pattern_311____" {
  let pattern = "\\?:"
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
test "php: pattern_312___i__b_as__s_" {
  let pattern = "(?i)\\b(as)\\s+"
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
test "php: pattern_313___i________a_z_x7F__x_10FFFF__" {
  let pattern = "(?i)(\\$+)[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*"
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
test "php: pattern_314_________COOKIE_FILES_GET_POST_" {
  let pattern = "(\\$)((_(COOKIE|FILES|GET|POST|REQUEST))|arg([cv]))\\b"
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
test "php: pattern_315_______GLOBALS___ENV_SERVER_SES" {
  let pattern = "(\\$)((GLOBALS|_(ENV|SERVER|SESSION)))"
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
test "php: pattern_316_____this_b" {
  let pattern = "(\\$)this\\b"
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
test "php: pattern_317___i_________name___a_z_x7F__x_" {
  let pattern = "(?i)((\\$)(?<name>[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*))\\s*(?:(\\??->)\\s*(\\g<name>)|(\\[)(?:(\\d+)|((\\$)\\g<name>)|([_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*))(]))?"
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
test "php: pattern_318___i___________name___a_z_x7F__" {
  let pattern = "(?i)((\\$\\{)(?<name>[_a-z\\x7F-\\x{10FFFF}][0-9_a-z\\x7F-\\x{10FFFF}]*)(}))"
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
test "php: pattern_319_____________" {
  let pattern = "\\$\\{(?=.*?})"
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
