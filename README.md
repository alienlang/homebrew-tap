# Alien Homebrew Tap

This tap packages the [Alien compiler, script runner and formatter](https://github.com/alienlang/alien) for Apple Silicon Macs and Linux on x86-64 or ARM64. On macOS, use macOS 14 or later with the Xcode Command Line Tools.

[Formula/alien.rb](Formula/alien.rb) selects a prebuilt toolchain from the [official releases](https://github.com/alienlang/alien/releases). Its SHA-256 checksums come from the release's `SHA256SUMS.txt` file. Homebrew keeps the bundled library beside the tools in `libexec`.
