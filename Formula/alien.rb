class Alien < Formula
  desc "Alien compiler, script runner and formatter"
  homepage "https://github.com/alienlang/alien"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  if OS.mac? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien/releases/download/v0.1.0/alien-darwin-arm64.tar.gz"
    sha256 "e2c104b125a59862864d9eb95dff44890ed91425a1194cb9d85f8361033a2c36"
  elsif OS.linux? && Hardware::CPU.arch == :x86_64
    url "https://github.com/alienlang/alien/releases/download/v0.1.0/alien-linux-x86_64.tar.gz"
    sha256 "ca0ea4e080629a976ff5bd6c45430b612645f03e7d70b10c3e3da1799a8c30d8"
  elsif OS.linux? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien/releases/download/v0.1.0/alien-linux-aarch64.tar.gz"
    sha256 "98f40241e404b7ccefe373567fd803cdf6866932519466e9acc084757109a2ee"
  else
    odie "Alien requires Apple Silicon macOS or x86_64/ARM64 Linux"
  end

  def install
    # Homebrew already removed the archive's single alien/ directory.
    libexec.install "bin", "lib", "VERSION", "README.md", "LICENSE-APACHE", "LICENSE-MIT"
    bin.install_symlink Dir[libexec/"bin/*"]
  end

  test do
    assert_equal "alien v#{version}", shell_output("#{bin}/alien --version").strip
  end
end
