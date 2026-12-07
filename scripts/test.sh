#!/bin/bash
set -uo pipefail

summary="${SUMMARY:-/dev/null}"
output="${OUTPUT_DIR:-test-results}"
mkdir -p "$output"
output="$(cd "$output" && pwd)"
read -r -a packages <<< "${PACKAGES:-.}"
failed=0

{
  echo "## Swift tests"
  echo "| Package | Result |"
  echo "| --- | --- |"
} >> "$summary"

if [ -n "${XCODE_PROJECT:-}" ]; then
  result=passed
  xcodebuild test -project "$XCODE_PROJECT" -scheme "$XCODE_SCHEME" -enableCodeCoverage YES \
    -resultBundlePath "$output/tests.xcresult" CODE_SIGNING_ALLOWED=NO || { result=failed; failed=1; }
  echo "| $XCODE_PROJECT | $result |" >> "$summary"
  exit "$failed"
fi

for package in "${packages[@]}"; do
  name="$(printf '%s' "$package" | tr '/.' '--')"
  result=passed
  if swift test --package-path "$package" --enable-code-coverage --parallel --xunit-output "$output/$name.xml"; then
    coverage="$(swift test --package-path "$package" --show-codecov-path)"
    cp "$coverage" "$output/$name-coverage.json"
  else
    result=failed
    failed=1
  fi
  echo "| $package | $result |" >> "$summary"
done

exit "$failed"
