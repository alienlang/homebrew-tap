class AlienHarness < Formula
  desc "Supervised multi-agent coding harness in Pure Alien"
  homepage "https://github.com/alienlang/alien-harness"
  version "0.8.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-harness/releases/download/v0.8.0/alien-harness-darwin-arm64.tar.gz"
    sha256 "c346d8c438e10333832d6bba55282ecb642e7442929877488543d50f312bb728"
  elsif OS.linux? && Hardware::CPU.arch == :x86_64
    url "https://github.com/alienlang/alien-harness/releases/download/v0.8.0/alien-harness-linux-x86_64.tar.gz"
    sha256 "59cb5e6d90acb1cca412f2610ca3c6a4acb5185f62508fa809e72bc34adc5cea"
  elsif OS.linux? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-harness/releases/download/v0.8.0/alien-harness-linux-aarch64.tar.gz"
    sha256 "a803d2225f43c66bcb2a2e5e702de266409c276d3b093825edec410cb554a2b2"
  else
    odie "alien-harness requires Apple Silicon macOS or x86_64/ARM64 Linux"
  end

  def install
    # Homebrew already removed the archive's single alien-harness/ directory.
    libexec.install "bin", "VERSION", "README.md", "LICENSE"
    bin.install_symlink libexec/"bin/alien-harness"
    bin.install_symlink libexec/"bin/alien-sandbox" if (libexec/"bin/alien-sandbox").exist?
  end

  test do
    assert_equal "alien-harness #{version}", shell_output("#{bin}/alien-harness --version").strip
    assert_predicate libexec/"bin/alien-sandbox", :executable? if OS.linux?
  end
end
