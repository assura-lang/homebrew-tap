# Homebrew formula for Assura - contract-first AI-native language compiler
#
# This formula installs pre-built binaries from GitHub releases.
# Update the version, URLs, and SHA256 hashes when a new release is tagged.
class Assura < Formula
  desc "Contract-first AI-native language that transpiles to Rust"
  homepage "https://github.com/assura-lang/assura"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/assura-lang/assura/releases/download/v#{version}/assura-aarch64-apple-darwin.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/assura-lang/assura/releases/download/v#{version}/assura-x86_64-apple-darwin.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    url "https://github.com/assura-lang/assura/releases/download/v#{version}/assura-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "assura"
  end

  test do
    assert_match "assura", shell_output("#{bin}/assura --help")
  end
end