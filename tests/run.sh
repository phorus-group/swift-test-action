#!/bin/bash
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
work="$(mktemp -d "$here/work.XXXXXX")"
trap 'rm -rf "$work"' EXIT
fail=0

check() {
  local name="$1"
  shift
  if "$@"; then echo "ok   $name"; else echo "FAIL $name"; fail=1; fi
}

if FIXTURE_FAIL=1 SUMMARY="$work/red.md" OUTPUT_DIR="$work/red" PACKAGES="$here/fixture" "$here/../scripts/test.sh" > /dev/null 2>&1; then
  check "a failing test fails the script" false
else
  check "a failing test fails the script" true
fi
check "the summary marks the package as failed" grep -q "| $here/fixture | failed |" "$work/red.md"

if xcrun --find xctest > /dev/null 2>&1; then
  SUMMARY="$work/green.md" OUTPUT_DIR="$work/green" PACKAGES="$here/fixture" "$here/../scripts/test.sh" > /dev/null 2>&1
  check "the summary marks the package as passed" grep -q "| $here/fixture | passed |" "$work/green.md"
  check "the JUnit file is written" test -s "$work/green/$(printf '%s' "$here/fixture" | tr '/.' '--').xml"
  check "the coverage file is written" test -s "$work/green/$(printf '%s' "$here/fixture" | tr '/.' '--')-coverage.json"
else
  echo "skip the green run, XCTest needs full Xcode"
fi

exit "$fail"
