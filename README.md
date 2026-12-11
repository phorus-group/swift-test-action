# swift-test-action

[![GitHub license](https://img.shields.io/badge/license-Apache%20License%202.0-blue.svg?style=flat)](https://www.apache.org/licenses/LICENSE-2.0)

GitHub Action that runs the tests of Swift packages or of an Xcode project on a macOS runner and
reports them.

---

## Table of contents

- [Usage](#usage)
- [Inputs](#inputs)
- [Building and contributing](#building-and-contributing)

---

## Usage

```yaml
- uses: phorus-group/swift-test-action@main
  with:
    working-directory: app
    packages: . Tools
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

Run the tests with `tests/run.sh`.

## Authors and acknowledgment

Developed and maintained by the [Phorus Group](https://phorus.group) team.
