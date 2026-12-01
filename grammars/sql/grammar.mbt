///| Auto-generated grammar module for sql
///  Generated from sql.tmLanguage.json

///|
/// Get the sql grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.sql",
    name="sql",
    file_types=[],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("((?<!@)@)\\b(\\w+)\\b"),
    @lib.GrammarRule::simple("(\\[)[^]]*(])"),
    @lib.GrammarRule::simple(
      "(?i:^\\s*(create(?:\\s+or\\s+replace)?)\\s+(aggregate|conversion|database|domain|function|group|(unique\\s+)?index|language|operator class|operator|rule|schema|sequence|table|tablespace|trigger|type|user|view)\\s+)([\"'`]?)(\\w+)\\4",
    ),
    @lib.GrammarRule::simple(
      "(?i:^\\s*(drop)\\s+(aggregate|conversion|database|domain|function|group|index|language|operator class|operator|rule|schema|sequence|table|tablespace|trigger|type|user|view))",
    ),
    @lib.GrammarRule::simple(
      "(?i:\\s*(drop)\\s+(table)\\s+(\\w+)(\\s+cascade)?\\b)",
    ),
    @lib.GrammarRule::simple(
      "(?i:^\\s*(alter)\\s+(aggregate|conversion|database|domain|function|group|index|language|operator class|operator|proc(edure)?|rule|schema|sequence|table|tablespace|trigger|type|user|view)\\s+)",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(bigint|bigserial|bit|boolean|box|bytea|cidr|circle|date|double\\sprecision|inet|int|integer|line|lseg|macaddr|money|oid|path|point|polygon|real|serial|smallint|sysdate|text)\\b|\\b(bit\\svarying|character\\s(?:varying)?|tinyint|var\\schar|float|interval)\\((\\d+)\\)|\\b(char|number|varchar\\d?)\\b(?:\\((\\d+)\\))?|\\b(numeric|decimal)\\b(?:\\((\\d+),(\\d+)\\))?|\\b(times?)\\b(?:\\((\\d+)\\))?(\\swith(?:out)?\\stime\\szone\\b)?|\\b(timestamp)(s|tz)?\\b(?:\\((\\d+)\\))?(\\s(with(?:|out))\\stime\\szone\\b)?",
    ),
    @lib.GrammarRule::simple(
      "(?i:\\b((?:primary|foreign)\\s+key|references|on\\s+(delete|update)(\\s+cascade)?|nocheck|check|constraint|collate|default)\\b)",
    ),
    @lib.GrammarRule::simple("\\b\\d+\\b"),
    @lib.GrammarRule::simple(
      "(?i:\\b(select(\\s+(all|distinct))?|insert\\s+(ignore\\s+)?into|update|delete|from|set|where|group\\s+by|or|like|and|union(\\s+all)?|having|order\\s+by|limit|cross\\s+join|join|straight_join|(inner|(left|right|full)(\\s+outer)?)\\s+join|natural(\\s+(inner|(left|right|full)(\\s+outer)?))?\\s+join)\\b)",
    ),
    @lib.GrammarRule::simple("(?i:\\b(on|off|((is\\s+)?not\\s+)?null)\\b)"),
    @lib.GrammarRule::simple("(?i:\\bvalues\\b)"),
    @lib.GrammarRule::simple(
      "(?i:\\b(begin(\\s+work)?|start\\s+transaction|commit(\\s+work)?|rollback(\\s+work)?)\\b)",
    ),
    @lib.GrammarRule::simple(
      "(?i:\\b(grant(\\swith\\sgrant\\soption)?|revoke)\\b)",
    ),
    @lib.GrammarRule::simple("(?i:\\bin\\b)"),
    @lib.GrammarRule::simple(
      "(?i:^\\s*(comment\\s+on\\s+(table|column|aggregate|constraint|database|domain|function|index|operator|rule|schema|sequence|trigger|type|view))\\s+)",
    ),
    @lib.GrammarRule::simple("(?i)\\bAS\\b"),
    @lib.GrammarRule::simple("(?i)\\b(DESC|ASC)\\b"),
    @lib.GrammarRule::simple("\\*"),
    @lib.GrammarRule::simple("[!<>]?=|<>|[<>]"),
    @lib.GrammarRule::simple("[-+/]"),
    @lib.GrammarRule::simple("\\|\\|"),
    @lib.GrammarRule::simple(
      "(?i)\\b(approx_count_distinct|approx_percentile_cont|approx_percentile_disc|avg|checksum_agg|count|count_big|group|grouping|grouping_id|max|min|sum|stdevp??|varp??)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(cume_dist|first_value|lag|last_value|lead|percent_rank|percentile_cont|percentile_disc)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b((?:bit_coun|get_bi|left_shif|right_shif|set_bi)t)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(cast|convert|parse|try_cast|try_convert|try_parse)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(collationproperty|tertiary_weights)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(asymkey_id|asymkeyproperty|certproperty|cert_id|crypt_gen_random|decryptbyasymkey|decryptbycert|decryptbykey|decryptbykeyautoasymkey|decryptbykeyautocert|decryptbypassphrase|encryptbyasymkey|encryptbycert|encryptbykey|encryptbypassphrase|hashbytes|is_objectsigned|key_guid|key_id|key_name|signbyasymkey|signbycert|symkeyproperty|verifysignedbycert|verifysignedbyasymkey)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple("(?i)\\b(cursor_status)\\b\\s*\\("),
    @lib.GrammarRule::simple(
      "(?i)\\b(sysdatetime|sysdatetimeoffset|sysutcdatetime|current_time(stamp)?|getdate|getutcdate|datename|datepart|day|month|year|datefromparts|datetime2fromparts|datetimefromparts|datetimeoffsetfromparts|smalldatetimefromparts|timefromparts|datediff|dateadd|datetrunc|eomonth|switchoffset|todatetimeoffset|isdate|date_bucket)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(datalength|ident_current|ident_incr|ident_seed|identity|sql_variant_property)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple("(?i)\\b(coalesce|nullif)\\b\\s*\\("),
    @lib.GrammarRule::simple(
      "(?<!@)@@(?i)\\b(cursor_rows|connections|cpu_busy|datefirst|dbts|error|fetch_status|identity|idle|io_busy|langid|language|lock_timeout|max_connections|max_precision|nestlevel|options|packet_errors|pack_received|pack_sent|procid|remserver|rowcount|servername|servicename|spid|textsize|timeticks|total_errors|total_read|total_write|trancount|version)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(json|isjson|json_object|json_array|json_value|json_query|json_modify|json_path_exists)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple("(?i)\\b(choose|iif|greatest|least)\\b\\s*\\("),
    @lib.GrammarRule::simple(
      "(?i)\\b(abs|acos|asin|atan|atn2|ceiling|cos|cot|degrees|exp|floor|log|log10|pi|power|radians|rand|round|sign|sin|sqrt|square|tan)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(rank|dense_rank|ntile|row_number)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(generate_series|opendatasource|openjson|openrowset|openquery|openxml|predict|string_split)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(certencoded|certprivatekey|current_user|database_principal_id|has_perms_by_name|is_member|is_rolemember|is_srvrolemember|original_login|permissions|pwdcompare|pwdencrypt|schema_id|schema_name|session_user|suser_id|suser_sid|suser_sname|system_user|suser_name|user_id|user_name)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(ascii|char|charindex|concat|difference|format|left|len|lower|ltrim|nchar|nodes|patindex|quotename|replace|replicate|reverse|right|rtrim|soundex|space|str|string_agg|string_escape|string_split|stuff|substring|translate|trim|unicode|upper)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple(
      "(?i)\\b(binary_checksum|checksum|compress|connectionproperty|context_info|current_request_id|current_transaction_id|decompress|error_line|error_message|error_number|error_procedure|error_severity|error_state|formatmessage|get_filestream_transaction_context|getansinull|host_id|host_name|isnull|isnumeric|min_active_rowversion|newid|newsequentialid|rowcount_big|session_context|session_id|xact_state)\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple("(?i)\\b(patindex|textptr|textvalid)\\b\\s*\\("),
    @lib.GrammarRule::simple(
      "(?i)\\b(vector_(?:distance|norm|normalize))\\b\\s*\\(",
    ),
    @lib.GrammarRule::simple("(\\w+?)\\.(\\w+)"),
    @lib.GrammarRule::simple("(\\()(\\))"),
    @lib.GrammarRule::simple("/\\*"),
    @lib.GrammarRule::simple("\\*/"),
    @lib.GrammarRule::simple("(^[\\t ]+)?(?=--)"),
    @lib.GrammarRule::simple("(?!\\G)"),
    @lib.GrammarRule::simple("--"),
    @lib.GrammarRule::simple("\\n"),
    @lib.GrammarRule::simple("(^[\\t ]+)?(?=#)"),
    @lib.GrammarRule::simple("/(?=\\S.*/)"),
    @lib.GrammarRule::simple("/"),
    @lib.GrammarRule::simple("\\\\/"),
    @lib.GrammarRule::simple("%r\\{"),
    @lib.GrammarRule::simple("}"),
    @lib.GrammarRule::simple("\\\\."),
    @lib.GrammarRule::simple("(#\\{)([^}]*)(})"),
    @lib.GrammarRule::simple("(N)?(')[^']*(')"),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple("(`)[^\\\\`]*(`)"),
    @lib.GrammarRule::simple("`"),
    @lib.GrammarRule::simple("(\")[^\"#]*(\")"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("%\\{"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "((?<!@)@)\\b(\\w+)\\b", "(\\[)[^]]*(])", "(?i:^\\s*(create(?:\\s+or\\s+replace)?)\\s+(aggregate|conversion|database|domain|function|group|(unique\\s+)?index|language|operator class|operator|rule|schema|sequence|table|tablespace|trigger|type|user|view)\\s+)([\"'`]?)(\\w+)\\4",
    "(?i:^\\s*(drop)\\s+(aggregate|conversion|database|domain|function|group|index|language|operator class|operator|rule|schema|sequence|table|tablespace|trigger|type|user|view))",
    "(?i:\\s*(drop)\\s+(table)\\s+(\\w+)(\\s+cascade)?\\b)", "(?i:^\\s*(alter)\\s+(aggregate|conversion|database|domain|function|group|index|language|operator class|operator|proc(edure)?|rule|schema|sequence|table|tablespace|trigger|type|user|view)\\s+)",
    "(?i)\\b(bigint|bigserial|bit|boolean|box|bytea|cidr|circle|date|double\\sprecision|inet|int|integer|line|lseg|macaddr|money|oid|path|point|polygon|real|serial|smallint|sysdate|text)\\b|\\b(bit\\svarying|character\\s(?:varying)?|tinyint|var\\schar|float|interval)\\((\\d+)\\)|\\b(char|number|varchar\\d?)\\b(?:\\((\\d+)\\))?|\\b(numeric|decimal)\\b(?:\\((\\d+),(\\d+)\\))?|\\b(times?)\\b(?:\\((\\d+)\\))?(\\swith(?:out)?\\stime\\szone\\b)?|\\b(timestamp)(s|tz)?\\b(?:\\((\\d+)\\))?(\\s(with(?:|out))\\stime\\szone\\b)?",
    "(?i:\\b((?:primary|foreign)\\s+key|references|on\\s+(delete|update)(\\s+cascade)?|nocheck|check|constraint|collate|default)\\b)",
    "\\b\\d+\\b", "(?i:\\b(select(\\s+(all|distinct))?|insert\\s+(ignore\\s+)?into|update|delete|from|set|where|group\\s+by|or|like|and|union(\\s+all)?|having|order\\s+by|limit|cross\\s+join|join|straight_join|(inner|(left|right|full)(\\s+outer)?)\\s+join|natural(\\s+(inner|(left|right|full)(\\s+outer)?))?\\s+join)\\b)",
    "(?i:\\b(on|off|((is\\s+)?not\\s+)?null)\\b)", "(?i:\\bvalues\\b)", "(?i:\\b(begin(\\s+work)?|start\\s+transaction|commit(\\s+work)?|rollback(\\s+work)?)\\b)",
    "(?i:\\b(grant(\\swith\\sgrant\\soption)?|revoke)\\b)", "(?i:\\bin\\b)", "(?i:^\\s*(comment\\s+on\\s+(table|column|aggregate|constraint|database|domain|function|index|operator|rule|schema|sequence|trigger|type|view))\\s+)",
    "(?i)\\bAS\\b", "(?i)\\b(DESC|ASC)\\b", "\\*", "[!<>]?=|<>|[<>]", "[-+/]", "\\|\\|",
    "(?i)\\b(approx_count_distinct|approx_percentile_cont|approx_percentile_disc|avg|checksum_agg|count|count_big|group|grouping|grouping_id|max|min|sum|stdevp??|varp??)\\b\\s*\\(",
    "(?i)\\b(cume_dist|first_value|lag|last_value|lead|percent_rank|percentile_cont|percentile_disc)\\b\\s*\\(",
    "(?i)\\b((?:bit_coun|get_bi|left_shif|right_shif|set_bi)t)\\b\\s*\\(", "(?i)\\b(cast|convert|parse|try_cast|try_convert|try_parse)\\b\\s*\\(",
    "(?i)\\b(collationproperty|tertiary_weights)\\b\\s*\\(", "(?i)\\b(asymkey_id|asymkeyproperty|certproperty|cert_id|crypt_gen_random|decryptbyasymkey|decryptbycert|decryptbykey|decryptbykeyautoasymkey|decryptbykeyautocert|decryptbypassphrase|encryptbyasymkey|encryptbycert|encryptbykey|encryptbypassphrase|hashbytes|is_objectsigned|key_guid|key_id|key_name|signbyasymkey|signbycert|symkeyproperty|verifysignedbycert|verifysignedbyasymkey)\\b\\s*\\(",
    "(?i)\\b(cursor_status)\\b\\s*\\(", "(?i)\\b(sysdatetime|sysdatetimeoffset|sysutcdatetime|current_time(stamp)?|getdate|getutcdate|datename|datepart|day|month|year|datefromparts|datetime2fromparts|datetimefromparts|datetimeoffsetfromparts|smalldatetimefromparts|timefromparts|datediff|dateadd|datetrunc|eomonth|switchoffset|todatetimeoffset|isdate|date_bucket)\\b\\s*\\(",
    "(?i)\\b(datalength|ident_current|ident_incr|ident_seed|identity|sql_variant_property)\\b\\s*\\(",
    "(?i)\\b(coalesce|nullif)\\b\\s*\\(", "(?<!@)@@(?i)\\b(cursor_rows|connections|cpu_busy|datefirst|dbts|error|fetch_status|identity|idle|io_busy|langid|language|lock_timeout|max_connections|max_precision|nestlevel|options|packet_errors|pack_received|pack_sent|procid|remserver|rowcount|servername|servicename|spid|textsize|timeticks|total_errors|total_read|total_write|trancount|version)\\b\\s*\\(",
    "(?i)\\b(json|isjson|json_object|json_array|json_value|json_query|json_modify|json_path_exists)\\b\\s*\\(",
    "(?i)\\b(choose|iif|greatest|least)\\b\\s*\\(", "(?i)\\b(abs|acos|asin|atan|atn2|ceiling|cos|cot|degrees|exp|floor|log|log10|pi|power|radians|rand|round|sign|sin|sqrt|square|tan)\\b\\s*\\(",
    "(?i)\\b(rank|dense_rank|ntile|row_number)\\b\\s*\\(", "(?i)\\b(generate_series|opendatasource|openjson|openrowset|openquery|openxml|predict|string_split)\\b\\s*\\(",
    "(?i)\\b(certencoded|certprivatekey|current_user|database_principal_id|has_perms_by_name|is_member|is_rolemember|is_srvrolemember|original_login|permissions|pwdcompare|pwdencrypt|schema_id|schema_name|session_user|suser_id|suser_sid|suser_sname|system_user|suser_name|user_id|user_name)\\b\\s*\\(",
    "(?i)\\b(ascii|char|charindex|concat|difference|format|left|len|lower|ltrim|nchar|nodes|patindex|quotename|replace|replicate|reverse|right|rtrim|soundex|space|str|string_agg|string_escape|string_split|stuff|substring|translate|trim|unicode|upper)\\b\\s*\\(",
    "(?i)\\b(binary_checksum|checksum|compress|connectionproperty|context_info|current_request_id|current_transaction_id|decompress|error_line|error_message|error_number|error_procedure|error_severity|error_state|formatmessage|get_filestream_transaction_context|getansinull|host_id|host_name|isnull|isnumeric|min_active_rowversion|newid|newsequentialid|rowcount_big|session_context|session_id|xact_state)\\b\\s*\\(",
    "(?i)\\b(patindex|textptr|textvalid)\\b\\s*\\(", "(?i)\\b(vector_(?:distance|norm|normalize))\\b\\s*\\(",
    "(\\w+?)\\.(\\w+)", "(\\()(\\))", "/\\*", "\\*/", "(^[\\t ]+)?(?=--)", "(?!\\G)",
    "--", "\\n", "(^[\\t ]+)?(?=#)", "/(?=\\S.*/)", "/", "\\\\/", "%r\\{", "}", "\\\\.",
    "(#\\{)([^}]*)(})", "(N)?(')[^']*(')", "'", "(`)[^\\\\`]*(`)", "`", "(\")[^\"#]*(\")",
    "\"", "%\\{",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  66
}
