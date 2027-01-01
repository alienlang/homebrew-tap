class Alien < Formula
  desc "Alien compiler, script runner and formatter"
  homepage "https://github.com/alienlang/alien"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  if OS.mac? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien/releases/download/v0.1.2/alien-darwin-arm64.tar.gz"
    sha256 "66331e6d8ed34155c2f110b0856ccac6b2a218a751e6abf4a5ad84d17a05be07"
  elsif OS.linux? && Hardware::CPU.arch == :x86_64
    url "https://github.com/alienlang/alien/releases/download/v0.1.2/alien-linux-x86_64.tar.gz"
    sha256 "42a36bc6ee2b3e0099255f48d0d9433597ab3711a5af30bb559634a6285f7323"
  elsif OS.linux? && Hardware::CPU.arch == :arm64
    url "https://github.com/alienlang/alien/releases/download/v0.1.2/alien-linux-aarch64.tar.gz"
    sha256 "1dc10fdd7be8af1e7db7018e7bfeab6d1e427a5f3c7b406b81ec15baeb76c4e9"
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
