# homebrew-sanfuclaw

Homebrew tap for [sanfuclaw](https://github.com/sanfuyee/sanfuclaw) — a
local-first personal AI agent.

## Install

```bash
brew tap sanfuyee/sanfuclaw
brew install sanfuclaw
```

Then run the interactive setup wizard:

```bash
sanfuclaw setup
```

…and start chatting:

```bash
sanfuclaw start
```

## Supported platforms

| Platform | Status |
|---|---|
| macOS (Apple Silicon — M1/M2/M3/M4) | ✅ |
| Linux (x86_64) | ✅ |
| macOS (Intel) | ❌ — install from source per [docs/developers.md](https://github.com/sanfuyee/sanfuclaw/blob/main/docs/developers.md) |
| Windows | ❌ — `brew` itself isn't a Windows installer; use the binary from [Releases](https://github.com/sanfuyee/sanfuclaw/releases) directly |

## Update

```bash
brew update
brew upgrade sanfuclaw
```

## Uninstall

```bash
brew uninstall sanfuclaw          # remove the binary
brew untap sanfuyee/sanfuclaw     # forget the tap entirely

rm -rf ~/.sanfuclaw/              # optional: drop config / sessions / credentials
```

## Issues

Tap-related issues (formula bugs, install errors): file here.

App bugs / feature requests: file in the
[main repo](https://github.com/sanfuyee/sanfuclaw/issues).

## License

The formula in this repo is licensed MIT (matching the main project).
