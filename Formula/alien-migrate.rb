class AlienMigrate < Formula
  desc "Zero-C Python (abi3), Node.js (N-API), and WebAssembly migration tool in Pure Alien"
  homepage "https://github.com/alienlang/alien-migrate"
  version "0.6.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.6.0/alien-migrate-darwin-arm64.tar.gz"
    sha256 "4ea6960397922d17541730caa79a45ee4cca1c16a3ceb6ad5d0255e14eefa567"
  elsif OS.linux? && Hardware::CPU.arch == :x86_64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.6.0/alien-migrate-linux-x86_64.tar.gz"
    sha256 "d308b601ed7f431c2d32d19feb36b511c34548c5193627c02a3f58624a1aabe3"
  elsif OS.linux? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien-migrate/releases/download/v0.6.0/alien-migrate-linux-aarch64.tar.gz"
    sha256 "7ab40b681b64698630abe7333d373251990d07c14915394a2ae236021690d433"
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
