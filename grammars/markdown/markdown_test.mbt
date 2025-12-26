///|
/// Auto-generated tests for markdown TextMate grammar patterns
///  Generated from markdown.tmLanguage.json
test "markdown: pattern_0_______0_9A_Za_z_____0_9____x_h" {
  let pattern = "&(?!([0-9A-Za-z]+|#[0-9]+|#x\\h+);)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_1_____G___0_3______" {
  let pattern = "(^|\\G) {0,3}(>) ?"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_2_____G__s______" {
  let pattern = "(^|\\G)\\s*(>) ?"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_3____open__________w_______w____" {
  let pattern = "(?<open>(\\*\\*(?=\\w)|(?<!\\w)\\*\\*|(?<!\\w)\\b__))(?=\\S)(?=(<[^>]*+>|(?<raw>`+)([^`]|(?!(?<!`)\\k<raw>(?!`))`)*+\\k<raw>|\\\\[-\\]!#(-+.>\\[\\\\_`{}]?+|\\[((?<square>[^]\\[\\\\]|\\\\.|\\[\\g<square>*+])*+](( ?\\[[^]]*+])|(\\([\\t ]*+<?(.*?)>?[\\t ]*+((?<title>[\"'])(.*?)\\k<title>)?\\))))|(?!(?<=\\S)\\k<open>).)++(?<=\\S)(?=__\\b|\\*\\*)\\k<open>)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_4______S___1_" {
  let pattern = "(?<=\\S)(\\1)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_5_____________" {
  let pattern = "(?=<[^>]*?>)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_6_______" {
  let pattern = "(?<=>)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_7__________A_Za_z__" {
  let pattern = "<(?![!$/?A-Za-z])"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_8_______________________" {
  let pattern = "\\\\[-\\]!#(-+.>\\[\\\\_`{}]"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_9_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(abap)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_10_____G___2__s_0_3____3__s__" {
  let pattern = "(^|\\G)(\\2|\\s{0,3})(\\3)\\s*$"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_11_____G___s______" {
  let pattern = "(^|\\G)(\\s*)(.*)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_12_____G_____s_______3____s___" {
  let pattern = "(^|\\G)(?!\\s*([`~]{3,})\\s*$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_13_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(html?|shtml|xhtml|inc|tmpl|tpl)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_14_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(bibtex)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_15_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:([ch])((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_16_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(cl(?:js??|ojure))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_17_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(coffee|Cakefile|coffee.erb)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_18_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(c(?:pp|\\+\\+|xx))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_19_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(c(?:s|sharp|#))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_20_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(css(?:|.erb))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_21_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(dart)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_22_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(patch|diff|rej)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_23_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:([Dd]ockerfile)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_24_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(bat(?:|ch))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_25_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(elixir)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_26_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(erlang)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_27_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(f(?:s|sharp|#))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_28_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:((?:COMMIT_EDIT|MERGE_)MSG)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_29_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(git-rebase-todo)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_30_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(go(?:|lang))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_31_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(g(?:roovy|vy))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_32_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(h(?:andlebars|bs))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_33_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:((?:git|)ignore)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_34_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(ini|conf)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_35_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(java|bsh)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_36_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(jsx??|javascript|es6|mjs|cjs|dataviewjs|\\{\\.js.+?})((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_37_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(regexp)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_38_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(json5??|sublime-settings|sublime-menu|sublime-keymap|sublime-mousemap|sublime-theme|sublime-build|sublime-project|sublime-completions)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_39_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(jsonc)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_40_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(jsonl(?:|ines))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_41_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(julia|\\{\\.julia.+?})((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_42_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:((?:la|)tex)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_43_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(less)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_44_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(log)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_45_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(lua)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_46_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:((?:[Mm]|GNUm|OCamlM)akefile)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_47_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(m(?:arkdown|d))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_48_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(objectivec|objective-c|mm|objc|obj-c|[hm])((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_49_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(perl|pl|pm|pod|t|PL|psgi|vcl)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_50_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(perl6|p6|pl6|pm6|nqp)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_51_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(php3??|php4|php5|phpt|phtml|aw|ctp)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_52_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(p(?:owershell|s1|sm1|sd1|wsh))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_53_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(jade|pug)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_54_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(python|py3??|rpy|pyw|cpy|SConstruct|Sconstruct|sconstruct|SConscript|gypi??|\\{\\.python.+?})((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_55_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:([RSrs]|Rprofile|\\{\\.r.+?})((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_56_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(re)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_57_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(r(?:estructuredtext|st))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_58_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(ruby|rbx??|rjs|Rakefile|rake|cgi|fcgi|gemspec|irbrc|Capfile|ru|prawn|Cheffile|Gemfile|Guardfile|Hobofile|Vagrantfile|Appraisals|Rantfile|Berksfile|Berksfile.lock|Thorfile|Puppetfile)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_59_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(rust|rs|\\{\\.rust.+?})((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_60_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(s(?:cala|bt))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_61_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(scss)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_62_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(shell|sh|bash|zsh|bashrc|bash_profile|bash_login|profile|bash_logout|.textmate_init|\\{\\.bash.+?})((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_63_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(sql|ddl|dml)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_64_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(swift)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_65_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(t(?:ypescript|s))((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_66_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(tsx)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_67_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(twig)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_68_____G___s_____3_____3____s____" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?=([^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_69_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(vb)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_70_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(xml|xsd|tld|jsp|pt|cpt|dtml|rss|opml)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_71_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(xslt??)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_72_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(ya?ml)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_73_____G___s_____3_____3____s___i" {
  let pattern = "(^|\\G)(\\s*)(`{3,}|~{3,})\\s*(?i:(yang)((\\s+|[,:?{])[^`]*)?$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_74__A______3____" {
  let pattern = "\\A(?=(-{3,}))"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_75_______0_3__1____t______t______" {
  let pattern = "^(?: {0,3}\\1-*[\\t ]*|[\\t ]*\\.{3})$"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_76__A___3________" {
  let pattern = "\\A(-{3,})(.*)$"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_77__________0_3__1____t______t___" {
  let pattern = "^(?!(?: {0,3}\\1-*[\\t ]*|[\\t ]*\\.{3})$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_78_______G___0_3____1_6__s_______" {
  let pattern = "(?:^|\\G) {0,3}(#{1,6}\\s+(.*?)(\\s+#{1,6})?\\s*)$"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_79____6___s__________s________s__" {
  let pattern = "(#{6})\\s+(.*?)(?:\\s+(#+))?\\s*$"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_80____5___s__________s________s__" {
  let pattern = "(#{5})\\s+(.*?)(?:\\s+(#+))?\\s*$"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_81____4___s__________s________s__" {
  let pattern = "(#{4})\\s+(.*?)(?:\\s+(#+))?\\s*$"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_82____3___s__________s________s__" {
  let pattern = "(#{3})\\s+(.*?)(?:\\s+(#+))?\\s*$"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_83____2___s__________s________s__" {
  let pattern = "(#{2})\\s+(.*?)(?:\\s+(#+))?\\s*$"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_84____1___s__________s________s__" {
  let pattern = "(#{1})\\s+(.*?)(?:\\s+(#+))?\\s*$"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_85_____3________t_____n__" {
  let pattern = "^(={3,})(?=[\\t ]*$\\n?)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_86_____3________t_____n__" {
  let pattern = "^(-{3,})(?=[\\t ]*$\\n?)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_87_____G__s_______" {
  let pattern = "(^|\\G)\\s*(<!--)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_88______" {
  let pattern = "(-->)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_89___i_____G__s______script_style" {
  let pattern = "(?i)(^|\\G)\\s*(?=<(script|style|pre)(\\s|$|>)(?!.*?</(script|style|pre)>))"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_90___i___________script_style_pre" {
  let pattern = "(?i)(.*)((</)(script|style|pre)(>))"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_91___s____" {
  let pattern = "(\\s*|$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_92___i__________script_style_pre_" {
  let pattern = "(?i)^(?!.*</(script|style|pre)>)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_93___i_____G__s________A_Za_z____" {
  let pattern = "(?i)(^|\\G)\\s*(?=</?[A-Za-z]+[^\\&/;gt\\s]*(\\s|$|/?>))"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_94______s___" {
  let pattern = "^(?!\\s*$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_95_____G__s___________0_9A_Za_z__" {
  let pattern = "(^|\\G)\\s*(?=(<(?:[-0-9A-Za-z](/?>|\\s.*?>)|/[-0-9A-Za-z]>))\\s*$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_96__________square_______________" {
  let pattern = "(!\\[)((?<square>[^]\\[\\\\]|\\\\.|\\[\\g<square>*+])*+)(])(\\()[\\t ]*((<)((?:\\\\[<>]|[^\\n<>])*)(>)|((?<url>(?>[^()\\s]+)|\\(\\g<url>*\\))*))[\\t ]*(?:((\\().+?(\\)))|((\").+?(\"))|((').+?(')))?\\s*(\\))"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_97__________square_______________" {
  let pattern = "(!\\[)((?<square>[^]\\[\\\\]|\\\\.|\\[\\g<square>*+])*+)(]) ?(\\[)(.*?)(])"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_98____open________w_______w______" {
  let pattern = "(?<open>(\\*(?=\\w)|(?<!\\w)\\*|(?<!\\w)\\b_))(?=\\S)(?=(<[^>]*+>|(?<raw>`+)([^`]|(?!(?<!`)\\k<raw>(?!`))`)*+\\k<raw>|\\\\[-\\]!#(-+.>\\[\\\\_`{}]?+|\\[((?<square>[^]\\[\\\\]|\\\\.|\\[\\g<square>*+])*+](( ?\\[[^]]*+])|(\\([\\t ]*+<?(.*?)>?[\\t ]*+((?<title>[\"'])(.*?)\\k<title>)?\\))))|\\k<open>\\k<open>|(?!(?<=\\S)\\k<open>).)++(?<=\\S)(?=_\\b|\\*)\\k<open>)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_99______S___1______1______1_1__" {
  let pattern = "(?<=\\S)(\\1)((?!\\1)|(?=\\1\\1))"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_100__s_____________________t______" {
  let pattern = "\\s*(\\[)([^]]+?)(])(:)[\\t ]*(?:(<)((?:\\\\[<>]|[^\\n<>])*)(>)|(\\S+?))[\\t ]*(?:((\\().+?(\\)))|((\").+?(\"))|((').+?(')))?\\s*$"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_101________mailto_____________9__A" {
  let pattern = "(<)((?:mailto:)?[!#-'*+\\--9=?A-Z^-~]+@[-0-9A-Za-z]+(?:\\.[-0-9A-Za-z]+)*)(>)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_102________https__ftp___________" {
  let pattern = "(<)((?:https?|ftp)://.*?)(>)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_103_________square________________" {
  let pattern = "(\\[)((?<square>[^]\\[\\\\]|\\\\.|\\[\\g<square>*+])*+)(])(\\()[\\t ]*((<)((?:\\\\[<>]|[^\\n<>])*)(>)|((?<url>(?>[^()\\s]+)|\\(\\g<url>*\\))*))[\\t ]*(?:((\\()[^()]*(\\)))|((\")[^\"]*(\"))|((')[^']*(')))?\\s*(\\))"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_104___________________square______" {
  let pattern = "(?<![]\\\\])(\\[)((?<square>[^]\\[\\\\]|\\\\.|\\[\\g<square>*+])*+)(])(\\[)([^]]*+)(])"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_105___________________square______" {
  let pattern = "(?<![]\\\\])(\\[)((?<square>[^]\\[\\\\]|\\\\.|\\[\\g<square>*+])*+)(]) ?(\\[)(])"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_106___________________________s___" {
  let pattern = "(?<![]\\\\])(\\[)((?:[^]\\[\\\\\\s]|\\\\[]\\[])+?)((?<!\\\\)])"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_107_____G_____S__________s__0_9___" {
  let pattern = "(^|\\G)(?=\\S)(?![*->]\\s|[0-9]+\\.\\s)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_108_____G_____s_______0_3_________" {
  let pattern = "(^|\\G)(?!\\s*$|#| {0,3}([-*>_] {2,}){3,}[\\t ]*$\\n?| {0,3}[*->]| {0,3}[0-9]+\\.)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_109_____G____0_3____________t___" {
  let pattern = "(^|\\G)( {0,3})([-*+])([\\t ])"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_110______G____2_4___t_______t_____" {
  let pattern = "((^|\\G)( {2,4}|\\t))|^([\\t ]*)$"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_111_____G____0_3____0_9__________t" {
  let pattern = "(^|\\G)( {0,3})([0-9]+[).])([\\t ])"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_112_____G___0_3_______t_n___" {
  let pattern = "(^|\\G) {0,3}(?=[^\\t\\n ])"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_113_____G______s______3___s______4" {
  let pattern = "(^|\\G)((?=\\s*[-=]{3,}\\s*$)| {4,}(?=[^\\t\\n ]))"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_114________________________1______" {
  let pattern = "(`+)((?:[^`]|(?!(?<!`)\\1(?!`))`)*+)(\\1)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_115_____G____4___t_" {
  let pattern = "(^|\\G)( {4}|\\t)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_116_____G___0_3___________0_2__2__" {
  let pattern = "(^|\\G) {0,3}([-*_])( {0,2}\\2){2,}[\\t ]*$\\n?"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_117___________2___________w_______" {
  let pattern = "(?<!\\\\)(~{2,})(?!(?<=\\w~~)_)((?:[^~]|(?!(?<![\\\\~])\\1(?!~))~)*+)(\\1)(?!(?<=_\\1)\\w)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_118_____G_________________s___" {
  let pattern = "(^|\\G)(\\|)(?=[^|].+\\|\\s*$)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_119_____G_______" {
  let pattern = "(^|\\G)(?=\\|)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_120___" {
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
test "markdown: pattern_121_________s__________s_______" {
  let pattern = "(?<=\\|)\\s*(:?-+:?)\\s*(?=\\|)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "markdown: pattern_122_________s_____S_______________" {
  let pattern = "(?<=\\|)\\s*(?=\\S)((\\\\\\||[^|])+)(?<=\\S)\\s*(?=\\|)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}
