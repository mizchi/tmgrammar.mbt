#!/usr/bin/env node
// Extract regex patterns from TextMate grammar JSON files
// and generate MoonBit test files

const fs = require('fs');
const path = require('path');

function extractPatterns(obj, patterns = new Set()) {
  if (!obj || typeof obj !== 'object') return patterns;

  // Extract match patterns
  if (typeof obj.match === 'string') {
    patterns.add(obj.match);
  }

  // Extract begin/end patterns
  if (typeof obj.begin === 'string') {
    patterns.add(obj.begin);
  }
  if (typeof obj.end === 'string') {
    patterns.add(obj.end);
  }
  if (typeof obj.while === 'string') {
    patterns.add(obj.while);
  }

  // Recurse into arrays and objects
  if (Array.isArray(obj)) {
    for (const item of obj) {
      extractPatterns(item, patterns);
    }
  } else {
    for (const key of Object.keys(obj)) {
      if (key !== 'match' && key !== 'begin' && key !== 'end' && key !== 'while') {
        extractPatterns(obj[key], patterns);
      }
    }
  }

  return patterns;
}

function escapeForMoonBit(str) {
  // Escape backslashes and quotes for MoonBit string literals
  return str
    .replace(/\\/g, '\\\\')
    .replace(/"/g, '\\"')
    .replace(/\n/g, '\\n')
    .replace(/\r/g, '\\r')
    .replace(/\t/g, '\\t');
}

function generateTestName(pattern, index) {
  // Generate a short descriptive name
  const short = pattern.substring(0, 30).replace(/[^a-zA-Z0-9]/g, '_');
  return `pattern_${index}_${short}`;
}

function generateMoonBitTest(langName, patterns) {
  const lines = [
    `///| Auto-generated tests for ${langName} TextMate grammar patterns`,
    `///  Generated from ${langName}.tmLanguage.json`,
    '',
  ];

  let index = 0;
  for (const pattern of patterns) {
    // Skip very long patterns (likely to be complex)
    if (pattern.length > 500) continue;

    // Skip patterns with backreferences for now (may need tm_grammar mode)
    // if (/\\[1-9]/.test(pattern)) continue;

    const testName = generateTestName(pattern, index);
    const escaped = escapeForMoonBit(pattern);

    lines.push(`test "${langName}: ${testName}" {`);
    lines.push(`  let pattern = "${escaped}"`);
    lines.push(`  let result = @lib.to_pattern(pattern)`);
    lines.push(`  match result {`);
    lines.push(`    Ok(_) => ()`);
    lines.push(`    Err(e) => {`);
    lines.push(`      println("Pattern: \\{pattern}")`);
    lines.push(`      println("Error: \\{e}")`);
    lines.push(`      fail!("Failed to convert pattern")`);
    lines.push(`    }`);
    lines.push(`  }`);
    lines.push(`}`);
    lines.push('');

    index++;
  }

  return lines.join('\n');
}

function processGrammar(grammarPath, outputDir) {
  const content = fs.readFileSync(grammarPath, 'utf-8');
  const grammar = JSON.parse(content);

  const langName = path.basename(path.dirname(grammarPath));
  const patterns = extractPatterns(grammar);

  console.log(`${langName}: ${patterns.size} patterns extracted`);

  // Generate test file
  const testContent = generateMoonBitTest(langName, patterns);
  const testPath = path.join(outputDir, `${langName}_test.mbt`);
  fs.writeFileSync(testPath, testContent);

  // Generate moon.pkg.json
  const pkgJson = {
    "import": [
      { "path": "mizchi/oniguruma_to_mbt", "alias": "lib" }
    ]
  };
  const pkgPath = path.join(outputDir, 'moon.pkg.json');
  fs.writeFileSync(pkgPath, JSON.stringify(pkgJson, null, 2));

  return patterns.size;
}

// Main
const grammarsDir = path.join(__dirname, '..', 'grammars');
const languages = fs.readdirSync(grammarsDir).filter(f => {
  const stat = fs.statSync(path.join(grammarsDir, f));
  return stat.isDirectory();
});

let totalPatterns = 0;
for (const lang of languages) {
  const langDir = path.join(grammarsDir, lang);
  const grammarFile = fs.readdirSync(langDir).find(f => f.endsWith('.tmLanguage.json'));

  if (grammarFile) {
    const grammarPath = path.join(langDir, grammarFile);
    totalPatterns += processGrammar(grammarPath, langDir);
  }
}

console.log(`\nTotal: ${totalPatterns} patterns across ${languages.length} languages`);
