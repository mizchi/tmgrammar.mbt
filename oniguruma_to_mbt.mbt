///| Oniguruma to ES - MoonBit implementation
/// Converts Oniguruma regex patterns to JavaScript RegExp compatible patterns
/// Based on https://github.com/slevithan/oniguruma-to-es

///|
/// Convert an Oniguruma pattern to JavaScript RegExp details
///
/// Parameters:
/// - pattern: The Oniguruma regex pattern string
/// - flags: Optional flags string (e.g., "im")
/// - target: Target ES version (ES2018, ES2024, ES2025)
///
/// Returns:
/// - Ok(RegExpDetails) containing the JS pattern and flags
/// - Err(String) if parsing fails
pub fn to_regexp_details(
  pattern : String,
  flags? : String = "",
  target? : Target = ES2024,
) -> Result[RegExpDetails, String] {
  match parse(pattern, flags) {
    Err(e) => Err(e)
    Ok(regex) => Ok(generate(regex, target))
  }
}

///|
/// Convert an Oniguruma pattern to a JavaScript pattern string
///
/// This is a convenience function that returns just the pattern string.
/// For full control, use to_regexp_details instead.
pub fn to_pattern(
  pattern : String,
  flags? : String = "",
  target? : Target = ES2024,
) -> Result[String, String] {
  match to_regexp_details(pattern, flags~, target~) {
    Err(e) => Err(e)
    Ok(details) => Ok(details.pattern)
  }
}
