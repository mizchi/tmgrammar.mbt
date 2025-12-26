///|
/// Auto-generated tests for moonbit TextMate grammar patterns
///  Generated from moonbit.tmLanguage.json
test "moonbit: pattern_0__b_Eq_Compare_Hash_Show_Defaul" {
  let pattern = "\\b(Eq|Compare|Hash|Show|Default|ToJson|FromJson)\\b"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_1__b_async__b" {
  let pattern = "\\b(async)\\b"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_2__b_guard_if_while_break_contin" {
  let pattern = "\\b(guard|if|while|break|continue|return|try|catch|except|raise|noraise|match|lexmatch|using|else|as|in|is|loop|for|async|defer)\\b"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_3__b_type__lexmatch____type_type" {
  let pattern = "\\b(type!|lexmatch\\?|(type|typealias|let|const|enum|struct|import|trait|traitalias|derive|test|impl|with|fnalias|recur|suberror|letrec|and)\\b)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_4__b_mut_pub_priv_readonly_exter" {
  let pattern = "\\b(mut|pub|priv|readonly|extern)\\b"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_5___" {
  let pattern = "->"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_6___" {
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
test "moonbit: pattern_7__" {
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
test "moonbit: pattern_8____" {
  let pattern = "\\|>"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_9_______________________________" {
  let pattern = "(===|==|!=|>=|<=|(?<!-)(?<!\\|)>(?!>)|<(?!<))"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_10___bnot_b_________" {
  let pattern = "(\\bnot\\b|&&|\\|\\|)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_11_______________________________" {
  let pattern = "(\\|(?!\\|)(?!>)|&(?!&)|\\^|<<|>>)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_12___________________" {
  let pattern = "(\\+|-(?!>)|\\*|%|/)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_13_________" {
  let pattern = "//[^/].*"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_14____" {
  let pattern = "///"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_15__s____" {
  let pattern = "\\s*```"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_16___" {
  let pattern = ".*"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_17____" {
  let pattern = "\\\\{"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_18__" {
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
test "moonbit: pattern_19____0__tnrb___" {
  let pattern = "\\\\[0\\\\tnrb\"']"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_20___x_0_9a_fA_F__2_" {
  let pattern = "\\\\x[0-9a-fA-F]{2}"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_21___o_0_3__0_7__2_" {
  let pattern = "\\\\o[0-3][0-7]{2}"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_22___u_0_9a_fA_F__4_" {
  let pattern = "\\\\u[0-9a-fA-F]{4}"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_23___u__0_9a_fA_F___" {
  let pattern = "\\\\u{[0-9a-fA-F]*}"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_24________" {
  let pattern = "(#\\|).*"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_25___________" {
  let pattern = "(\\$\\|)(.*)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_26__" {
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
test "moonbit: pattern_27__" {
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
test "moonbit: pattern_28____a_z__A_Za_z0_9__________" {
  let pattern = "(#[a-z][A-Za-z0-9_. ]*)(.*)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_29__a_zA_Z0_9_____" {
  let pattern = "[a-zA-Z0-9_. ]+"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_30__b_d__d____________U___L___N__" {
  let pattern = "\\b\\d(\\d|_)*(?!\\.)((U)?(L)?|N?)\\b"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_31_________d_________b_" {
  let pattern = "(?<=\\.)\\d((?=\\.)|\\b)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_32__b_d_________" {
  let pattern = "\\b\\d+(?=\\.\\.)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_33__b_d__d_______d_____Ee_______d" {
  let pattern = "\\b\\d[\\d_]*\\.[\\d_]*([Ee][+-]?\\d[\\d_]*\\b)?"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_34__b0_Oo__0_7__0_7____U___L___N_" {
  let pattern = "\\b0[Oo][0-7][0-7]*((U)?(L)?|N?)\\b"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_35__b0_Xx___dAaBbCcDdEeFf___dAaBb" {
  let pattern = "\\b0[Xx][\\dAaBbCcDdEeFf][\\dAaBbCcDdEeFf_]*((U|L|UL|N)\\b|\\.[\\da-fA-F_]*([Pp][+-]?[\\da-fA-F_]+\\b)?)?"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_36__b_true_false__b" {
  let pattern = "\\b(true|false)\\b"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_37___A_Za_z__A_Za_z0_9____" {
  let pattern = "@[A-Za-z][A-Za-z0-9_/]*"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_38__b___________a_z___a_zA_Z0_9__" {
  let pattern = "\\b(?<!\\.|::)[a-z_][a-zA-Z0-9_]*\\b"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_39__b_______A_Z__A_Za_z0_9_______" {
  let pattern = "\\b(?<!@)[A-Z][A-Za-z0-9_]*((\\?)+|\\b)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_40__b_fn__b_s______A_Z__A_Za_z0_9" {
  let pattern = "\\b(fn)\\b\\s*(?:([A-Z][A-Za-z0-9_]*)::)?([a-z0-9_][A-Za-z0-9_]*)?\\b"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_41_____bfn_s______________a_z0_9_" {
  let pattern = "(?!\\bfn\\s+)(?:\\.|::)?([a-z0-9_][A-Za-z0-9_]*(\\!|\\?|\\!\\!)?)\\s*(\\()"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "moonbit: pattern_42___" {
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
