///|
/// Auto-generated tests for sql TextMate grammar patterns
///  Generated from sql.tmLanguage.json
test "sql: pattern_0___________b__w___b" {
  let pattern = "((?<!@)@)\\b(\\w+)\\b"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_1_____________" {
  let pattern = "(\\[)[^]]*(])"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_2___i___s__create____s_or_s_repl" {
  let pattern = "(?i:^\\s*(create(?:\\s+or\\s+replace)?)\\s+(aggregate|conversion|database|domain|function|group|(unique\\s+)?index|language|operator class|operator|rule|schema|sequence|table|tablespace|trigger|type|user|view)\\s+)([\"'`]?)(\\w+)\\4"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_3___i___s__drop__s__aggregate_co" {
  let pattern = "(?i:^\\s*(drop)\\s+(aggregate|conversion|database|domain|function|group|index|language|operator class|operator|rule|schema|sequence|table|tablespace|trigger|type|user|view))"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_4___i__s__drop__s__table__s___w_" {
  let pattern = "(?i:\\s*(drop)\\s+(table)\\s+(\\w+)(\\s+cascade)?\\b)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_5___i___s__alter__s__aggregate_c" {
  let pattern = "(?i:^\\s*(alter)\\s+(aggregate|conversion|database|domain|function|group|index|language|operator class|operator|proc(edure)?|rule|schema|sequence|table|tablespace|trigger|type|user|view)\\s+)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_6___i__b_bigint_bigserial_bit_bo" {
  let pattern = "(?i)\\b(bigint|bigserial|bit|boolean|box|bytea|cidr|circle|date|double\\sprecision|inet|int|integer|line|lseg|macaddr|money|oid|path|point|polygon|real|serial|smallint|sysdate|text)\\b|\\b(bit\\svarying|character\\s(?:varying)?|tinyint|var\\schar|float|interval)\\((\\d+)\\)|\\b(char|number|varchar\\d?)\\b(?:\\((\\d+)\\))?|\\b(numeric|decimal)\\b(?:\\((\\d+),(\\d+)\\))?|\\b(times?)\\b(?:\\((\\d+)\\))?(\\swith(?:out)?\\stime\\szone\\b)?|\\b(timestamp)(s|tz)?\\b(?:\\((\\d+)\\))?(\\s(with(?:|out))\\stime\\szone\\b)?"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_7___i__b____primary_foreign__s_k" {
  let pattern = "(?i:\\b((?:primary|foreign)\\s+key|references|on\\s+(delete|update)(\\s+cascade)?|nocheck|check|constraint|collate|default)\\b)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_8__b_d__b" {
  let pattern = "\\b\\d+\\b"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_9___i__b_select__s__all_distinct" {
  let pattern = "(?i:\\b(select(\\s+(all|distinct))?|insert\\s+(ignore\\s+)?into|update|delete|from|set|where|group\\s+by|or|like|and|union(\\s+all)?|having|order\\s+by|limit|cross\\s+join|join|straight_join|(inner|(left|right|full)(\\s+outer)?)\\s+join|natural(\\s+(inner|(left|right|full)(\\s+outer)?))?\\s+join)\\b)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_10___i__b_on_off___is_s___not_s__" {
  let pattern = "(?i:\\b(on|off|((is\\s+)?not\\s+)?null)\\b)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_11___i__bvalues_b_" {
  let pattern = "(?i:\\bvalues\\b)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_12___i__b_begin__s_work___start_s" {
  let pattern = "(?i:\\b(begin(\\s+work)?|start\\s+transaction|commit(\\s+work)?|rollback(\\s+work)?)\\b)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_13___i__b_grant__swith_sgrant_sop" {
  let pattern = "(?i:\\b(grant(\\swith\\sgrant\\soption)?|revoke)\\b)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_14___i__bin_b_" {
  let pattern = "(?i:\\bin\\b)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_15___i___s__comment_s_on_s__table" {
  let pattern = "(?i:^\\s*(comment\\s+on\\s+(table|column|aggregate|constraint|database|domain|function|index|operator|rule|schema|sequence|trigger|type|view))\\s+)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_16___i__bAS_b" {
  let pattern = "(?i)\\bAS\\b"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_17___i__b_DESC_ASC__b" {
  let pattern = "(?i)\\b(DESC|ASC)\\b"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_18___" {
  let pattern = "\\*"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_19________________" {
  let pattern = "[!<>]?=|<>|[<>]"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_20______" {
  let pattern = "[-+/]"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_21_____" {
  let pattern = "\\|\\|"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_22___i__b_approx_count_distinct_a" {
  let pattern = "(?i)\\b(approx_count_distinct|approx_percentile_cont|approx_percentile_disc|avg|checksum_agg|count|count_big|group|grouping|grouping_id|max|min|sum|stdevp??|varp??)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_23___i__b_cume_dist_first_value_l" {
  let pattern = "(?i)\\b(cume_dist|first_value|lag|last_value|lead|percent_rank|percentile_cont|percentile_disc)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_24___i__b____bit_coun_get_bi_left" {
  let pattern = "(?i)\\b((?:bit_coun|get_bi|left_shif|right_shif|set_bi)t)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_25___i__b_cast_convert_parse_try_" {
  let pattern = "(?i)\\b(cast|convert|parse|try_cast|try_convert|try_parse)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_26___i__b_collationproperty_terti" {
  let pattern = "(?i)\\b(collationproperty|tertiary_weights)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_27___i__b_asymkey_id_asymkeyprope" {
  let pattern = "(?i)\\b(asymkey_id|asymkeyproperty|certproperty|cert_id|crypt_gen_random|decryptbyasymkey|decryptbycert|decryptbykey|decryptbykeyautoasymkey|decryptbykeyautocert|decryptbypassphrase|encryptbyasymkey|encryptbycert|encryptbykey|encryptbypassphrase|hashbytes|is_objectsigned|key_guid|key_id|key_name|signbyasymkey|signbycert|symkeyproperty|verifysignedbycert|verifysignedbyasymkey)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_28___i__b_cursor_status__b_s___" {
  let pattern = "(?i)\\b(cursor_status)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_29___i__b_sysdatetime_sysdatetime" {
  let pattern = "(?i)\\b(sysdatetime|sysdatetimeoffset|sysutcdatetime|current_time(stamp)?|getdate|getutcdate|datename|datepart|day|month|year|datefromparts|datetime2fromparts|datetimefromparts|datetimeoffsetfromparts|smalldatetimefromparts|timefromparts|datediff|dateadd|datetrunc|eomonth|switchoffset|todatetimeoffset|isdate|date_bucket)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_30___i__b_datalength_ident_curren" {
  let pattern = "(?i)\\b(datalength|ident_current|ident_incr|ident_seed|identity|sql_variant_property)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_31___i__b_coalesce_nullif__b_s___" {
  let pattern = "(?i)\\b(coalesce|nullif)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_32___________i__b_cursor_rows_con" {
  let pattern = "(?<!@)@@(?i)\\b(cursor_rows|connections|cpu_busy|datefirst|dbts|error|fetch_status|identity|idle|io_busy|langid|language|lock_timeout|max_connections|max_precision|nestlevel|options|packet_errors|pack_received|pack_sent|procid|remserver|rowcount|servername|servicename|spid|textsize|timeticks|total_errors|total_read|total_write|trancount|version)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_33___i__b_json_isjson_json_object" {
  let pattern = "(?i)\\b(json|isjson|json_object|json_array|json_value|json_query|json_modify|json_path_exists)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_34___i__b_choose_iif_greatest_lea" {
  let pattern = "(?i)\\b(choose|iif|greatest|least)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_35___i__b_abs_acos_asin_atan_atn2" {
  let pattern = "(?i)\\b(abs|acos|asin|atan|atn2|ceiling|cos|cot|degrees|exp|floor|log|log10|pi|power|radians|rand|round|sign|sin|sqrt|square|tan)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_36___i__b_rank_dense_rank_ntile_r" {
  let pattern = "(?i)\\b(rank|dense_rank|ntile|row_number)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_37___i__b_generate_series_opendat" {
  let pattern = "(?i)\\b(generate_series|opendatasource|openjson|openrowset|openquery|openxml|predict|string_split)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_38___i__b_certencoded_certprivate" {
  let pattern = "(?i)\\b(certencoded|certprivatekey|current_user|database_principal_id|has_perms_by_name|is_member|is_rolemember|is_srvrolemember|original_login|permissions|pwdcompare|pwdencrypt|schema_id|schema_name|session_user|suser_id|suser_sid|suser_sname|system_user|suser_name|user_id|user_name)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_39___i__b_ascii_char_charindex_co" {
  let pattern = "(?i)\\b(ascii|char|charindex|concat|difference|format|left|len|lower|ltrim|nchar|nodes|patindex|quotename|replace|replicate|reverse|right|rtrim|soundex|space|str|string_agg|string_escape|string_split|stuff|substring|translate|trim|unicode|upper)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_40___i__b_binary_checksum_checksu" {
  let pattern = "(?i)\\b(binary_checksum|checksum|compress|connectionproperty|context_info|current_request_id|current_transaction_id|decompress|error_line|error_message|error_number|error_procedure|error_severity|error_state|formatmessage|get_filestream_transaction_context|getansinull|host_id|host_name|isnull|isnumeric|min_active_rowversion|newid|newsequentialid|rowcount_big|session_context|session_id|xact_state)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_41___i__b_patindex_textptr_textva" {
  let pattern = "(?i)\\b(patindex|textptr|textvalid)\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_42___i__b_vector____distance_norm" {
  let pattern = "(?i)\\b(vector_(?:distance|norm|normalize))\\b\\s*\\("
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_43___w_______w__" {
  let pattern = "(\\w+?)\\.(\\w+)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_44_________" {
  let pattern = "(\\()(\\))"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_45____" {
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
test "sql: pattern_46____" {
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
test "sql: pattern_47_____t___________" {
  let pattern = "(^[\\t ]+)?(?=--)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_48_____G_" {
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
test "sql: pattern_49___" {
  let pattern = "--"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_50__n" {
  let pattern = "\\n"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_51_____t__________" {
  let pattern = "(^[\\t ]+)?(?=#)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_52______S____" {
  let pattern = "/(?=\\S.*/)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_53__" {
  let pattern = "/"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_54____" {
  let pattern = "\\\\/"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_55__r__" {
  let pattern = "%r\\{"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_56__" {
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
test "sql: pattern_57____" {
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

///|
test "sql: pattern_58________________" {
  let pattern = "(#\\{)([^}]*)(})"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_59__N_____________" {
  let pattern = "(N)?(')[^']*(')"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_60__" {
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
test "sql: pattern_61______________" {
  let pattern = "(`)[^\\\\`]*(`)"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_62__" {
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
test "sql: pattern_63_____________" {
  let pattern = "(\")[^\"#]*(\")"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}

///|
test "sql: pattern_64__" {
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
test "sql: pattern_65____" {
  let pattern = "%\\{"
  let result = @lib.to_pattern(pattern)
  match result {
    Ok(_) => ()
    Err(e) => {
      println("Pattern: \{pattern}")
      println("Error: \{e}")
      fail("Failed to convert pattern")
    }
  }
}
