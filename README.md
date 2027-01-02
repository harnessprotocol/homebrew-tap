# Homebrew tap for HarnessKit

[HarnessKit](https://github.com/harnessprotocol/harness-kit) keeps the setup of your AI coding tools (skills, MCP servers, plugins and instructions) in one `harness.yaml`.

## Install

Command line tool, for macOS and Linux:

```bash
brew install harnessprotocol/tap/harness-kit
```

Desktop app, for macOS on Apple silicon:

```bash
brew install --cask harnessprotocol/tap/harness-kit
```

## Nightly builds

Built each night from `main`, for testing:

```bash
brew install harnessprotocol/tap/harness-kit-nightly
brew install --cask harnessprotocol/tap/harness-kit@nightly
```

## Changes and problems

The release workflow in harness-kit writes the files in `Formula/` and `Casks/`, so edits made here are overwritten. Send changes and [report problems](https://github.com/harnessprotocol/harness-kit/issues) there.
