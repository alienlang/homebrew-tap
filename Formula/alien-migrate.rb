class AlienMigrate < Formula
  desc "Zero-C Python (abi3), Node.js (N-API), and WebAssembly migration tool in Pure Alien"
  homepage "https://github.com/alienlang/alien-migrate"
  version "0.3.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.3.0/alien-migrate-darwin-arm64.tar.gz"
    sha256 "1f55e7b780a5c6d86b4b125f665202ea7ecf909a2128a500f8bfc0ff5242932c"
  elsif OS.linux? && Hardware::CPU.arch == :x86_64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.3.0/alien-migrate-linux-x86_64.tar.gz"
    sha256 "e422152e89546cb58ce4a0c18431ddc6808c84bce2ccade624427efaebc8564a"
  elsif OS.linux? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.3.0/alien-migrate-linux-aarch64.tar.gz"
    sha256 "4b38d0e599eb0c745ce44bbc3daeb4376475852be6afd25256db67ce24fc6bc2"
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
