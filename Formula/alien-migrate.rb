class AlienMigrate < Formula
  desc "Zero-C Python (abi3), Node.js (N-API), and WebAssembly migration tool in Pure Alien"
  homepage "https://github.com/alienlang/alien-migrate"
  version "0.7.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.7.0/alien-migrate-darwin-arm64.tar.gz"
    sha256 "103c64647502993e5c680ea48f35dc4d876b734fb42174aa701c9979da7bd057"
  elsif OS.linux? && Hardware::CPU.arch == :x86_64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.7.0/alien-migrate-linux-x86_64.tar.gz"
    sha256 "8dd5130e423ff36240c65076c3ffb064c2b3ec8b3e67ba48eb13bff6c05e52dc"
  elsif OS.linux? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.7.0/alien-migrate-linux-aarch64.tar.gz"
    sha256 "d6fb16334293040c1f63786d6291e97c9641ffb0d735530830bce105c6e55da5"
  else
    odie "alien-migrate requires Apple Silicon macOS or x86_64/ARM64 Linux"
  end

  def install
    # Homebrew already removed the archive's single alien-migrate/ directory.
    libexec.install "bin", "VERSION", "README.md", "LICENSE"
    bin.install_symlink libexec/"bin/alien-migrate"
  end

  def caveats
    <<~EOS
      alien-migrate scan, init, verify, bench, pack, and scorecard run standalone.
      alien-migrate build and render require an alienlang/alien toolchain
      (including alien-ir-verify and alien-render) built at the commit pinned
      in alien-migrate's ALIEN_REV, passed via --alien-dir or ALIEN_DIR.
    EOS
  end

  test do
    assert_equal "alien-migrate #{version}", shell_output("#{bin}/alien-migrate --version").strip
  end
end
