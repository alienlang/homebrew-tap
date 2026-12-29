class AlienMigrate < Formula
  desc "Zero-C Python (abi3) and Node.js (Node-API) migration tool in Pure Alien"
  homepage "https://github.com/alienlang/alien-migrate"
  version "0.2.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.2.0/alien-migrate-darwin-arm64.tar.gz"
    sha256 "6d9564292ab2afb471d343bdf1d7103d5766fecbd91a9c9d1342a6f5d8abe44b"
  elsif OS.linux? && Hardware::CPU.arch == :x86_64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.2.0/alien-migrate-linux-x86_64.tar.gz"
    sha256 "98225e906885a0707ce1d65915eac50ef8862407e2bbf883a954dd8f3f165ffd"
  elsif OS.linux? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.2.0/alien-migrate-linux-aarch64.tar.gz"
    sha256 "ac39cbb82761ad84e79725eb0121a451e5112875d4f1c51fbf5427f625edbe22"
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
      alien-migrate scan, verify, bench, and scorecard run standalone.
      alien-migrate build and render require an alienlang/alien toolchain
      (including alien-ir-verify and alien-render) built at the commit pinned
      in alien-migrate's ALIEN_REV, passed via --alien-dir or ALIEN_DIR.
    EOS
  end

  test do
    assert_equal "alien-migrate #{version}", shell_output("#{bin}/alien-migrate --version").strip
  end
end
