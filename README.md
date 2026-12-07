# swift-test-action

[![GitHub license](https://img.shields.io/badge/license-Apache%20License%202.0-blue.svg?style=flat)](https://www.apache.org/licenses/LICENSE-2.0)

GitHub Action that runs the tests of Swift packages or of an Xcode project on a macOS runner and
reports them.

---

## Table of contents

- [What this action does](#what-this-action-does)
- [Usage](#usage)
- [Inputs](#inputs)
- [Building and contributing](#building-and-contributing)

---

## What this action does

- Runs `swift test --enable-code-coverage --parallel` for each package of `packages`, with the JUnit result in
  `<package>.xml` and the coverage in `<package>-coverage.json`.
- With `xcode-project`, runs `xcodebuild test` with the scheme of `xcode-scheme` and coverage on.
- Writes one row per package to the step summary, and the JUnit results through
  `test-summary/action@v2`.
- Sends the coverage files to Codecov when `codecov-token` is set.
- Fails when a package fails. The other packages still run.

`swift test` needs the XCTest of full Xcode, which the hosted macOS runners have.

## Usage

```yaml
- uses: phorus-group/swift-test-action@main
  with:
    working-directory: app
    packages: . CompatCheck
    codecov-token: ${{ secrets.CODECOV_TOKEN }}
```

## Inputs

| Input | Default | What it sets |
|---|---|---|
| `working-directory` | `.` | Directory the package paths are relative to |
| `packages` | `.` | Package paths for `swift test` |
| `xcode-project` | | Xcode project, which switches to `xcodebuild test` |
| `xcode-scheme` | | Scheme of the Xcode project |
| `codecov-token` | | Codecov token, empty skips the upload |

## Building and contributing

`tests/run.sh` runs the test script on the fixture package in `tests/fixture`. Its green run needs
full Xcode.

## Authors and acknowledgment

Developed and maintained by the [Phorus Group](https://phorus.group) team.
