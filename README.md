# Alien Homebrew Tap

This tap packages the [Alien compiler, script runner and formatter](https://github.com/alienlang/alien), the [alien-harness multi-agent coding harness](https://github.com/alienlang/alien-harness), and the [alien-migrate zero-C Python/Node.js migration tool](https://github.com/alienlang/alien-migrate) for Apple Silicon Macs and Linux on x86-64 or ARM64. On macOS, use macOS 14 or later with the Xcode Command Line Tools.

- [Formula/alien.rb](Formula/alien.rb) selects a prebuilt toolchain from the [Alien releases](https://github.com/alienlang/alien/releases).
- [Formula/alien-harness.rb](Formula/alien-harness.rb) selects a prebuilt static binary from the [alien-harness releases](https://github.com/alienlang/alien-harness/releases).
- [Formula/alien-migrate.rb](Formula/alien-migrate.rb) selects a prebuilt binary from the [alien-migrate releases](https://github.com/alienlang/alien-migrate/releases) (`build` and `render` require an `alienlang/alien` toolchain built at `alien-migrate`'s pinned `ALIEN_REV`, passed via `--alien-dir` or `ALIEN_DIR`).

All SHA-256 checksums come from each release's `SHA256SUMS.txt` file. Homebrew keeps bundled files in `libexec` and symlinks executables into `bin`.

## Usage

```sh
brew install alienlang/tap/alien
brew install alienlang/tap/alien-harness
brew install alienlang/tap/alien-migrate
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
