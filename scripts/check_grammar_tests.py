#!/usr/bin/env python3
"""Run every MoonBit test and check the documented unsupported grammar cases."""

import json
from pathlib import Path
import re
import subprocess
import sys


known_cases_file = Path(__file__).with_name("known-unsupported-patterns.txt")
known_cases = set(known_cases_file.read_text().splitlines())
run = subprocess.run(
    ["moon", "test", "--test-failure-json", "--target", sys.argv[1]],
    stdout=subprocess.PIPE,
    stderr=subprocess.STDOUT,
    text=True,
    check=False,
)
print(run.stdout, end="")

failed_cases = set()
for line in run.stdout.splitlines():
    if not line.startswith('{"package":'):
        continue
    failure = json.loads(line)
    if not failure["package"].startswith("mizchi/tmgrammar/grammars/") or not failure[
        "message"
    ].endswith("FAILED: Failed to convert pattern"):
        sys.exit("Unexpected MoonBit test failure.")
    failed_cases.add(failure["test_name"])

summary = re.search(r"^Total tests: (\d+), passed: (\d+), failed: (\d+)\.", run.stdout, re.M)
if not summary or run.returncode != (2 if failed_cases else 0):
    sys.exit("MoonBit did not complete the test suite.")
if int(summary[3]) != len(failed_cases):
    sys.exit("A test failure did not have a unique test report.")
if failed_cases != known_cases:
    for label, cases in (
        ("New failures", failed_cases - known_cases),
        ("Now passing", known_cases - failed_cases),
    ):
        if cases:
            print(f"{label}:\n" + "\n".join(sorted(cases)), file=sys.stderr)
    sys.exit(1)
print(f"Verified {len(known_cases)} known unsupported grammar patterns.")
