///| Auto-generated grammar module for c
///  Generated from c.tmLanguage.json

///|
/// Get the c grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new("source.c", name="c", file_types=[], patterns=patterns())
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple(
      "([A-Z_a-z][0-9A-Z_a-z]*|(?<=[])]))\\s*(?:(\\.)|(->))((?:[A-Z_a-z][0-9A-Z_a-z]*\\s*(?:\\.|->))*)\\s*([A-Z_a-z][0-9A-Z_a-z]*)(\\()",
    ),
    @lib.GrammarRule::simple("\\)"),
    @lib.GrammarRule::simple("\\."),
    @lib.GrammarRule::simple("->"),
    @lib.GrammarRule::simple("[A-Z_a-z][0-9A-Z_a-z]*"),
    @lib.GrammarRule::simple(".+"),
    @lib.GrammarRule::simple(
      "\\b(break|continue|do|else|for|goto|if|_Pragma|return|while)\\b",
    ),
    @lib.GrammarRule::simple(
      "\\b((?:int8|int16|int32|int64|uint8|uint16|uint32|uint64|int_least8|int_least16|int_least32|int_least64|uint_least8|uint_least16|uint_least32|uint_least64|int_fast8|int_fast16|int_fast32|int_fast64|uint_fast8|uint_fast16|uint_fast32|uint_fast64|intptr|uintptr|intmax|uintmax)_t)\\b",
    ),
    @lib.GrammarRule::simple(
      "\\b(noErr|kNilOptions|kInvalidID|kVariableLengthArray)\\b",
    ),
    @lib.GrammarRule::simple("\\b([0-9A-Z_a-z]+_t)\\b"),
    @lib.GrammarRule::simple(";"),
    @lib.GrammarRule::simple(","),
    @lib.GrammarRule::simple("typedef"),
    @lib.GrammarRule::simple(
      "\\b(const|extern|register|restrict|static|volatile|inline)\\b",
    ),
    @lib.GrammarRule::simple("\\bk[A-Z]\\w*\\b"),
    @lib.GrammarRule::simple("\\bg[A-Z]\\w*\\b"),
    @lib.GrammarRule::simple("\\bs[A-Z]\\w*\\b"),
    @lib.GrammarRule::simple("\\b(NULL|true|false|TRUE|FALSE)\\b"),
    @lib.GrammarRule::simple(
      "\\b(u_char|u_short|u_int|u_long|ushort|uint|u_quad_t|quad_t|qaddr_t|caddr_t|daddr_t|div_t|dev_t|fixpt_t|blkcnt_t|blksize_t|gid_t|in_addr_t|in_port_t|ino_t|key_t|mode_t|nlink_t|id_t|pid_t|off_t|segsz_t|swblk_t|uid_t|id_t|clock_t|size_t|ssize_t|time_t|useconds_t|suseconds_t)\\b",
    ),
    @lib.GrammarRule::simple(
      "\\b(pthread_(?:attr_|cond_|condattr_|mutex_|mutexattr_|once_|rwlock_|rwlockattr_||key_)t)\\b",
    ),
    @lib.GrammarRule::simple(
      "((?:(?>\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+?|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z))((#)\\s*define)\\b\\s+((?<!\\w)[A-Z_a-z]\\w*(?!\\w))(?:(\\()([^()\\\\]+)(\\)))?",
    ),
    @lib.GrammarRule::simple("(?<!\\\\)(?=\\n)"),
    @lib.GrammarRule::simple("\\*/"),
    @lib.GrammarRule::simple("\\*"),
    @lib.GrammarRule::simple("(?<=[(,])\\s*((?<!\\w)[A-Z_a-z]\\w*(?!\\w))\\s*"),
    @lib.GrammarRule::simple("\\.\\.\\."),
    @lib.GrammarRule::simple("^\\s*((#)\\s*(error|warning))\\b\\s*"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("\"|(?<!\\\\)(?=\\s*\\n)"),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple("'|(?<!\\\\)(?=\\s*\\n)"),
    @lib.GrammarRule::simple("[^\"']"),
    @lib.GrammarRule::simple("(?<!\\\\)(?=\\s*\\n)"),
    @lib.GrammarRule::simple(
      "^\\s*((#)\\s*(i(?:nclude(?:_next)?|mport)))\\b\\s*",
    ),
    @lib.GrammarRule::simple("(?=/[*/])|(?<!\\\\)(?=\\n)"),
    @lib.GrammarRule::simple("<"),
    @lib.GrammarRule::simple(">"),
    @lib.GrammarRule::simple("^\\s*((#)\\s*line)\\b"),
    @lib.GrammarRule::simple("^\\s*((#)\\s*undef)\\b"),
    @lib.GrammarRule::simple("[$A-Z_a-z][$\\w]*"),
    @lib.GrammarRule::simple("^\\s*((#)\\s*pragma)\\b"),
    @lib.GrammarRule::simple("[$A-Z_a-z][-$\\w]*"),
    @lib.GrammarRule::simple("(?!\\G)(?<=\\))"),
    @lib.GrammarRule::simple("([A-Z_a-z][0-9A-Z_a-z]*|(?<=[])]))?(\\[)(?!])"),
    @lib.GrammarRule::simple("]"),
    @lib.GrammarRule::simple("\\[\\s*]"),
    @lib.GrammarRule::simple(
      "\\\\([\"'?\\\\abefnprtv]|[0-3][0-7]{0,2}|[4-7]\\d?|x\\h{0,2}|u\\h{0,4}|U\\h{0,8})",
    ),
    @lib.GrammarRule::simple("\\{"),
    @lib.GrammarRule::simple("}|(?=\\s*#\\s*e(?:lif|lse|ndif)\\b)"),
    @lib.GrammarRule::simple("\\s*+(/\\*)"),
    @lib.GrammarRule::simple(
      "(?=\\s)(?<!else|new|return)(?<=\\w)\\s+(and|and_eq|bitand|bitor|compl|not|not_eq|or|or_eq|typeid|xor|xor_eq|alignof|alignas)((?:[A-Z_a-z][0-9A-Z_a-z]*+|::)++|(?<=operator)(?:[-!\\&*+<=>]+|\\(\\)|\\[]))\\s*(\\()",
    ),
    @lib.GrammarRule::simple(
      "(?!(?:while|for|do|if|else|switch|catch|enumerate|return|typeid|alignof|alignas|sizeof|[cr]?iterate|and|and_eq|bitand|bitor|compl|not|not_eq|or|or_eq|typeid|xor|xor_eq|alignof|alignas)\\s*\\()(?=(?:[A-Z_a-z][0-9A-Z_a-z]*+|::)++\\s*\\(|(?<=operator)(?:[-!\\&*+<=>]+|\\(\\)|\\[])\\s*\\()",
    ),
    @lib.GrammarRule::simple("(?<=\\))(?!\\w)"),
    @lib.GrammarRule::simple(
      "((?>(?:(?>(?<!\\s)\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z)))((?<!\\w)case(?!\\w))",
    ),
    @lib.GrammarRule::simple("(:)"),
    @lib.GrammarRule::simple("^(?>\\s*)(//[!/]+)"),
    @lib.GrammarRule::simple("(?<=\\n)(?<!\\\\\\n)"),
    @lib.GrammarRule::simple(
      "(?<=[!*/\\s])[@\\\\](?:callergraph|callgraph|else|endif|f\\$|f\\[|f]|hidecallergraph|hidecallgraph|hiderefby|hiderefs|hideinitializer|htmlinclude|n|nosubgrouping|private|privatesection|protected|protectedsection|public|publicsection|pure|showinitializer|showrefby|showrefs|tableofcontents|[\"-%.<=>]|::|\\||---??)\\b(?:\\{[^}]*})?",
    ),
    @lib.GrammarRule::simple("((?<=[!*/\\s])[@\\\\](?:a|em?))\\s+(\\S+)"),
    @lib.GrammarRule::simple("((?<=[!*/\\s])[@\\\\]b)\\s+(\\S+)"),
    @lib.GrammarRule::simple("((?<=[!*/\\s])[@\\\\][cp])\\s+(\\S+)"),
    @lib.GrammarRule::simple(
      "(?<=[!*/\\s])[@\\\\](?:a|anchor|[bc]|cite|copybrief|copydetail|copydoc|def|dir|dontinclude|em??|emoji|enum|example|extends|file|idlexcept|implements|include|includedoc|includelineno|latexinclude|link|memberof|namespace|p|package|ref|refitem|related|relates|relatedalso|relatesalso|verbinclude)\\b(?:\\{[^}]*})?",
    ),
    @lib.GrammarRule::simple(
      "(?<=[!*/\\s])[@\\\\](?:addindex|addtogroup|category|class|defgroup|diafile|dotfile|elseif|fn|headerfile|if|ifnot|image|ingroup|interface|line|mainpage|mscfile|name|overload|page|property|protocol|section|skip|skipline|snippet|snippetdoc|snippetlineno|struct|subpage|subsection|subsubsection|typedef|union|until|vhdlflow|weakgroup)\\b(?:\\{[^}]*})?",
    ),
    @lib.GrammarRule::simple(
      "((?<=[!*/\\s])[@\\\\]param)(?:\\s*\\[((?:,?\\s*(?:in|out)\\s*)+)])?\\s+\\b(\\w+)\\b",
    ),
    @lib.GrammarRule::simple("in|out"),
    @lib.GrammarRule::simple(
      "(?<=[!*/\\s])[@\\\\](?:arg|attention|authors??|brief|bug|copyright|date|deprecated|details|exception|invariant|li|note|par|paragraph|param|post|pre|remarks??|result|returns??|retval|sa|see|short|since|test|throw|todo|tparam|version|warning|xrefitem)\\b(?:\\{[^}]*})?",
    ),
    @lib.GrammarRule::simple(
      "(?<=[!*/\\s])[@\\\\](?:code|cond|docbookonly|dot|htmlonly|internal|latexonly|link|manonly|msc|parblock|rtfonly|secreflist|uml|verbatim|xmlonly|endcode|endcond|enddocbookonly|enddot|endhtmlonly|endinternal|endlatexonly|endlink|endmanonly|endmsc|endparblock|endrtfonly|endsecreflist|enduml|endverbatim|endxmlonly)\\b(?:\\{[^}]*})?",
    ),
    @lib.GrammarRule::simple("\\b[A-Z]+:|@[_a-z]+:"),
    @lib.GrammarRule::simple("(/\\*[!*]+(?=\\s))(.+)([!*]*\\*/)"),
    @lib.GrammarRule::simple("((?>\\s*)/\\*[!*]+(?:(?:\\n|$)|(?=\\s)))"),
    @lib.GrammarRule::simple("([!*]*\\*/)"),
    @lib.GrammarRule::simple("^/\\* =(\\s*.*?)\\s*= \\*/$\\n?"),
    @lib.GrammarRule::simple("(/\\*)"),
    @lib.GrammarRule::simple("(\\*/)"),
    @lib.GrammarRule::simple("^// =(\\s*.*?)\\s*=$\\n?"),
    @lib.GrammarRule::simple("((?:^[\\t ]+)?)(?=//)"),
    @lib.GrammarRule::simple("(?!\\G)"),
    @lib.GrammarRule::simple("(//)"),
    @lib.GrammarRule::simple("(?=\\n)"),
    @lib.GrammarRule::simple(
      "((?>(?:(?>(?<!\\s)\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z)))((?<!\\w)default(?!\\w))",
    ),
    @lib.GrammarRule::simple("^\\s*#\\s*if(n?def)?\\b.*$"),
    @lib.GrammarRule::simple("^\\s*#\\s*endif\\b"),
    @lib.GrammarRule::simple(
      "(?!(?:while|for|do|if|else|switch|catch|enumerate|return|typeid|alignof|alignas|sizeof|[cr]?iterate|and|and_eq|bitand|bitor|compl|not|not_eq|or|or_eq|typeid|xor|xor_eq|alignof|alignas)\\s*\\()((?:[A-Z_a-z][0-9A-Z_a-z]*+|::)++|(?<=operator)(?:[-!\\&*+<=>]+|\\(\\)|\\[]))\\s*(\\()",
    ),
    @lib.GrammarRule::simple("\\("),
    @lib.GrammarRule::simple("(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/))"),
    @lib.GrammarRule::simple("(/\\*)((?:[^*]|\\*++[^/])*+(\\*++/))"),
    @lib.GrammarRule::simple("\\s*+(//)"),
    @lib.GrammarRule::simple("(\\\\)\\n"),
    @lib.GrammarRule::simple(
      "((?:[A-Z_a-z]\\w*|(?<=[])]))\\s*)(?:(\\.\\*?)|(->\\*?))",
    ),
    @lib.GrammarRule::simple(
      "((?:[A-Z_a-z]\\w*|(?<=[])]))\\s*)(?:(\\.\\*?)|(->\\*?))((?:[A-Z_a-z]\\w*\\s*(?:\\.\\*?|->\\*?)\\s*)*)\\s*([A-Z_a-z]\\w*)(\\()",
    ),
    @lib.GrammarRule::simple("(\\))"),
    @lib.GrammarRule::simple(
      "(?<!\\w)\\.?\\d(?:['.0-9A-Z_a-z]|(?<=[EPep])[-+])*",
    ),
    @lib.GrammarRule::simple("(?=.)"),
    @lib.GrammarRule::simple("$"),
    @lib.GrammarRule::simple(
      "\\G(0[Xx])(\\h(?:\\h|((?<=\\h)'(?=\\h)))*)?((?<=\\h)\\.|\\.(?=\\h))(\\h(?:\\h|((?<=\\h)'(?=\\h)))*)?((?<!')([Pp])(\\+?)(-?)([0-9](?:[0-9]|(?<=\\h)'(?=\\h))*))?([FLfl](?!\\w))?$",
    ),
    @lib.GrammarRule::simple("(?<=\\h)'(?=\\h)"),
    @lib.GrammarRule::simple(
      "\\G((?=[.0-9])(?!0[BXbx]))([0-9](?:[0-9]|((?<=\\h)'(?=\\h)))*)?((?<=[0-9])\\.|\\.(?=[0-9]))([0-9](?:[0-9]|((?<=\\h)'(?=\\h)))*)?((?<!')([Ee])(\\+?)(-?)([0-9](?:[0-9]|(?<=\\h)'(?=\\h))*))?([FLfl](?!\\w))?$",
    ),
    @lib.GrammarRule::simple(
      "\\G(0[Bb])([01](?:[01]|((?<=\\h)'(?=\\h)))*)((?:(?:(?:(?:(?:[Uu]|[Uu]ll?)|[Uu]LL?)|ll?[Uu]?)|LL?[Uu]?)|[Ff])(?!\\w))?$",
    ),
    @lib.GrammarRule::simple(
      "\\G(0)((?:[0-7]|((?<=\\h)'(?=\\h)))+)((?:(?:(?:(?:(?:[Uu]|[Uu]ll?)|[Uu]LL?)|ll?[Uu]?)|LL?[Uu]?)|[Ff])(?!\\w))?$",
    ),
    @lib.GrammarRule::simple(
      "\\G(0[Xx])(\\h(?:\\h|((?<=\\h)'(?=\\h)))*)((?<!')([Pp])(\\+?)(-?)([0-9](?:[0-9]|(?<=\\h)'(?=\\h))*))?((?:(?:(?:(?:(?:[Uu]|[Uu]ll?)|[Uu]LL?)|ll?[Uu]?)|LL?[Uu]?)|[Ff])(?!\\w))?$",
    ),
    @lib.GrammarRule::simple(
      "\\G((?=[.0-9])(?!0[BXbx]))([0-9](?:[0-9]|((?<=\\h)'(?=\\h)))*)((?<!')([Ee])(\\+?)(-?)([0-9](?:[0-9]|(?<=\\h)'(?=\\h))*))?((?:(?:(?:(?:(?:[Uu]|[Uu]ll?)|[Uu]LL?)|ll?[Uu]?)|LL?[Uu]?)|[Ff])(?!\\w))?$",
    ),
    @lib.GrammarRule::simple("(?:['.0-9A-Z_a-z]|(?<=[EPep])[-+])+"),
    @lib.GrammarRule::simple("(?<![$\\w])(sizeof)(?![$\\w])"),
    @lib.GrammarRule::simple("--"),
    @lib.GrammarRule::simple("\\+\\+"),
    @lib.GrammarRule::simple("(?:[-%*+]|(?<!\\()/)="),
    @lib.GrammarRule::simple("(?:[\\&^]|<<|>>|\\|)="),
    @lib.GrammarRule::simple("<<|>>"),
    @lib.GrammarRule::simple("!=|<=|>=|==|[<>]"),
    @lib.GrammarRule::simple("&&|!|\\|\\|"),
    @lib.GrammarRule::simple("[\\&^|~]"),
    @lib.GrammarRule::simple("="),
    @lib.GrammarRule::simple("[-%*+/]"),
    @lib.GrammarRule::simple("(\\?)"),
    @lib.GrammarRule::simple("(?-im:(?<!:):(?!:))"),
    @lib.GrammarRule::simple("^\\s*(((#)\\s*pragma\\s+mark)\\s+(.*))"),
    @lib.GrammarRule::simple("\\b__([A-Z_]+)__\\b"),
    @lib.GrammarRule::simple("^\\s*((#)\\s*if(?:n?def)?)\\b"),
    @lib.GrammarRule::simple("^\\s*((#)\\s*endif)\\b"),
    @lib.GrammarRule::simple("\\G(?=.)(?!/(?:/|\\*(?!.*\\\\\\s*\\n)))"),
    @lib.GrammarRule::simple(
      "(?=//)|(?=/\\*(?!.*\\\\\\s*\\n))|(?<!\\\\)(?=\\n)",
    ),
    @lib.GrammarRule::simple("^\\s*((#)\\s*elif)\\b"),
    @lib.GrammarRule::simple("^\\s*#\\s*(e(?:lse|lif|ndif))\\b"),
    @lib.GrammarRule::simple(
      "\\bdefined\\b(?:\\s*$|(?=\\s*\\(*\\s*(?!defined\\b)[$A-Z_a-z][$\\w]*\\b\\s*\\)*\\s*(?:\\n|//|/\\*|[:?]|&&|\\|\\||\\\\\\s*\\n)))",
    ),
    @lib.GrammarRule::simple("\\bdefined\\b"),
    @lib.GrammarRule::simple("\\?"),
    @lib.GrammarRule::simple(":"),
    @lib.GrammarRule::simple(
      "\\)|(?=//)|(?=/\\*(?!.*\\\\\\s*\\n))|(?<!\\\\)(?=\\n)",
    ),
    @lib.GrammarRule::simple(
      "}|(?=\\s*#\\s*e(?:lif|lse|ndif)\\b)|(?<!\\\\)(?=\\s*\\n)",
    ),
    @lib.GrammarRule::simple(
      "(?!(?:while|for|do|if|else|switch|catch|enumerate|return|typeid|alignof|alignas|sizeof|[cr]?iterate|and|and_eq|bitand|bitor|compl|not|not_eq|or|or_eq|typeid|xor|xor_eq|alignof|alignas|asm|__asm__|auto|bool|_Bool|char|_Complex|double|enum|float|_Imaginary|int|long|short|signed|struct|typedef|union|unsigned|void)\\s*\\()(?=(?:[A-Z_a-z][0-9A-Z_a-z]*+|::)++\\s*\\(|(?<=operator)(?:[-!\\&*+<=>]+|\\(\\)|\\[])\\s*\\()",
    ),
    @lib.GrammarRule::simple("(?<=\\))(?!\\w)|(?<!\\\\)(?=\\s*\\n)"),
    @lib.GrammarRule::simple("(\\))|(?<!\\\\)(?=\\s*\\n)"),
    @lib.GrammarRule::simple(
      "^\\s*((#)\\s*if)\\b(?=\\s*\\(*\\b0+\\b\\)*\\s*(?:$|//|/\\*))",
    ),
    @lib.GrammarRule::simple("(?=//)|(?=/\\*(?!.*\\\\\\s*\\n))|(?=\\n)"),
    @lib.GrammarRule::simple("(?=^\\s*((#)\\s*e(?:lif|lse|ndif))\\b)"),
    @lib.GrammarRule::simple("\\n"),
    @lib.GrammarRule::simple("(?=^\\s*((#)\\s*e(?:lse|lif|ndif))\\b)"),
    @lib.GrammarRule::simple(
      "^\\s*((#)\\s*elif)\\b(?=\\s*\\(*\\b0+\\b\\)*\\s*(?:$|//|/\\*))",
    ),
    @lib.GrammarRule::simple(
      "^\\s*((#)\\s*if)\\b(?=\\s*\\(*\\b0*1\\b\\)*\\s*(?:$|//|/\\*))",
    ),
    @lib.GrammarRule::simple("^\\s*((#)\\s*else)\\b"),
    @lib.GrammarRule::simple("(?=^\\s*((#)\\s*endif)\\b)"),
    @lib.GrammarRule::simple(
      "^\\s*((#)\\s*elif)\\b(?=\\s*\\(*\\b0*1\\b\\)*\\s*(?:$|//|/\\*))",
    ),
    @lib.GrammarRule::simple("^\\s*((#)\\s*(else))\\b"),
    @lib.GrammarRule::simple("^\\s*((#)\\s*(elif))\\b"),
    @lib.GrammarRule::simple(
      "(?<=[0-9A-Z_a-z] |[]\\&)*>])\\s*([A-Z_a-z]\\w*)\\s*(?=(?:\\[]\\s*)?[),])",
    ),
    @lib.GrammarRule::simple(
      "((?>(?:(?>(?<!\\s)\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z)))((?<!\\w)static_assert|_Static_assert(?!\\w))((?>(?:(?>(?<!\\s)\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z)))(\\()",
    ),
    @lib.GrammarRule::simple("(,)\\s*(?=(?:L|u8?|U\\s*\")?)"),
    @lib.GrammarRule::simple("(?=\\))"),
    @lib.GrammarRule::simple(
      "(?-im:(?<!\\w)(?:unsigned|signed|double|_Bool|short|float|long|void|char|bool|int)(?!\\w))",
    ),
    @lib.GrammarRule::simple("(?-im:\\b(enum|struct|union)\\b)"),
    @lib.GrammarRule::simple("\\b(__asm__|asm)\\b\\s*((?:volatile)?)"),
    @lib.GrammarRule::simple(
      "^((?:(?>\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+?|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z))(?:\\n|$)",
    ),
    @lib.GrammarRule::simple(
      "(((?:(?>\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+?|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z))\\()",
    ),
    @lib.GrammarRule::simple("(R?)(\")"),
    @lib.GrammarRule::simple("(\")"),
    @lib.GrammarRule::simple("(\\()"),
    @lib.GrammarRule::simple(
      "\\[((?:(?>\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+?|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z))([A-Z_a-z]\\w*)((?:(?>\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+?|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z))]",
    ),
    @lib.GrammarRule::simple(
      "\\\\([\"'?\\\\abefnprtv]|[0-3]\\d{0,2}|[4-7]\\d?|x\\h{0,2}|u\\h{0,4}|U\\h{0,8})",
    ),
    @lib.GrammarRule::simple("\\\\."),
    @lib.GrammarRule::simple(
      "%(\\d+\\$)?[- #'+0]*[,:;_]?((-?\\d+)|\\*(-?\\d+\\$)?)?(\\.((-?\\d+)|\\*(-?\\d+\\$)?)?)?(hh?|ll|[Ljlqtz]|vh|vl?|hv|hl)?[%AC-GOSUXac-ginopsux]",
    ),
    @lib.GrammarRule::simple("(%)(?!\"\\s*(PRI|SCN))"),
    @lib.GrammarRule::simple(
      "((?>(?:(?>(?<!\\s)\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z)))(\\()",
    ),
    @lib.GrammarRule::simple(
      "(((?>(?:(?>(?<!\\s)\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z)))((?<!\\w)switch(?!\\w)))",
    ),
    @lib.GrammarRule::simple("(?<=}|%>|\\?\\?>)|(?=[];=>\\[])"),
    @lib.GrammarRule::simple("\\G ?"),
    @lib.GrammarRule::simple("(\\{|<%|\\?\\?<|(?=;))"),
    @lib.GrammarRule::simple("(?<=\\{|<%|\\?\\?<)"),
    @lib.GrammarRule::simple("(}|%>|\\?\\?>)"),
    @lib.GrammarRule::simple("(?<=}|%>|\\?\\?>)[\\n\\s]*"),
    @lib.GrammarRule::simple("[\\n\\s]*(?=;)"),
    @lib.GrammarRule::simple("(?<!\\.)\\.\\.\\.(?!\\.)"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "([A-Z_a-z][0-9A-Z_a-z]*|(?<=[])]))\\s*(?:(\\.)|(->))((?:[A-Z_a-z][0-9A-Z_a-z]*\\s*(?:\\.|->))*)\\s*([A-Z_a-z][0-9A-Z_a-z]*)(\\()",
    "\\)", "\\.", "->", "[A-Z_a-z][0-9A-Z_a-z]*", ".+", "\\b(break|continue|do|else|for|goto|if|_Pragma|return|while)\\b",
    "\\b((?:int8|int16|int32|int64|uint8|uint16|uint32|uint64|int_least8|int_least16|int_least32|int_least64|uint_least8|uint_least16|uint_least32|uint_least64|int_fast8|int_fast16|int_fast32|int_fast64|uint_fast8|uint_fast16|uint_fast32|uint_fast64|intptr|uintptr|intmax|uintmax)_t)\\b",
    "\\b(noErr|kNilOptions|kInvalidID|kVariableLengthArray)\\b", "\\b([0-9A-Z_a-z]+_t)\\b",
    ";", ",", "typedef", "\\b(const|extern|register|restrict|static|volatile|inline)\\b",
    "\\bk[A-Z]\\w*\\b", "\\bg[A-Z]\\w*\\b", "\\bs[A-Z]\\w*\\b", "\\b(NULL|true|false|TRUE|FALSE)\\b",
    "\\b(u_char|u_short|u_int|u_long|ushort|uint|u_quad_t|quad_t|qaddr_t|caddr_t|daddr_t|div_t|dev_t|fixpt_t|blkcnt_t|blksize_t|gid_t|in_addr_t|in_port_t|ino_t|key_t|mode_t|nlink_t|id_t|pid_t|off_t|segsz_t|swblk_t|uid_t|id_t|clock_t|size_t|ssize_t|time_t|useconds_t|suseconds_t)\\b",
    "\\b(pthread_(?:attr_|cond_|condattr_|mutex_|mutexattr_|once_|rwlock_|rwlockattr_||key_)t)\\b",
    "((?:(?>\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+?|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z))((#)\\s*define)\\b\\s+((?<!\\w)[A-Z_a-z]\\w*(?!\\w))(?:(\\()([^()\\\\]+)(\\)))?",
    "(?<!\\\\)(?=\\n)", "\\*/", "\\*", "(?<=[(,])\\s*((?<!\\w)[A-Z_a-z]\\w*(?!\\w))\\s*",
    "\\.\\.\\.", "^\\s*((#)\\s*(error|warning))\\b\\s*", "\"", "\"|(?<!\\\\)(?=\\s*\\n)",
    "'", "'|(?<!\\\\)(?=\\s*\\n)", "[^\"']", "(?<!\\\\)(?=\\s*\\n)", "^\\s*((#)\\s*(i(?:nclude(?:_next)?|mport)))\\b\\s*",
    "(?=/[*/])|(?<!\\\\)(?=\\n)", "<", ">", "^\\s*((#)\\s*line)\\b", "^\\s*((#)\\s*undef)\\b",
    "[$A-Z_a-z][$\\w]*", "^\\s*((#)\\s*pragma)\\b", "[$A-Z_a-z][-$\\w]*", "(?!\\G)(?<=\\))",
    "([A-Z_a-z][0-9A-Z_a-z]*|(?<=[])]))?(\\[)(?!])", "]", "\\[\\s*]", "\\\\([\"'?\\\\abefnprtv]|[0-3][0-7]{0,2}|[4-7]\\d?|x\\h{0,2}|u\\h{0,4}|U\\h{0,8})",
    "\\{", "}|(?=\\s*#\\s*e(?:lif|lse|ndif)\\b)", "\\s*+(/\\*)", "(?=\\s)(?<!else|new|return)(?<=\\w)\\s+(and|and_eq|bitand|bitor|compl|not|not_eq|or|or_eq|typeid|xor|xor_eq|alignof|alignas)((?:[A-Z_a-z][0-9A-Z_a-z]*+|::)++|(?<=operator)(?:[-!\\&*+<=>]+|\\(\\)|\\[]))\\s*(\\()",
    "(?!(?:while|for|do|if|else|switch|catch|enumerate|return|typeid|alignof|alignas|sizeof|[cr]?iterate|and|and_eq|bitand|bitor|compl|not|not_eq|or|or_eq|typeid|xor|xor_eq|alignof|alignas)\\s*\\()(?=(?:[A-Z_a-z][0-9A-Z_a-z]*+|::)++\\s*\\(|(?<=operator)(?:[-!\\&*+<=>]+|\\(\\)|\\[])\\s*\\()",
    "(?<=\\))(?!\\w)", "((?>(?:(?>(?<!\\s)\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z)))((?<!\\w)case(?!\\w))",
    "(:)", "^(?>\\s*)(//[!/]+)", "(?<=\\n)(?<!\\\\\\n)", "(?<=[!*/\\s])[@\\\\](?:callergraph|callgraph|else|endif|f\\$|f\\[|f]|hidecallergraph|hidecallgraph|hiderefby|hiderefs|hideinitializer|htmlinclude|n|nosubgrouping|private|privatesection|protected|protectedsection|public|publicsection|pure|showinitializer|showrefby|showrefs|tableofcontents|[\"-%.<=>]|::|\\||---??)\\b(?:\\{[^}]*})?",
    "((?<=[!*/\\s])[@\\\\](?:a|em?))\\s+(\\S+)", "((?<=[!*/\\s])[@\\\\]b)\\s+(\\S+)",
    "((?<=[!*/\\s])[@\\\\][cp])\\s+(\\S+)", "(?<=[!*/\\s])[@\\\\](?:a|anchor|[bc]|cite|copybrief|copydetail|copydoc|def|dir|dontinclude|em??|emoji|enum|example|extends|file|idlexcept|implements|include|includedoc|includelineno|latexinclude|link|memberof|namespace|p|package|ref|refitem|related|relates|relatedalso|relatesalso|verbinclude)\\b(?:\\{[^}]*})?",
    "(?<=[!*/\\s])[@\\\\](?:addindex|addtogroup|category|class|defgroup|diafile|dotfile|elseif|fn|headerfile|if|ifnot|image|ingroup|interface|line|mainpage|mscfile|name|overload|page|property|protocol|section|skip|skipline|snippet|snippetdoc|snippetlineno|struct|subpage|subsection|subsubsection|typedef|union|until|vhdlflow|weakgroup)\\b(?:\\{[^}]*})?",
    "((?<=[!*/\\s])[@\\\\]param)(?:\\s*\\[((?:,?\\s*(?:in|out)\\s*)+)])?\\s+\\b(\\w+)\\b",
    "in|out", "(?<=[!*/\\s])[@\\\\](?:arg|attention|authors??|brief|bug|copyright|date|deprecated|details|exception|invariant|li|note|par|paragraph|param|post|pre|remarks??|result|returns??|retval|sa|see|short|since|test|throw|todo|tparam|version|warning|xrefitem)\\b(?:\\{[^}]*})?",
    "(?<=[!*/\\s])[@\\\\](?:code|cond|docbookonly|dot|htmlonly|internal|latexonly|link|manonly|msc|parblock|rtfonly|secreflist|uml|verbatim|xmlonly|endcode|endcond|enddocbookonly|enddot|endhtmlonly|endinternal|endlatexonly|endlink|endmanonly|endmsc|endparblock|endrtfonly|endsecreflist|enduml|endverbatim|endxmlonly)\\b(?:\\{[^}]*})?",
    "\\b[A-Z]+:|@[_a-z]+:", "(/\\*[!*]+(?=\\s))(.+)([!*]*\\*/)", "((?>\\s*)/\\*[!*]+(?:(?:\\n|$)|(?=\\s)))",
    "([!*]*\\*/)", "^/\\* =(\\s*.*?)\\s*= \\*/$\\n?", "(/\\*)", "(\\*/)", "^// =(\\s*.*?)\\s*=$\\n?",
    "((?:^[\\t ]+)?)(?=//)", "(?!\\G)", "(//)", "(?=\\n)", "((?>(?:(?>(?<!\\s)\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z)))((?<!\\w)default(?!\\w))",
    "^\\s*#\\s*if(n?def)?\\b.*$", "^\\s*#\\s*endif\\b", "(?!(?:while|for|do|if|else|switch|catch|enumerate|return|typeid|alignof|alignas|sizeof|[cr]?iterate|and|and_eq|bitand|bitor|compl|not|not_eq|or|or_eq|typeid|xor|xor_eq|alignof|alignas)\\s*\\()((?:[A-Z_a-z][0-9A-Z_a-z]*+|::)++|(?<=operator)(?:[-!\\&*+<=>]+|\\(\\)|\\[]))\\s*(\\()",
    "\\(", "(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/))", "(/\\*)((?:[^*]|\\*++[^/])*+(\\*++/))",
    "\\s*+(//)", "(\\\\)\\n", "((?:[A-Z_a-z]\\w*|(?<=[])]))\\s*)(?:(\\.\\*?)|(->\\*?))",
    "((?:[A-Z_a-z]\\w*|(?<=[])]))\\s*)(?:(\\.\\*?)|(->\\*?))((?:[A-Z_a-z]\\w*\\s*(?:\\.\\*?|->\\*?)\\s*)*)\\s*([A-Z_a-z]\\w*)(\\()",
    "(\\))", "(?<!\\w)\\.?\\d(?:['.0-9A-Z_a-z]|(?<=[EPep])[-+])*", "(?=.)", "$",
    "\\G(0[Xx])(\\h(?:\\h|((?<=\\h)'(?=\\h)))*)?((?<=\\h)\\.|\\.(?=\\h))(\\h(?:\\h|((?<=\\h)'(?=\\h)))*)?((?<!')([Pp])(\\+?)(-?)([0-9](?:[0-9]|(?<=\\h)'(?=\\h))*))?([FLfl](?!\\w))?$",
    "(?<=\\h)'(?=\\h)", "\\G((?=[.0-9])(?!0[BXbx]))([0-9](?:[0-9]|((?<=\\h)'(?=\\h)))*)?((?<=[0-9])\\.|\\.(?=[0-9]))([0-9](?:[0-9]|((?<=\\h)'(?=\\h)))*)?((?<!')([Ee])(\\+?)(-?)([0-9](?:[0-9]|(?<=\\h)'(?=\\h))*))?([FLfl](?!\\w))?$",
    "\\G(0[Bb])([01](?:[01]|((?<=\\h)'(?=\\h)))*)((?:(?:(?:(?:(?:[Uu]|[Uu]ll?)|[Uu]LL?)|ll?[Uu]?)|LL?[Uu]?)|[Ff])(?!\\w))?$",
    "\\G(0)((?:[0-7]|((?<=\\h)'(?=\\h)))+)((?:(?:(?:(?:(?:[Uu]|[Uu]ll?)|[Uu]LL?)|ll?[Uu]?)|LL?[Uu]?)|[Ff])(?!\\w))?$",
    "\\G(0[Xx])(\\h(?:\\h|((?<=\\h)'(?=\\h)))*)((?<!')([Pp])(\\+?)(-?)([0-9](?:[0-9]|(?<=\\h)'(?=\\h))*))?((?:(?:(?:(?:(?:[Uu]|[Uu]ll?)|[Uu]LL?)|ll?[Uu]?)|LL?[Uu]?)|[Ff])(?!\\w))?$",
    "\\G((?=[.0-9])(?!0[BXbx]))([0-9](?:[0-9]|((?<=\\h)'(?=\\h)))*)((?<!')([Ee])(\\+?)(-?)([0-9](?:[0-9]|(?<=\\h)'(?=\\h))*))?((?:(?:(?:(?:(?:[Uu]|[Uu]ll?)|[Uu]LL?)|ll?[Uu]?)|LL?[Uu]?)|[Ff])(?!\\w))?$",
    "(?:['.0-9A-Z_a-z]|(?<=[EPep])[-+])+", "(?<![$\\w])(sizeof)(?![$\\w])", "--",
    "\\+\\+", "(?:[-%*+]|(?<!\\()/)=", "(?:[\\&^]|<<|>>|\\|)=", "<<|>>", "!=|<=|>=|==|[<>]",
    "&&|!|\\|\\|", "[\\&^|~]", "=", "[-%*+/]", "(\\?)", "(?-im:(?<!:):(?!:))", "^\\s*(((#)\\s*pragma\\s+mark)\\s+(.*))",
    "\\b__([A-Z_]+)__\\b", "^\\s*((#)\\s*if(?:n?def)?)\\b", "^\\s*((#)\\s*endif)\\b",
    "\\G(?=.)(?!/(?:/|\\*(?!.*\\\\\\s*\\n)))", "(?=//)|(?=/\\*(?!.*\\\\\\s*\\n))|(?<!\\\\)(?=\\n)",
    "^\\s*((#)\\s*elif)\\b", "^\\s*#\\s*(e(?:lse|lif|ndif))\\b", "\\bdefined\\b(?:\\s*$|(?=\\s*\\(*\\s*(?!defined\\b)[$A-Z_a-z][$\\w]*\\b\\s*\\)*\\s*(?:\\n|//|/\\*|[:?]|&&|\\|\\||\\\\\\s*\\n)))",
    "\\bdefined\\b", "\\?", ":", "\\)|(?=//)|(?=/\\*(?!.*\\\\\\s*\\n))|(?<!\\\\)(?=\\n)",
    "}|(?=\\s*#\\s*e(?:lif|lse|ndif)\\b)|(?<!\\\\)(?=\\s*\\n)", "(?!(?:while|for|do|if|else|switch|catch|enumerate|return|typeid|alignof|alignas|sizeof|[cr]?iterate|and|and_eq|bitand|bitor|compl|not|not_eq|or|or_eq|typeid|xor|xor_eq|alignof|alignas|asm|__asm__|auto|bool|_Bool|char|_Complex|double|enum|float|_Imaginary|int|long|short|signed|struct|typedef|union|unsigned|void)\\s*\\()(?=(?:[A-Z_a-z][0-9A-Z_a-z]*+|::)++\\s*\\(|(?<=operator)(?:[-!\\&*+<=>]+|\\(\\)|\\[])\\s*\\()",
    "(?<=\\))(?!\\w)|(?<!\\\\)(?=\\s*\\n)", "(\\))|(?<!\\\\)(?=\\s*\\n)", "^\\s*((#)\\s*if)\\b(?=\\s*\\(*\\b0+\\b\\)*\\s*(?:$|//|/\\*))",
    "(?=//)|(?=/\\*(?!.*\\\\\\s*\\n))|(?=\\n)", "(?=^\\s*((#)\\s*e(?:lif|lse|ndif))\\b)",
    "\\n", "(?=^\\s*((#)\\s*e(?:lse|lif|ndif))\\b)", "^\\s*((#)\\s*elif)\\b(?=\\s*\\(*\\b0+\\b\\)*\\s*(?:$|//|/\\*))",
    "^\\s*((#)\\s*if)\\b(?=\\s*\\(*\\b0*1\\b\\)*\\s*(?:$|//|/\\*))", "^\\s*((#)\\s*else)\\b",
    "(?=^\\s*((#)\\s*endif)\\b)", "^\\s*((#)\\s*elif)\\b(?=\\s*\\(*\\b0*1\\b\\)*\\s*(?:$|//|/\\*))",
    "^\\s*((#)\\s*(else))\\b", "^\\s*((#)\\s*(elif))\\b", "(?<=[0-9A-Z_a-z] |[]\\&)*>])\\s*([A-Z_a-z]\\w*)\\s*(?=(?:\\[]\\s*)?[),])",
    "((?>(?:(?>(?<!\\s)\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z)))((?<!\\w)static_assert|_Static_assert(?!\\w))((?>(?:(?>(?<!\\s)\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z)))(\\()",
    "(,)\\s*(?=(?:L|u8?|U\\s*\")?)", "(?=\\))", "(?-im:(?<!\\w)(?:unsigned|signed|double|_Bool|short|float|long|void|char|bool|int)(?!\\w))",
    "(?-im:\\b(enum|struct|union)\\b)", "\\b(__asm__|asm)\\b\\s*((?:volatile)?)",
    "^((?:(?>\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+?|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z))(?:\\n|$)",
    "(((?:(?>\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+?|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z))\\()",
    "(R?)(\")", "(\")", "(\\()", "\\[((?:(?>\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+?|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z))([A-Z_a-z]\\w*)((?:(?>\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+?|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z))]",
    "\\\\([\"'?\\\\abefnprtv]|[0-3]\\d{0,2}|[4-7]\\d?|x\\h{0,2}|u\\h{0,4}|U\\h{0,8})",
    "\\\\.", "%(\\d+\\$)?[- #'+0]*[,:;_]?((-?\\d+)|\\*(-?\\d+\\$)?)?(\\.((-?\\d+)|\\*(-?\\d+\\$)?)?)?(hh?|ll|[Ljlqtz]|vh|vl?|hv|hl)?[%AC-GOSUXac-ginopsux]",
    "(%)(?!\"\\s*(PRI|SCN))", "((?>(?:(?>(?<!\\s)\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z)))(\\()",
    "(((?>(?:(?>(?<!\\s)\\s+)|(/\\*)((?>(?:[^*]|(?>\\*+)[^/])*)((?>\\*+)/)))+|(?:(?:(?:(?:\\b|(?<=\\W))|(?=\\W))|\\A)|\\Z)))((?<!\\w)switch(?!\\w)))",
    "(?<=}|%>|\\?\\?>)|(?=[];=>\\[])", "\\G ?", "(\\{|<%|\\?\\?<|(?=;))", "(?<=\\{|<%|\\?\\?<)",
    "(}|%>|\\?\\?>)", "(?<=}|%>|\\?\\?>)[\\n\\s]*", "[\\n\\s]*(?=;)", "(?<!\\.)\\.\\.\\.(?!\\.)",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  171
}
