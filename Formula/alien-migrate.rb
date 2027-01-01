class AlienMigrate < Formula
  desc "Zero-C Python (abi3), Node.js (N-API), and WebAssembly migration tool in Pure Alien"
  homepage "https://github.com/alienlang/alien-migrate"
  version "0.8.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.8.0/alien-migrate-darwin-arm64.tar.gz"
    sha256 "39a1063f0da53d636d0ea4dc88fa17d6197d94a5eb701996312d94e14ca713ec"
  elsif OS.linux? && Hardware::CPU.arch == :x86_64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.8.0/alien-migrate-linux-x86_64.tar.gz"
    sha256 "0551f6ac847d05edd536ffd8f31c3d5aa9c2a077271d48a87ac79ad5a49bfc2e"
  elsif OS.linux? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.8.0/alien-migrate-linux-aarch64.tar.gz"
    sha256 "cea793c1d4084d5c0b92e5e7f04c151116ae4326a88e13205f5e33a7b54826e7"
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
