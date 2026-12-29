class AlienHarness < Formula
  desc "Supervised multi-agent coding harness in Pure Alien"
  homepage "https://github.com/alienlang/alien-harness"
  version "0.7.2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-harness/releases/download/v0.7.2/alien-harness-darwin-arm64.tar.gz"
    sha256 "506e40a1aa0f7dea65cb540f5f67575901688825c9f747c11d806f0e6f3c1b0c"
  elsif OS.linux? && Hardware::CPU.arch == :x86_64
    url "https://github.com/alienlang/alien-harness/releases/download/v0.7.2/alien-harness-linux-x86_64.tar.gz"
    sha256 "9e08b24aba02c5ee4442d8636dcecce193227a3280fbc1c3c60ba69e194964ef"
  elsif OS.linux? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-harness/releases/download/v0.7.2/alien-harness-linux-aarch64.tar.gz"
    sha256 "120b8c155e134f0921724c358f4c1c460b4ece46f7a459ba8d2be67da3236dc7"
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
