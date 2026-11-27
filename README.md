# Homebrew Tap for `libquaderno`

Official Homebrew tap for [libquaderno](https://github.com/sarraga/libquaderno) and the `qd` CLI for Fujitsu QUADERNO (Sony DPT) e-paper tablets.

## Install

```bash
brew tap sarraga/tap
brew install libquaderno
```

Or in a single command:

```bash
brew install sarraga/tap/libquaderno
```

This installs:
- `libquaderno` shared library, C11/C++17 headers, `pkg-config` (`libquaderno.pc`), and CMake package config
- `qd` CLI binary, `qd(1)` man page, and zsh/bash live path completions

## Upgrade

```bash
brew update
brew upgrade libquaderno
```
