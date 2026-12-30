class AlienMigrate < Formula
  desc "Zero-C Python (abi3), Node.js (N-API), and WebAssembly migration tool in Pure Alien"
  homepage "https://github.com/alienlang/alien-migrate"
  version "0.5.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.5.0/alien-migrate-darwin-arm64.tar.gz"
    sha256 "2a2bf1379cf444c7e324f5e376436db3e78adad5b82b72208766d35c013c4a95"
  elsif OS.linux? && Hardware::CPU.arch == :x86_64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.5.0/alien-migrate-linux-x86_64.tar.gz"
    sha256 "e26bdb6ce8cf04a572e873ab033362f753195f26033617185e0a80c5894443d5"
  elsif OS.linux? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.5.0/alien-migrate-linux-aarch64.tar.gz"
    sha256 "b5db0767b73dd3660d2d1b378424029ecabf01937666e8525199a823952a6718"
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
