class AlienHarness < Formula
  desc "Supervised multi-agent coding harness in Pure Alien"
  homepage "https://github.com/alienlang/alien-harness"
  version "0.6.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-harness/releases/download/v0.6.0/alien-harness-darwin-arm64.tar.gz"
    sha256 "13b2931420dad1b7b753172a6ad606803e3d5751b49b8a9bcec3f48b5e28eba1"
  elsif OS.linux? && Hardware::CPU.arch == :x86_64
    url "https://github.com/alienlang/alien-harness/releases/download/v0.6.0/alien-harness-linux-x86_64.tar.gz"
    sha256 "9214df2dec714f88d7c7c64dfac2cbe21be7a875c7689a959b3470fb6f602b46"
  elsif OS.linux? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-harness/releases/download/v0.6.0/alien-harness-linux-aarch64.tar.gz"
    sha256 "0409fa7770613c0e1c610634e3cd664321775772aa27895303e523df9578d7cc"
  else
    odie "alien-harness requires Apple Silicon macOS or x86_64/ARM64 Linux"
  end

  def install
    # Homebrew already removed the archive's single alien-harness/ directory.
    libexec.install "bin", "VERSION", "README.md", "LICENSE"
    bin.install_symlink libexec/"bin/alien-harness"
  end

  test do
    assert_equal "alien-harness #{version}", shell_output("#{bin}/alien-harness --version").strip
  end
end
