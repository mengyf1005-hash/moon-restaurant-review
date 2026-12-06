#!/bin/sh
# Validation for the one-sentence Moon restaurant review entry.
#
# What gets verified here:
#   * line.txt holds one sentence (146 chars, no trailing newline)
#   * the sentence ends with a single period
#   * main.ts reproduces line.txt exactly, deterministically
#   * the produced entry.txt is 146 chars
#   * no personal-information patterns appear in the entry files
set -eu
cd "$(dirname "$0")"

passed=0
die() { printf 'FAIL: %s\n' "$1" >&2; exit 1; }
note() { passed=$((passed + 1)); printf 'PASS [%d] %s\n' "$passed" "$1"; }

# --- line.txt shape: one line, no trailing newline, within 1-240 chars ---
newline_count=$(wc -l < line.txt)
if [ "$newline_count" -ne 0 ]; then
  die "line.txt must end without a newline (wc -l reported $newline_count)"
fi
len=$(python3 -c "import sys; print(len(open('line.txt', encoding='utf-8').read()))")
case "$len" in
  ''|*[!0-9]*) die "could not measure line.txt length" ;;
esac
if [ "$len" -lt 1 ] || [ "$len" -gt 240 ]; then
  die "line.txt is $len chars; the limit is 1-240"
fi
note "line.txt is $len chars on a single line with no trailing newline"

# --- exactly one sentence, ending in a period ---
python3 - << 'PYEOF'
import pathlib
import sys

body = pathlib.Path("line.txt").read_text(encoding="utf-8")
terminators = sum(body.count(mark) for mark in ".!?")
if terminators != 1:
    print(f"FAIL: found {terminators} sentence terminators, expected exactly 1", file=sys.stderr)
    sys.exit(1)
if not body.endswith("."):
    print("FAIL: the sentence must end with a period", file=sys.stderr)
    sys.exit(1)
print("PASS: exactly one sentence, ending in '.'")
PYEOF
passed=$((passed + 1))

# --- main.ts output: matches line.txt, identical across two runs ---
first_run=/tmp/moon-check-a
second_run=/tmp/moon-check-b
rm -rf "$first_run" "$second_run"
MAKEFUN_OUTPUT_DIR="$first_run" node main.ts
MAKEFUN_OUTPUT_DIR="$second_run" node main.ts
cmp -s "$first_run/entry.txt" "$second_run/entry.txt" \
  || die "two runs of main.ts produced different output"
cmp -s "$first_run/entry.txt" line.txt \
  || die "main.ts output does not match line.txt byte for byte"
note "main.ts output matches line.txt and is identical across two runs"

# --- entry.txt: valid UTF-8, 146 chars, single line, non-blank ---
python3 - "$first_run/entry.txt" << 'PYEOF'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
text = path.read_text(encoding="utf-8")
if len(text) != 146:
    print(f"FAIL: entry.txt is {len(text)} chars, expected 146", file=sys.stderr)
    sys.exit(1)
if not text.strip():
    print("FAIL: entry.txt is blank", file=sys.stderr)
    sys.exit(1)
if "\n" in text or "\r" in text:
    print("FAIL: entry.txt must be a single line", file=sys.stderr)
    sys.exit(1)
print("PASS: entry.txt is 146 chars, UTF-8, single line")
PYEOF
passed=$((passed + 1))

# --- no personal information in the entry files ---
leak_pattern='[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}|1[3-9][0-9]{9}|[0-9]{3}-[0-9]{4}-[0-9]{4}|[1-9A-HJ-NP-Za-km-z]{32,44}|passport|seed phrase|bilibili|douyin|gmail'
if grep -r -i -E "$leak_pattern" line.txt main.ts README.md BRIEF.md > /dev/null 2>&1; then
  grep -r -i -E "$leak_pattern" line.txt main.ts README.md BRIEF.md >&2 || true
  die "personal-information pattern found in entry files"
fi
note "no personal-information patterns in entry files"

printf 'ALL %d CHECKS PASSED\n' "$passed"
