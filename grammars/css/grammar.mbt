///| Auto-generated grammar module for css
///  Generated from css.tmLanguage.json

///|
/// Get the css grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "source.css",
    name="css",
    file_types=[],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("\\A\\uFEFF?(?i:(?=\\s*@charset\\b))"),
    @lib.GrammarRule::simple(";|(?=$)"),
    @lib.GrammarRule::simple(
      "\\G((?!@charset)@\\w+)|\\G(\\s+)|(@charset\\S[^;]*)|(?<=@charset)( {2,}|\\t+)|(?<=@charset )([^\";]+)|(\"[^\"]+)$|(?<=\")([^;]+)",
    ),
    @lib.GrammarRule::simple("((@)charset)(?=\\s)"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("\"|$"),
    @lib.GrammarRule::simple("(?:\\G|^)(?=[^\"]+$)"),
    @lib.GrammarRule::simple("$"),
    @lib.GrammarRule::simple("(?i)((@)import)(?:\\s+|$|(?=[\"']|/\\*))"),
    @lib.GrammarRule::simple(";"),
    @lib.GrammarRule::simple("\\G\\s*(?=/\\*)"),
    @lib.GrammarRule::simple("(?<=\\*/)\\s*"),
    @lib.GrammarRule::simple("(?i)((@)font-face)(?=\\s*|\\{|/\\*|$)"),
    @lib.GrammarRule::simple("(?!\\G)"),
    @lib.GrammarRule::simple("(?i)(@)page(?=[:{\\s]|/\\*|$)"),
    @lib.GrammarRule::simple("(?=\\s*($|[:;{]))"),
    @lib.GrammarRule::simple("(?i)(?=@media([(\\s]|/\\*|$))"),
    @lib.GrammarRule::simple("(?<=})(?!\\G)"),
    @lib.GrammarRule::simple("(?i)\\G(@)media"),
    @lib.GrammarRule::simple("(?=\\s*[;{])"),
    @lib.GrammarRule::simple("\\{"),
    @lib.GrammarRule::simple("}"),
    @lib.GrammarRule::simple("(?i)(?=@counter-style([\"';{\\s]|/\\*|$))"),
    @lib.GrammarRule::simple("(?i)\\G(@)counter-style"),
    @lib.GrammarRule::simple("(?=\\s*\\{)"),
    @lib.GrammarRule::simple(
      "[-A-Z_a-z[^\\x00-\\x7F]](?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*",
    ),
    @lib.GrammarRule::simple("(?i)(?=@document([\"';{\\s]|/\\*|$))"),
    @lib.GrammarRule::simple("(?i)\\G(@)document"),
    @lib.GrammarRule::simple("(?i)(?<![-\\w])(url-prefix|domain|regexp)(\\()"),
    @lib.GrammarRule::simple("\\)"),
    @lib.GrammarRule::simple("[^\"')\\s]+"),
    @lib.GrammarRule::simple(
      "(?i)(?=@(?:-(?:webkit|moz|o|ms)-)?keyframes([\"';{\\s]|/\\*|$))",
    ),
    @lib.GrammarRule::simple("(?i)\\G(@)(?:-(?:webkit|moz|o|ms)-)?keyframes"),
    @lib.GrammarRule::simple(
      "(?i)(?<![-\\w])(from|to)(?![-\\w])|([-+]?(?:\\d+(?:\\.\\d+)?|\\.\\d+)%)",
    ),
    @lib.GrammarRule::simple("(?i)(?=@supports([(\\s]|/\\*|$))"),
    @lib.GrammarRule::simple("(?<=})(?!\\G)|(?=;)"),
    @lib.GrammarRule::simple("(?i)\\G(@)supports"),
    @lib.GrammarRule::simple(
      "(?i)((@)(-(ms|o)-)?viewport)(?=[\"';{\\s]|/\\*|$)",
    ),
    @lib.GrammarRule::simple("(?=\\s*[;@{])"),
    @lib.GrammarRule::simple(
      "(?i)((@)font-feature-values)(?=[\"';{\\s]|/\\*|$)\\s*",
    ),
    @lib.GrammarRule::simple("(?i)((@)namespace)(?=[\"';\\s]|/\\*|$)"),
    @lib.GrammarRule::simple(";|(?=[@{])"),
    @lib.GrammarRule::simple(
      "(?i)(?:\\G|^|(?<=\\s))(?=(?<=\\s|^)[-A-Z_a-z[^\\x00-\\x7F]]|\\s*/\\*(?:[^*]|\\*[^/])*\\*/)(.*?)([-A-Z_a-z[^\\x00-\\x7F]](?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*)",
    ),
    @lib.GrammarRule::simple("(?i)(?=@[-\\w]+[^;]+;s*$)"),
    @lib.GrammarRule::simple("(?<=;)(?!\\G)"),
    @lib.GrammarRule::simple("(?i)\\G(@)[-\\w]+"),
    @lib.GrammarRule::simple("(?i)(?=@[-\\w]+([({\\s]|/\\*|$))"),
    @lib.GrammarRule::simple(
      "(?i)(?<![-\\w])(aqua|black|blue|fuchsia|gray|green|lime|maroon|navy|olive|orange|purple|red|silver|teal|white|yellow)(?![-\\w])",
    ),
    @lib.GrammarRule::simple("(?i)(?<![-\\w])currentColor(?![-\\w])"),
    @lib.GrammarRule::simple(
      "(?i)(?<![-\\w])(ActiveBorder|ActiveCaption|AppWorkspace|Background|ButtonFace|ButtonHighlight|ButtonShadow|ButtonText|CaptionText|GrayText|Highlight|HighlightText|InactiveBorder|InactiveCaption|InactiveCaptionText|InfoBackground|InfoText|Menu|MenuText|Scrollbar|ThreeDDarkShadow|ThreeDFace|ThreeDHighlight|ThreeDLightShadow|ThreeDShadow|Window|WindowFrame|WindowText)(?![-\\w])",
    ),
    @lib.GrammarRule::simple("/deep/|>>>"),
    @lib.GrammarRule::simple(">>|[+>~]"),
    @lib.GrammarRule::simple(","),
    @lib.GrammarRule::simple("/\\*"),
    @lib.GrammarRule::simple("\\*/"),
    @lib.GrammarRule::simple("\\\\\\h{1,6}"),
    @lib.GrammarRule::simple("\\\\$\\s*"),
    @lib.GrammarRule::simple("^(?<!\\G)"),
    @lib.GrammarRule::simple("\\\\."),
    @lib.GrammarRule::simple("\\("),
    @lib.GrammarRule::simple(
      "(?i)(?<=[()\\s]|^|\\*/)(and|not|or)(?=[()\\s]|/\\*|$)",
    ),
    @lib.GrammarRule::simple(
      "(?i)((@)(annotation|character-variant|ornaments|styleset|stylistic|swash))(?=[\"';@{\\s]|/\\*|$)",
    ),
    @lib.GrammarRule::simple("(?<=})"),
    @lib.GrammarRule::simple("(?i)((:)dir)(\\()"),
    @lib.GrammarRule::simple("(?i)(?<![-\\w])(ltr|rtl)(?![-\\w])"),
    @lib.GrammarRule::simple("(?i)((:)lang)(\\()"),
    @lib.GrammarRule::simple(
      "(?<=[(,\\s])[A-Za-z]+(-[0-9A-Za-z]*|\\\\(?:\\h{1,6}|.))*(?=[),\\s])",
    ),
    @lib.GrammarRule::simple(
      "(?<=[\"\\s])[*A-Za-z]+(-[*0-9A-Za-z]*)*(?=[\"\\s])",
    ),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple("(?<=['\\s])[*A-Za-z]+(-[*0-9A-Za-z]*)*(?=['\\s])"),
    @lib.GrammarRule::simple("(?i)((:)(?:not|has|matches|where|is))(\\()"),
    @lib.GrammarRule::simple("(?i)((:)nth-(?:last-)?(?:child|of-type))(\\()"),
    @lib.GrammarRule::simple("(?i)[-+]?(\\d+n?|n)(\\s*[-+]\\s*\\d+)?"),
    @lib.GrammarRule::simple("(?i)even|odd"),
    @lib.GrammarRule::simple("(?i)(?<![-\\w])(calc)(\\()"),
    @lib.GrammarRule::simple("[*/]|(?<=\\s|^)[-+](?=\\s|$)"),
    @lib.GrammarRule::simple(
      "(?i)(?<![-\\w])(rgba?|hsla?|hwb|lab|oklab|lch|oklch|color)(\\()",
    ),
    @lib.GrammarRule::simple(
      "(?i)(?<![-\\w])((?:-(?:webkit-|moz-|o-))?(?:repeating-)?(?:linear|radial|conic)-gradient)(\\()",
    ),
    @lib.GrammarRule::simple("(?i)(?<![-\\w])(from|to|at|in|hue)(?![-\\w])"),
    @lib.GrammarRule::simple("(?i)(?<![-\\w])(-webkit-gradient)(\\()"),
    @lib.GrammarRule::simple("(?i)(?<![-\\w])(from|to|color-stop)(\\()"),
    @lib.GrammarRule::simple(
      "(?i)(?<![-\\w])(annotation|attr|blur|brightness|character-variant|clamp|contrast|counters?|cross-fade|drop-shadow|element|fit-content|format|grayscale|hue-rotate|color-mix|image-set|invert|local|max|min|minmax|opacity|ornaments|repeat|saturate|sepia|styleset|stylistic|swash|symbols|cos|sin|tan|acos|asin|atan2??|hypot|sqrt|pow|log|exp|abs|sign)(\\()",
    ),
    @lib.GrammarRule::simple(
      "(?i)(?<=[\",\\s]|\\*/|^)\\d+x(?=[\"'),\\s]|/\\*|$)",
    ),
    @lib.GrammarRule::simple("[^\"'),\\s]+"),
    @lib.GrammarRule::simple(
      "(?i)(?<![-\\w])(circle|ellipse|inset|polygon|rect)(\\()",
    ),
    @lib.GrammarRule::simple("(?i)(?<=\\s|^|\\*/)(at|round)(?=\\s|/\\*|$)"),
    @lib.GrammarRule::simple("(?i)(?<![-\\w])(cubic-bezier|steps)(\\()"),
    @lib.GrammarRule::simple("(?i)(?<![-\\w])(start|end)(?=\\s*\\)|$)"),
    @lib.GrammarRule::simple(
      "(?i)(?<![-\\w])((?:translate|scale|rotate)(?:[XYZ]|3D)?|matrix(?:3D)?|skew[XY]?|perspective)(\\()",
    ),
    @lib.GrammarRule::simple("(?i)(?<![-\\w])(var)(\\()"),
    @lib.GrammarRule::simple(
      "--[-A-Z_a-z[^\\x00-\\x7F]](?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*",
    ),
    @lib.GrammarRule::simple(
      "(?i)(?<=^|[:\\s]|\\*/)(?:portrait|landscape|progressive|interlace|fullscreen|standalone|minimal-ui|browser|hover)(?=[)\\s]|$)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(?<=^|[(\\s]|\\*/)(?:((?:m(?:in-|ax-))?(?:height|width|aspect-ratio|color|color-index|monochrome|resolution)|grid|scan|orientation|display-mode|hover)|((?:m(?:in-|ax-))?device-(?:height|width|aspect-ratio))|((?:[-_](?:webkit|apple|khtml|epub|moz|ms|o|xv|ah|rim|atsc|hp|tc|wap|ro)|(?:mso|prince))-[-\\w]+(?=\\s*(?:/\\*(?:[^*]|\\*[^/])*\\*/)?\\s*[):])))(?=\\s|$|[):<=>]|/\\*)",
    ),
    @lib.GrammarRule::simple("\\G"),
    @lib.GrammarRule::simple("(?i)(?<=\\s|^|,|\\*/)(only|not)(?=[{\\s]|/\\*|$)"),
    @lib.GrammarRule::simple("(?i)(?<=\\s|^|\\*/|\\))and(?=\\s|/\\*|$)"),
    @lib.GrammarRule::simple(",(?:(?:\\s*,)+|(?=\\s*[);{]))"),
    @lib.GrammarRule::simple(":"),
    @lib.GrammarRule::simple(">=|<=|[<=>]"),
    @lib.GrammarRule::simple("(\\d+)\\s*(/)\\s*(\\d+)"),
    @lib.GrammarRule::simple("(?=\\s*[^;{])"),
    @lib.GrammarRule::simple(
      "(?i)(?<=^|[,\\s]|\\*/)(?:(all|print|screen|speech)|(aural|braille|embossed|handheld|projection|tty|tv))(?=$|[,;{\\s]|/\\*)",
    ),
    @lib.GrammarRule::simple("(#)(?:\\h{3,4}|\\h{6}|\\h{8})\\b"),
    @lib.GrammarRule::simple(
      "(?i)(?<![-\\w])[-+]?(?:[0-9]+(?:\\.[0-9]+)?|\\.[0-9]+)(?:(?<=[0-9])E[-+]?[0-9]+)?(?:(%)|(deg|grad|rad|turn|Hz|kHz|ch|cm|em|ex|fr|in|mm|mozmm|pc|pt|px|q|rem|rch|rex|rlh|ic|ric|rcap|vh|vw|vb|vi|svh|svw|svb|svi|dvh|dvw|dvb|dvi|lvh|lvw|lvb|lvi|vmax|vmin|cqw|cqi|cqh|cqb|cqmin|cqmax|dpi|dpcm|dppx|s|ms)\\b)?",
    ),
    @lib.GrammarRule::simple(
      "(?<![-\\w])(?i:-(?:ah|apple|atsc|epub|hp|khtml|moz|ms|o|rim|ro|tc|wap|webkit|xv)|(?:mso|prince))-[-A-Za-z]+",
    ),
    @lib.GrammarRule::simple(
      "(?<![-\\w])(?i:arial|century|comic|courier|garamond|georgia|helvetica|impact|lucida|symbol|system-ui|system|tahoma|times|trebuchet|ui-monospace|ui-rounded|ui-sans-serif|ui-serif|utopia|verdana|webdings|sans-serif|serif|monospace)(?![-\\w])",
    ),
    @lib.GrammarRule::simple("!\\s*important(?![-\\w])"),
    @lib.GrammarRule::simple(
      "(?i)(:)(:*)(?:active|any-link|checked|default|disabled|empty|enabled|first|(?:first|last|only)-(?:child|of-type)|focus|focus-visible|focus-within|fullscreen|host|hover|in-range|indeterminate|invalid|left|link|optional|out-of-range|read-only|read-write|required|right|root|scope|target|unresolved|valid|visited)(?![-\\w]|\\s*[;}])",
    ),
    @lib.GrammarRule::simple(
      "(?i)(?:(::?)(?:after|before|first-letter|first-line|(?:-(?:ah|apple|atsc|epub|hp|khtml|moz|ms|o|rim|ro|tc|wap|webkit|xv)|(?:mso|prince))-[-a-z]+)|(::)(?:backdrop|content|grammar-error|marker|placeholder|selection|shadow|spelling-error))(?![-\\w]|\\s*[;}])",
    ),
    @lib.GrammarRule::simple(
      "(?<![-\\w])--[-A-Z_a-z[^\\x00-\\x7F]](?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*",
    ),
    @lib.GrammarRule::simple("(?<![-A-Za-z])(?=[-A-Za-z])"),
    @lib.GrammarRule::simple("$|(?![-A-Za-z])"),
    @lib.GrammarRule::simple("(:)\\s*"),
    @lib.GrammarRule::simple("\\s*(;)|\\s*(?=[)}])"),
    @lib.GrammarRule::simple(
      "(?=\\|?(?:[-#*.:A-\\[_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.)))",
    ),
    @lib.GrammarRule::simple("(?=\\s*[)/@{])"),
    @lib.GrammarRule::simple(
      "(?:^|(?<=[(,;}\\s]))(?![-*\\w]+\\|(?![-#*.:A-\\[_a-z[^\\x00-\\x7F]]))([-A-Z_a-z[^\\x00-\\x7F]](?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*|\\*)?(\\|)",
    ),
    @lib.GrammarRule::simple("\\*"),
    @lib.GrammarRule::simple(
      "(?<![-@\\w])([#.])((?:-?[0-9]|-(?=$|[#)+,.:>\\[{|~\\s]|/\\*)|(?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*(?:[]!\"%-(*;<?@^`|}]|/(?!\\*))+)(?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*)",
    ),
    @lib.GrammarRule::simple(
      "(\\.)((?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))+)(?=$|[#)+,.:>\\[{|~\\s]|/\\*)",
    ),
    @lib.GrammarRule::simple(
      "(#)(-?(?![0-9])(?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))+)(?=$|[#)+,.:>\\[{|~\\s]|/\\*)",
    ),
    @lib.GrammarRule::simple("\\["),
    @lib.GrammarRule::simple("]"),
    @lib.GrammarRule::simple(
      "(?<=[\"'\\s]|^|\\*/)\\s*([Ii])\\s*(?=[]\\s]|/\\*|$)",
    ),
    @lib.GrammarRule::simple("(?<==)\\s*((?!/\\*)(?:[^]\"'\\\\\\s]|\\\\.)+)"),
    @lib.GrammarRule::simple("[$*^|~]?="),
    @lib.GrammarRule::simple("\\|"),
    @lib.GrammarRule::simple(
      "(-?(?!\\d)(?:[-\\w[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))+|\\*)(?=\\|(?![=\\s]|$|])(?:-?(?!\\d)|[-\\\\\\w[^\\x00-\\x7F]]))",
    ),
    @lib.GrammarRule::simple(
      "(-?(?!\\d)(?>[-\\w[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))+)\\s*(?=[]$*=^|~]|/\\*)",
    ),
    @lib.GrammarRule::simple(
      "(?<![-@\\w])(?=[a-z]\\w*-)(?:(?![A-Z])[-\\w])+(?![-(\\w])",
    ),
    @lib.GrammarRule::simple("\"|(?<!\\\\)(?=$|\\n)"),
    @lib.GrammarRule::simple("(?:\\G|^)(?=(?:[^\"\\\\]|\\\\.)+$)"),
    @lib.GrammarRule::simple("'|(?<!\\\\)(?=$|\\n)"),
    @lib.GrammarRule::simple("(?:\\G|^)(?=(?:[^'\\\\]|\\\\.)+$)"),
    @lib.GrammarRule::simple(
      "(?<![-\\w])[Uu]\\+[?\\h]{1,6}(?:(-)\\h{1,6})?(?![-\\w])",
    ),
    @lib.GrammarRule::simple("(?i)(?<![-@\\w])(url)(\\()"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "\\A\\uFEFF?(?i:(?=\\s*@charset\\b))", ";|(?=$)", "\\G((?!@charset)@\\w+)|\\G(\\s+)|(@charset\\S[^;]*)|(?<=@charset)( {2,}|\\t+)|(?<=@charset )([^\";]+)|(\"[^\"]+)$|(?<=\")([^;]+)",
    "((@)charset)(?=\\s)", "\"", "\"|$", "(?:\\G|^)(?=[^\"]+$)", "$", "(?i)((@)import)(?:\\s+|$|(?=[\"']|/\\*))",
    ";", "\\G\\s*(?=/\\*)", "(?<=\\*/)\\s*", "(?i)((@)font-face)(?=\\s*|\\{|/\\*|$)",
    "(?!\\G)", "(?i)(@)page(?=[:{\\s]|/\\*|$)", "(?=\\s*($|[:;{]))", "(?i)(?=@media([(\\s]|/\\*|$))",
    "(?<=})(?!\\G)", "(?i)\\G(@)media", "(?=\\s*[;{])", "\\{", "}", "(?i)(?=@counter-style([\"';{\\s]|/\\*|$))",
    "(?i)\\G(@)counter-style", "(?=\\s*\\{)", "[-A-Z_a-z[^\\x00-\\x7F]](?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*",
    "(?i)(?=@document([\"';{\\s]|/\\*|$))", "(?i)\\G(@)document", "(?i)(?<![-\\w])(url-prefix|domain|regexp)(\\()",
    "\\)", "[^\"')\\s]+", "(?i)(?=@(?:-(?:webkit|moz|o|ms)-)?keyframes([\"';{\\s]|/\\*|$))",
    "(?i)\\G(@)(?:-(?:webkit|moz|o|ms)-)?keyframes", "(?i)(?<![-\\w])(from|to)(?![-\\w])|([-+]?(?:\\d+(?:\\.\\d+)?|\\.\\d+)%)",
    "(?i)(?=@supports([(\\s]|/\\*|$))", "(?<=})(?!\\G)|(?=;)", "(?i)\\G(@)supports",
    "(?i)((@)(-(ms|o)-)?viewport)(?=[\"';{\\s]|/\\*|$)", "(?=\\s*[;@{])", "(?i)((@)font-feature-values)(?=[\"';{\\s]|/\\*|$)\\s*",
    "(?i)((@)namespace)(?=[\"';\\s]|/\\*|$)", ";|(?=[@{])", "(?i)(?:\\G|^|(?<=\\s))(?=(?<=\\s|^)[-A-Z_a-z[^\\x00-\\x7F]]|\\s*/\\*(?:[^*]|\\*[^/])*\\*/)(.*?)([-A-Z_a-z[^\\x00-\\x7F]](?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*)",
    "(?i)(?=@[-\\w]+[^;]+;s*$)", "(?<=;)(?!\\G)", "(?i)\\G(@)[-\\w]+", "(?i)(?=@[-\\w]+([({\\s]|/\\*|$))",
    "(?i)(?<![-\\w])(aqua|black|blue|fuchsia|gray|green|lime|maroon|navy|olive|orange|purple|red|silver|teal|white|yellow)(?![-\\w])",
    "(?i)(?<![-\\w])currentColor(?![-\\w])", "(?i)(?<![-\\w])(ActiveBorder|ActiveCaption|AppWorkspace|Background|ButtonFace|ButtonHighlight|ButtonShadow|ButtonText|CaptionText|GrayText|Highlight|HighlightText|InactiveBorder|InactiveCaption|InactiveCaptionText|InfoBackground|InfoText|Menu|MenuText|Scrollbar|ThreeDDarkShadow|ThreeDFace|ThreeDHighlight|ThreeDLightShadow|ThreeDShadow|Window|WindowFrame|WindowText)(?![-\\w])",
    "/deep/|>>>", ">>|[+>~]", ",", "/\\*", "\\*/", "\\\\\\h{1,6}", "\\\\$\\s*", "^(?<!\\G)",
    "\\\\.", "\\(", "(?i)(?<=[()\\s]|^|\\*/)(and|not|or)(?=[()\\s]|/\\*|$)", "(?i)((@)(annotation|character-variant|ornaments|styleset|stylistic|swash))(?=[\"';@{\\s]|/\\*|$)",
    "(?<=})", "(?i)((:)dir)(\\()", "(?i)(?<![-\\w])(ltr|rtl)(?![-\\w])", "(?i)((:)lang)(\\()",
    "(?<=[(,\\s])[A-Za-z]+(-[0-9A-Za-z]*|\\\\(?:\\h{1,6}|.))*(?=[),\\s])", "(?<=[\"\\s])[*A-Za-z]+(-[*0-9A-Za-z]*)*(?=[\"\\s])",
    "'", "(?<=['\\s])[*A-Za-z]+(-[*0-9A-Za-z]*)*(?=['\\s])", "(?i)((:)(?:not|has|matches|where|is))(\\()",
    "(?i)((:)nth-(?:last-)?(?:child|of-type))(\\()", "(?i)[-+]?(\\d+n?|n)(\\s*[-+]\\s*\\d+)?",
    "(?i)even|odd", "(?i)(?<![-\\w])(calc)(\\()", "[*/]|(?<=\\s|^)[-+](?=\\s|$)",
    "(?i)(?<![-\\w])(rgba?|hsla?|hwb|lab|oklab|lch|oklch|color)(\\()", "(?i)(?<![-\\w])((?:-(?:webkit-|moz-|o-))?(?:repeating-)?(?:linear|radial|conic)-gradient)(\\()",
    "(?i)(?<![-\\w])(from|to|at|in|hue)(?![-\\w])", "(?i)(?<![-\\w])(-webkit-gradient)(\\()",
    "(?i)(?<![-\\w])(from|to|color-stop)(\\()", "(?i)(?<![-\\w])(annotation|attr|blur|brightness|character-variant|clamp|contrast|counters?|cross-fade|drop-shadow|element|fit-content|format|grayscale|hue-rotate|color-mix|image-set|invert|local|max|min|minmax|opacity|ornaments|repeat|saturate|sepia|styleset|stylistic|swash|symbols|cos|sin|tan|acos|asin|atan2??|hypot|sqrt|pow|log|exp|abs|sign)(\\()",
    "(?i)(?<=[\",\\s]|\\*/|^)\\d+x(?=[\"'),\\s]|/\\*|$)", "[^\"'),\\s]+", "(?i)(?<![-\\w])(circle|ellipse|inset|polygon|rect)(\\()",
    "(?i)(?<=\\s|^|\\*/)(at|round)(?=\\s|/\\*|$)", "(?i)(?<![-\\w])(cubic-bezier|steps)(\\()",
    "(?i)(?<![-\\w])(start|end)(?=\\s*\\)|$)", "(?i)(?<![-\\w])((?:translate|scale|rotate)(?:[XYZ]|3D)?|matrix(?:3D)?|skew[XY]?|perspective)(\\()",
    "(?i)(?<![-\\w])(var)(\\()", "--[-A-Z_a-z[^\\x00-\\x7F]](?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*",
    "(?i)(?<=^|[:\\s]|\\*/)(?:portrait|landscape|progressive|interlace|fullscreen|standalone|minimal-ui|browser|hover)(?=[)\\s]|$)",
    "(?i)(?<=^|[(\\s]|\\*/)(?:((?:m(?:in-|ax-))?(?:height|width|aspect-ratio|color|color-index|monochrome|resolution)|grid|scan|orientation|display-mode|hover)|((?:m(?:in-|ax-))?device-(?:height|width|aspect-ratio))|((?:[-_](?:webkit|apple|khtml|epub|moz|ms|o|xv|ah|rim|atsc|hp|tc|wap|ro)|(?:mso|prince))-[-\\w]+(?=\\s*(?:/\\*(?:[^*]|\\*[^/])*\\*/)?\\s*[):])))(?=\\s|$|[):<=>]|/\\*)",
    "\\G", "(?i)(?<=\\s|^|,|\\*/)(only|not)(?=[{\\s]|/\\*|$)", "(?i)(?<=\\s|^|\\*/|\\))and(?=\\s|/\\*|$)",
    ",(?:(?:\\s*,)+|(?=\\s*[);{]))", ":", ">=|<=|[<=>]", "(\\d+)\\s*(/)\\s*(\\d+)",
    "(?=\\s*[^;{])", "(?i)(?<=^|[,\\s]|\\*/)(?:(all|print|screen|speech)|(aural|braille|embossed|handheld|projection|tty|tv))(?=$|[,;{\\s]|/\\*)",
    "(#)(?:\\h{3,4}|\\h{6}|\\h{8})\\b", "(?i)(?<![-\\w])[-+]?(?:[0-9]+(?:\\.[0-9]+)?|\\.[0-9]+)(?:(?<=[0-9])E[-+]?[0-9]+)?(?:(%)|(deg|grad|rad|turn|Hz|kHz|ch|cm|em|ex|fr|in|mm|mozmm|pc|pt|px|q|rem|rch|rex|rlh|ic|ric|rcap|vh|vw|vb|vi|svh|svw|svb|svi|dvh|dvw|dvb|dvi|lvh|lvw|lvb|lvi|vmax|vmin|cqw|cqi|cqh|cqb|cqmin|cqmax|dpi|dpcm|dppx|s|ms)\\b)?",
    "(?<![-\\w])(?i:-(?:ah|apple|atsc|epub|hp|khtml|moz|ms|o|rim|ro|tc|wap|webkit|xv)|(?:mso|prince))-[-A-Za-z]+",
    "(?<![-\\w])(?i:arial|century|comic|courier|garamond|georgia|helvetica|impact|lucida|symbol|system-ui|system|tahoma|times|trebuchet|ui-monospace|ui-rounded|ui-sans-serif|ui-serif|utopia|verdana|webdings|sans-serif|serif|monospace)(?![-\\w])",
    "!\\s*important(?![-\\w])", "(?i)(:)(:*)(?:active|any-link|checked|default|disabled|empty|enabled|first|(?:first|last|only)-(?:child|of-type)|focus|focus-visible|focus-within|fullscreen|host|hover|in-range|indeterminate|invalid|left|link|optional|out-of-range|read-only|read-write|required|right|root|scope|target|unresolved|valid|visited)(?![-\\w]|\\s*[;}])",
    "(?i)(?:(::?)(?:after|before|first-letter|first-line|(?:-(?:ah|apple|atsc|epub|hp|khtml|moz|ms|o|rim|ro|tc|wap|webkit|xv)|(?:mso|prince))-[-a-z]+)|(::)(?:backdrop|content|grammar-error|marker|placeholder|selection|shadow|spelling-error))(?![-\\w]|\\s*[;}])",
    "(?<![-\\w])--[-A-Z_a-z[^\\x00-\\x7F]](?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*",
    "(?<![-A-Za-z])(?=[-A-Za-z])", "$|(?![-A-Za-z])", "(:)\\s*", "\\s*(;)|\\s*(?=[)}])",
    "(?=\\|?(?:[-#*.:A-\\[_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.)))", "(?=\\s*[)/@{])",
    "(?:^|(?<=[(,;}\\s]))(?![-*\\w]+\\|(?![-#*.:A-\\[_a-z[^\\x00-\\x7F]]))([-A-Z_a-z[^\\x00-\\x7F]](?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*|\\*)?(\\|)",
    "\\*", "(?<![-@\\w])([#.])((?:-?[0-9]|-(?=$|[#)+,.:>\\[{|~\\s]|/\\*)|(?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*(?:[]!\"%-(*;<?@^`|}]|/(?!\\*))+)(?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))*)",
    "(\\.)((?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))+)(?=$|[#)+,.:>\\[{|~\\s]|/\\*)",
    "(#)(-?(?![0-9])(?:[-0-9A-Z_a-z[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))+)(?=$|[#)+,.:>\\[{|~\\s]|/\\*)",
    "\\[", "]", "(?<=[\"'\\s]|^|\\*/)\\s*([Ii])\\s*(?=[]\\s]|/\\*|$)", "(?<==)\\s*((?!/\\*)(?:[^]\"'\\\\\\s]|\\\\.)+)",
    "[$*^|~]?=", "\\|", "(-?(?!\\d)(?:[-\\w[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))+|\\*)(?=\\|(?![=\\s]|$|])(?:-?(?!\\d)|[-\\\\\\w[^\\x00-\\x7F]]))",
    "(-?(?!\\d)(?>[-\\w[^\\x00-\\x7F]]|\\\\(?:\\h{1,6}|.))+)\\s*(?=[]$*=^|~]|/\\*)",
    "(?<![-@\\w])(?=[a-z]\\w*-)(?:(?![A-Z])[-\\w])+(?![-(\\w])", "\"|(?<!\\\\)(?=$|\\n)",
    "(?:\\G|^)(?=(?:[^\"\\\\]|\\\\.)+$)", "'|(?<!\\\\)(?=$|\\n)", "(?:\\G|^)(?=(?:[^'\\\\]|\\\\.)+$)",
    "(?<![-\\w])[Uu]\\+[?\\h]{1,6}(?:(-)\\h{1,6})?(?![-\\w])", "(?i)(?<![-@\\w])(url)(\\()",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  136
}
