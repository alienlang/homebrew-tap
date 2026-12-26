# Alien Homebrew Tap

This tap packages the [Alien compiler, script runner and formatter](https://github.com/alienlang/alien) for Apple Silicon Macs and Linux on x86-64 or ARM64. On macOS, use macOS 14 or later with the Xcode Command Line Tools.

[Formula/alien.rb](Formula/alien.rb) selects a prebuilt toolchain from the [official releases](https://github.com/alienlang/alien/releases). Its SHA-256 checksums come from the release's `SHA256SUMS.txt` file. Homebrew keeps the bundled library beside the tools in `libexec`.

## Usage

```sh
brew install alienlang/tap/alien
```

## Repository Guardrails and Verification

This repository uses the canonical Alien trusted hook snapshot, Pure-Alien
pre-push gate (`tools/scripts/check_pre_push.aln`), and trusted-base CI gate
(`.github/workflows/pre-push-gate.yml`, mirrored at `tools/ci/pre-push-gate.yml`)
pinned to `ALIEN_REV`.

- `.alien-repo.sexp` explicitly allowlists `Formula/*.rb` for Homebrew Ruby
  formulas while keeping all other scripts and checks in Pure Alien.
- Install hooks and run local checks against an `alienlang/alien` checkout at
  `ALIEN_REV`:

```sh
make ALIEN_DIR=../alien install-hooks
make ALIEN_DIR=../alien check
make ALIEN_DIR=../alien test
```
