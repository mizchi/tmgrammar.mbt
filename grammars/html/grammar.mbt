///| Auto-generated grammar module for html
///  Generated from html.tmLanguage.json

///|
/// Get the html grammar
pub fn grammar() -> @lib.Grammar {
  @lib.Grammar::new(
    "text.html.basic",
    name="html",
    file_types=[],
    patterns=patterns(),
  )
}

///|
/// Get all patterns as GrammarRules
fn patterns() -> Array[@lib.GrammarRule] {
  [
    @lib.GrammarRule::simple("<"),
    @lib.GrammarRule::simple("(?=\\s*+[^=\\s])"),
    @lib.GrammarRule::simple("style(?![-:\\w])"),
    @lib.GrammarRule::simple("="),
    @lib.GrammarRule::simple("(?<=[^=\\s])(?!\\s*=)|(?=/?>)"),
    @lib.GrammarRule::simple("(?=[^/<=>`\\s]|/(?!>))"),
    @lib.GrammarRule::simple("(?!\\G)"),
    @lib.GrammarRule::simple("([^\"'/<=>`\\s]|/(?!>))+"),
    @lib.GrammarRule::simple("\""),
    @lib.GrammarRule::simple("(\")"),
    @lib.GrammarRule::simple("'"),
    @lib.GrammarRule::simple("(')"),
    @lib.GrammarRule::simple("(([^\"'/<=>`\\s]|/(?!>))+)"),
    @lib.GrammarRule::simple("([^\\n\"/]|/(?![*/]))+"),
    @lib.GrammarRule::simple("//"),
    @lib.GrammarRule::simple("(?=\")|\\n"),
    @lib.GrammarRule::simple("/\\*"),
    @lib.GrammarRule::simple("(?=\")|\\*/"),
    @lib.GrammarRule::simple("([^\\n'/]|/(?![*/]))+"),
    @lib.GrammarRule::simple("(?=')|\\n"),
    @lib.GrammarRule::simple("(?=')|\\*/"),
    @lib.GrammarRule::simple("(data-[-a-z]+)(?![-:\\w])"),
    @lib.GrammarRule::simple("(align|bgcolor|border)(?![-:\\w])"),
    @lib.GrammarRule::simple(
      "([^\\x00- \"'/<=>\\x7F-\\x{9F}﷐-﷯￾￿🿾🿿𯿾𯿿𿿾𿿿\\x{4FFFE}\\x{4FFFF}\\x{5FFFE}\\x{5FFFF}\\x{6FFFE}\\x{6FFFF}\\x{7FFFE}\\x{7FFFF}\\x{8FFFE}\\x{8FFFF}\\x{9FFFE}\\x{9FFFF}\\x{AFFFE}\\x{AFFFF}\\x{BFFFE}\\x{BFFFF}\\x{CFFFE}\\x{CFFFF}\\x{DFFFE}\\x{DFFFF}\\x{EFFFE}\\x{EFFFF}\\x{FFFFE}\\x{FFFFF}\\x{10FFFE}\\x{10FFFF}]+)",
    ),
    @lib.GrammarRule::simple("[^>\\s]+"),
    @lib.GrammarRule::simple("<!\\[CDATA\\["),
    @lib.GrammarRule::simple("]]>"),
    @lib.GrammarRule::simple("<!--"),
    @lib.GrammarRule::simple("-->"),
    @lib.GrammarRule::simple("\\G-?>"),
    @lib.GrammarRule::simple("<!-(?:-(?!>)|(?=-->))"),
    @lib.GrammarRule::simple("--!>"),
    @lib.GrammarRule::simple("<!(?=(?i:DOCTYPE\\s))"),
    @lib.GrammarRule::simple(">"),
    @lib.GrammarRule::simple("\\G(?i:DOCTYPE)"),
    @lib.GrammarRule::simple("(&)#[0-9]+(;)"),
    @lib.GrammarRule::simple("(&)#[Xx]\\h+(;)"),
    @lib.GrammarRule::simple("&(?=[0-9A-Za-z]+;)"),
    @lib.GrammarRule::simple(
      "(?i)(<)(math)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    ),
    @lib.GrammarRule::simple("(?i)(</)(\\2)\\s*(>)"),
    @lib.GrammarRule::simple("(?<!>)\\G"),
    @lib.GrammarRule::simple(
      "(?i)(<)(annotation|annotation-xml|semantics|menclose|merror|mfenced|mfrac|mpadded|mphantom|mroot|mrow|msqrt|mstyle|mmultiscripts|mover|mprescripts|msub|msubsup|msup|munder|munderover|none|mlabeledtr|mtable|mtd|mtr|mlongdiv|mscarries|mscarry|msgroup|msline|msrow|mstack|maction)(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)(annotation|annotation-xml|semantics|menclose|merror|mfenced|mfrac|mpadded|mphantom|mroot|mrow|msqrt|mstyle|mmultiscripts|mover|mprescripts|msub|msubsup|msup|munder|munderover|none|mlabeledtr|mtable|mtd|mtr|mlongdiv|mscarries|mscarry|msgroup|msline|msrow|mstack|maction)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    ),
    @lib.GrammarRule::simple("(?i)(</)(\\2)\\s*(>)|(/>)|(?=</\\w+)"),
    @lib.GrammarRule::simple("(?=/>)|>"),
    @lib.GrammarRule::simple(
      "(?i)(<)(m(?:[inos]|space|text|aligngroup|alignmark))(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)(m(?:[inos]|space|text|aligngroup|alignmark))(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)(mglyph)(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)(mglyph)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)(([:\\w]+))(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)((\\w[^>\\s]*))(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    ),
    @lib.GrammarRule::simple("(?i)(</)((\\2))\\s*(>)|(/>)|(?=</\\w+)"),
    @lib.GrammarRule::simple(
      "(?i)(<)(svg)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)(color-profile|desc|metadata|script|style|title)(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)(color-profile|desc|metadata|script|style|title)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)(animateMotion|clipPath|defs|feComponentTransfer|feDiffuseLighting|feMerge|feSpecularLighting|filter|g|hatch|linearGradient|marker|mask|mesh|meshgradient|meshpatch|meshrow|pattern|radialGradient|switch|text|textPath)(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)(animateMotion|clipPath|defs|feComponentTransfer|feDiffuseLighting|feMerge|feSpecularLighting|filter|g|hatch|linearGradient|marker|mask|mesh|meshgradient|meshpatch|meshrow|pattern|radialGradient|switch|text|textPath)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)(a|animate|discard|feBlend|feColorMatrix|feComposite|feConvolveMatrix|feDisplacementMap|feDistantLight|feDropShadow|feFlood|feFuncA|feFuncB|feFuncG|feFuncR|feGaussianBlur|feMergeNode|feMorphology|feOffset|fePointLight|feSpotLight|feTile|feTurbulence|hatchPath|mpath|set|solidcolor|stop|tspan)(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)(a|animate|discard|feBlend|feColorMatrix|feComposite|feConvolveMatrix|feDisplacementMap|feDistantLight|feDropShadow|feFlood|feFuncA|feFuncB|feFuncG|feFuncR|feGaussianBlur|feMergeNode|feMorphology|feOffset|fePointLight|feSpotLight|feTile|feTurbulence|hatchPath|mpath|set|solidcolor|stop|tspan)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)(circle|ellipse|feImage|foreignObject|image|line|path|polygon|polyline|rect|symbol|use|view)(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)(a|circle|ellipse|feImage|foreignObject|image|line|path|polygon|polyline|rect|symbol|use|view)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)((altGlyph|altGlyphDef|altGlyphItem|animateColor|animateTransform|cursor|font|font-face|font-face-format|font-face-name|font-face-src|font-face-uri|glyph|glyphRef|hkern|missing-glyph|tref|vkern))(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)((altGlyph|altGlyphDef|altGlyphItem|animateColor|animateTransform|cursor|font|font-face|font-face-format|font-face-name|font-face-src|font-face-uri|glyph|glyphRef|hkern|missing-glyph|tref|vkern))(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    ),
    @lib.GrammarRule::simple("(</?)((\\w[^>\\s]*))(?<!/)"),
    @lib.GrammarRule::simple("((?: ?/)?>)"),
    @lib.GrammarRule::simple("(^[\\t ]+)?(?=<(?i:style)\\b(?!-))"),
    @lib.GrammarRule::simple("(?!\\G)([\\t ]*$\\n?)?"),
    @lib.GrammarRule::simple("(?i)(<)(style)(?=\\s|/?>)"),
    @lib.GrammarRule::simple("(?i)((<)/)(style)\\s*(>)"),
    @lib.GrammarRule::simple("\\G"),
    @lib.GrammarRule::simple("(>)"),
    @lib.GrammarRule::simple("(?=</(?i:style))"),
    @lib.GrammarRule::simple("(^[\\t ]+)?(?=<(?i:script)\\b(?!-))"),
    @lib.GrammarRule::simple("(<)((?i:script))\\b"),
    @lib.GrammarRule::simple("(/)((?i:script))(>)"),
    @lib.GrammarRule::simple("(?=/)"),
    @lib.GrammarRule::simple("((<))(?=/(?i:script))"),
    @lib.GrammarRule::simple("(?=</(?i:script))"),
    @lib.GrammarRule::simple("(^[\\t ]+)?(?=//)"),
    @lib.GrammarRule::simple("(?=</script)|\\n"),
    @lib.GrammarRule::simple("\\*/|(?=</script)"),
    @lib.GrammarRule::simple(
      "(?i:(?=>|type(?=[=\\s])(?!\\s*=\\s*(''|\"\"|([\"']?)(text/(javascript(1\\.[0-5])?|x-javascript|jscript|livescript|(x-)?ecmascript|babel)|application/((?:(x-)?jav|(x-)?ecm)ascript)|module)[\"'>\\s]))))",
    ),
    @lib.GrammarRule::simple(
      "(?i:(?=type\\s*=\\s*([\"']?)text/(x-handlebars|(x-(handlebars-)?|ng-)?template|html)[\"'>\\s]))",
    ),
    @lib.GrammarRule::simple("(?=(?i:type))"),
    @lib.GrammarRule::simple("(<)(?=/(?i:script))"),
    @lib.GrammarRule::simple("(?i)(<)(base|link|meta)(?=\\s|/?>)"),
    @lib.GrammarRule::simple("/?>"),
    @lib.GrammarRule::simple("(?i)(<)(noscript|title)(?=\\s|/?>)"),
    @lib.GrammarRule::simple("(?i)(</)(noscript|title)(?=\\s|/?>)"),
    @lib.GrammarRule::simple("(?i)(<)(col|hr|input)(?=\\s|/?>)"),
    @lib.GrammarRule::simple(
      "(?i)(<)(address|article|aside|blockquote|body|button|caption|colgroup|datalist|dd|details|dialog|div|dl|dt|fieldset|figcaption|figure|footer|form|head|header|hgroup|html|h[1-6]|label|legend|li|main|map|menu|meter|nav|ol|optgroup|option|output|p|pre|progress|section|select|slot|summary|table|tbody|td|template|textarea|tfoot|th|thead|tr|ul)(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(</)(address|article|aside|blockquote|body|button|caption|colgroup|datalist|dd|details|dialog|div|dl|dt|fieldset|figcaption|figure|footer|form|head|header|hgroup|html|h[1-6]|label|legend|li|main|map|menu|meter|nav|ol|optgroup|option|output|p|pre|progress|section|select|slot|summary|table|tbody|td|template|textarea|tfoot|th|thead|tr|ul)(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple("(?i)(<)(area|br|wbr)(?=\\s|/?>)"),
    @lib.GrammarRule::simple(
      "(?i)(<)(a|abbr|b|bdi|bdo|cite|code|data|del|dfn|em|i|ins|kbd|mark|q|rp|rt|ruby|s|samp|small|span|strong|sub|sup|time|u|var)(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(</)(a|abbr|b|bdi|bdo|cite|code|data|del|dfn|em|i|ins|kbd|mark|q|rp|rt|ruby|s|samp|small|span|strong|sub|sup|time|u|var)(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple("(?i)(<)(embed|img|param|source|track)(?=\\s|/?>)"),
    @lib.GrammarRule::simple(
      "(?i)(<)(audio|canvas|iframe|object|picture|video)(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(</)(audio|canvas|iframe|object|picture|video)(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple("(?i)(<)((basefont|isindex))(?=\\s|/?>)"),
    @lib.GrammarRule::simple(
      "(?i)(<)((center|frameset|noembed|noframes))(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(</)((center|frameset|noembed|noframes))(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(<)((acronym|big|blink|font|strike|tt|xmp))(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(</)((acronym|big|blink|font|strike|tt|xmp))(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple("(?i)(<)((frame))(?=\\s|/?>)"),
    @lib.GrammarRule::simple("(?i)(<)((applet))(?=\\s|/?>)"),
    @lib.GrammarRule::simple("(?i)(</)((applet))(?=\\s|/?>)"),
    @lib.GrammarRule::simple(
      "(?i)(<)((dir|keygen|listing|menuitem|plaintext|spacer))(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple(
      "(?i)(</)((dir|keygen|listing|menuitem|plaintext|spacer))(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple(
      "(<)([A-Za-z][.0-9A-Z_a-z·À-ÖØ-öø-ͽͿ-῿‌‍‿⁀⁰-↏Ⰰ-⿯、-퟿豈-﷏ﷰ-�𐀀-\\x{EFFFF}]*-[-.0-9A-Z_a-z·À-ÖØ-öø-ͽͿ-῿‌‍‿⁀⁰-↏Ⰰ-⿯、-퟿豈-﷏ﷰ-�𐀀-\\x{EFFFF}]*)(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple(
      "(</)([A-Za-z][.0-9A-Z_a-z·À-ÖØ-öø-ͽͿ-῿‌‍‿⁀⁰-↏Ⰰ-⿯、-퟿豈-﷏ﷰ-�𐀀-\\x{EFFFF}]*-[-.0-9A-Z_a-z·À-ÖØ-öø-ͽͿ-῿‌‍‿⁀⁰-↏Ⰰ-⿯、-퟿豈-﷏ﷰ-�𐀀-\\x{EFFFF}]*)(?=\\s|/?>)",
    ),
    @lib.GrammarRule::simple("(<\\?)(xml)"),
    @lib.GrammarRule::simple("(\\?>)"),
  ]
}

///|
/// Get all raw pattern strings
pub fn all_patterns() -> Array[String] {
  [
    "<", "(?=\\s*+[^=\\s])", "style(?![-:\\w])", "=", "(?<=[^=\\s])(?!\\s*=)|(?=/?>)",
    "(?=[^/<=>`\\s]|/(?!>))", "(?!\\G)", "([^\"'/<=>`\\s]|/(?!>))+", "\"", "(\")",
    "'", "(')", "(([^\"'/<=>`\\s]|/(?!>))+)", "([^\\n\"/]|/(?![*/]))+", "//", "(?=\")|\\n",
    "/\\*", "(?=\")|\\*/", "([^\\n'/]|/(?![*/]))+", "(?=')|\\n", "(?=')|\\*/", "(data-[-a-z]+)(?![-:\\w])",
    "(align|bgcolor|border)(?![-:\\w])", "([^\\x00- \"'/<=>\\x7F-\\x{9F}﷐-﷯￾￿🿾🿿𯿾𯿿𿿾𿿿\\x{4FFFE}\\x{4FFFF}\\x{5FFFE}\\x{5FFFF}\\x{6FFFE}\\x{6FFFF}\\x{7FFFE}\\x{7FFFF}\\x{8FFFE}\\x{8FFFF}\\x{9FFFE}\\x{9FFFF}\\x{AFFFE}\\x{AFFFF}\\x{BFFFE}\\x{BFFFF}\\x{CFFFE}\\x{CFFFF}\\x{DFFFE}\\x{DFFFF}\\x{EFFFE}\\x{EFFFF}\\x{FFFFE}\\x{FFFFF}\\x{10FFFE}\\x{10FFFF}]+)",
    "[^>\\s]+", "<!\\[CDATA\\[", "]]>", "<!--", "-->", "\\G-?>", "<!-(?:-(?!>)|(?=-->))",
    "--!>", "<!(?=(?i:DOCTYPE\\s))", ">", "\\G(?i:DOCTYPE)", "(&)#[0-9]+(;)", "(&)#[Xx]\\h+(;)",
    "&(?=[0-9A-Za-z]+;)", "(?i)(<)(math)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    "(?i)(</)(\\2)\\s*(>)", "(?<!>)\\G", "(?i)(<)(annotation|annotation-xml|semantics|menclose|merror|mfenced|mfrac|mpadded|mphantom|mroot|mrow|msqrt|mstyle|mmultiscripts|mover|mprescripts|msub|msubsup|msup|munder|munderover|none|mlabeledtr|mtable|mtd|mtr|mlongdiv|mscarries|mscarry|msgroup|msline|msrow|mstack|maction)(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    "(?i)(<)(annotation|annotation-xml|semantics|menclose|merror|mfenced|mfrac|mpadded|mphantom|mroot|mrow|msqrt|mstyle|mmultiscripts|mover|mprescripts|msub|msubsup|msup|munder|munderover|none|mlabeledtr|mtable|mtd|mtr|mlongdiv|mscarries|mscarry|msgroup|msline|msrow|mstack|maction)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    "(?i)(</)(\\2)\\s*(>)|(/>)|(?=</\\w+)", "(?=/>)|>", "(?i)(<)(m(?:[inos]|space|text|aligngroup|alignmark))(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    "(?i)(<)(m(?:[inos]|space|text|aligngroup|alignmark))(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    "(?i)(<)(mglyph)(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)", "(?i)(<)(mglyph)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    "(?i)(<)(([:\\w]+))(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)", "(?i)(<)((\\w[^>\\s]*))(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    "(?i)(</)((\\2))\\s*(>)|(/>)|(?=</\\w+)", "(?i)(<)(svg)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    "(?i)(<)(color-profile|desc|metadata|script|style|title)(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    "(?i)(<)(color-profile|desc|metadata|script|style|title)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    "(?i)(<)(animateMotion|clipPath|defs|feComponentTransfer|feDiffuseLighting|feMerge|feSpecularLighting|filter|g|hatch|linearGradient|marker|mask|mesh|meshgradient|meshpatch|meshrow|pattern|radialGradient|switch|text|textPath)(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    "(?i)(<)(animateMotion|clipPath|defs|feComponentTransfer|feDiffuseLighting|feMerge|feSpecularLighting|filter|g|hatch|linearGradient|marker|mask|mesh|meshgradient|meshpatch|meshrow|pattern|radialGradient|switch|text|textPath)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    "(?i)(<)(a|animate|discard|feBlend|feColorMatrix|feComposite|feConvolveMatrix|feDisplacementMap|feDistantLight|feDropShadow|feFlood|feFuncA|feFuncB|feFuncG|feFuncR|feGaussianBlur|feMergeNode|feMorphology|feOffset|fePointLight|feSpotLight|feTile|feTurbulence|hatchPath|mpath|set|solidcolor|stop|tspan)(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    "(?i)(<)(a|animate|discard|feBlend|feColorMatrix|feComposite|feConvolveMatrix|feDisplacementMap|feDistantLight|feDropShadow|feFlood|feFuncA|feFuncB|feFuncG|feFuncR|feGaussianBlur|feMergeNode|feMorphology|feOffset|fePointLight|feSpotLight|feTile|feTurbulence|hatchPath|mpath|set|solidcolor|stop|tspan)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    "(?i)(<)(circle|ellipse|feImage|foreignObject|image|line|path|polygon|polyline|rect|symbol|use|view)(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    "(?i)(<)(a|circle|ellipse|feImage|foreignObject|image|line|path|polygon|polyline|rect|symbol|use|view)(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    "(?i)(<)((altGlyph|altGlyphDef|altGlyphItem|animateColor|animateTransform|cursor|font|font-face|font-face-format|font-face-name|font-face-src|font-face-uri|glyph|glyphRef|hkern|missing-glyph|tref|vkern))(?=\\s|/?>)(([^\"'>]|\"[^\"]*\"|'[^']*')*)(/>)",
    "(?i)(<)((altGlyph|altGlyphDef|altGlyphItem|animateColor|animateTransform|cursor|font|font-face|font-face-format|font-face-name|font-face-src|font-face-uri|glyph|glyphRef|hkern|missing-glyph|tref|vkern))(?=\\s|/?>)(?:(([^\"'>]|\"[^\"]*\"|'[^']*')*)(>))?",
    "(</?)((\\w[^>\\s]*))(?<!/)", "((?: ?/)?>)", "(^[\\t ]+)?(?=<(?i:style)\\b(?!-))",
    "(?!\\G)([\\t ]*$\\n?)?", "(?i)(<)(style)(?=\\s|/?>)", "(?i)((<)/)(style)\\s*(>)",
    "\\G", "(>)", "(?=</(?i:style))", "(^[\\t ]+)?(?=<(?i:script)\\b(?!-))", "(<)((?i:script))\\b",
    "(/)((?i:script))(>)", "(?=/)", "((<))(?=/(?i:script))", "(?=</(?i:script))",
    "(^[\\t ]+)?(?=//)", "(?=</script)|\\n", "\\*/|(?=</script)", "(?i:(?=>|type(?=[=\\s])(?!\\s*=\\s*(''|\"\"|([\"']?)(text/(javascript(1\\.[0-5])?|x-javascript|jscript|livescript|(x-)?ecmascript|babel)|application/((?:(x-)?jav|(x-)?ecm)ascript)|module)[\"'>\\s]))))",
    "(?i:(?=type\\s*=\\s*([\"']?)text/(x-handlebars|(x-(handlebars-)?|ng-)?template|html)[\"'>\\s]))",
    "(?=(?i:type))", "(<)(?=/(?i:script))", "(?i)(<)(base|link|meta)(?=\\s|/?>)",
    "/?>", "(?i)(<)(noscript|title)(?=\\s|/?>)", "(?i)(</)(noscript|title)(?=\\s|/?>)",
    "(?i)(<)(col|hr|input)(?=\\s|/?>)", "(?i)(<)(address|article|aside|blockquote|body|button|caption|colgroup|datalist|dd|details|dialog|div|dl|dt|fieldset|figcaption|figure|footer|form|head|header|hgroup|html|h[1-6]|label|legend|li|main|map|menu|meter|nav|ol|optgroup|option|output|p|pre|progress|section|select|slot|summary|table|tbody|td|template|textarea|tfoot|th|thead|tr|ul)(?=\\s|/?>)",
    "(?i)(</)(address|article|aside|blockquote|body|button|caption|colgroup|datalist|dd|details|dialog|div|dl|dt|fieldset|figcaption|figure|footer|form|head|header|hgroup|html|h[1-6]|label|legend|li|main|map|menu|meter|nav|ol|optgroup|option|output|p|pre|progress|section|select|slot|summary|table|tbody|td|template|textarea|tfoot|th|thead|tr|ul)(?=\\s|/?>)",
    "(?i)(<)(area|br|wbr)(?=\\s|/?>)", "(?i)(<)(a|abbr|b|bdi|bdo|cite|code|data|del|dfn|em|i|ins|kbd|mark|q|rp|rt|ruby|s|samp|small|span|strong|sub|sup|time|u|var)(?=\\s|/?>)",
    "(?i)(</)(a|abbr|b|bdi|bdo|cite|code|data|del|dfn|em|i|ins|kbd|mark|q|rp|rt|ruby|s|samp|small|span|strong|sub|sup|time|u|var)(?=\\s|/?>)",
    "(?i)(<)(embed|img|param|source|track)(?=\\s|/?>)", "(?i)(<)(audio|canvas|iframe|object|picture|video)(?=\\s|/?>)",
    "(?i)(</)(audio|canvas|iframe|object|picture|video)(?=\\s|/?>)", "(?i)(<)((basefont|isindex))(?=\\s|/?>)",
    "(?i)(<)((center|frameset|noembed|noframes))(?=\\s|/?>)", "(?i)(</)((center|frameset|noembed|noframes))(?=\\s|/?>)",
    "(?i)(<)((acronym|big|blink|font|strike|tt|xmp))(?=\\s|/?>)", "(?i)(</)((acronym|big|blink|font|strike|tt|xmp))(?=\\s|/?>)",
    "(?i)(<)((frame))(?=\\s|/?>)", "(?i)(<)((applet))(?=\\s|/?>)", "(?i)(</)((applet))(?=\\s|/?>)",
    "(?i)(<)((dir|keygen|listing|menuitem|plaintext|spacer))(?=\\s|/?>)", "(?i)(</)((dir|keygen|listing|menuitem|plaintext|spacer))(?=\\s|/?>)",
    "(<)([A-Za-z][.0-9A-Z_a-z·À-ÖØ-öø-ͽͿ-῿‌‍‿⁀⁰-↏Ⰰ-⿯、-퟿豈-﷏ﷰ-�𐀀-\\x{EFFFF}]*-[-.0-9A-Z_a-z·À-ÖØ-öø-ͽͿ-῿‌‍‿⁀⁰-↏Ⰰ-⿯、-퟿豈-﷏ﷰ-�𐀀-\\x{EFFFF}]*)(?=\\s|/?>)",
    "(</)([A-Za-z][.0-9A-Z_a-z·À-ÖØ-öø-ͽͿ-῿‌‍‿⁀⁰-↏Ⰰ-⿯、-퟿豈-﷏ﷰ-�𐀀-\\x{EFFFF}]*-[-.0-9A-Z_a-z·À-ÖØ-öø-ͽͿ-῿‌‍‿⁀⁰-↏Ⰰ-⿯、-퟿豈-﷏ﷰ-�𐀀-\\x{EFFFF}]*)(?=\\s|/?>)",
    "(<\\?)(xml)", "(\\?>)",
  ]
}

///|
/// Number of patterns in this grammar
pub fn pattern_count() -> Int32 {
  112
}
