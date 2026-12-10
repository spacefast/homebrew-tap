class Spacefast < Formula
  desc "Command-line interface for publishing and managing Spacefast spaces"
  homepage "https://spacefast.com"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/spacefast/cli/releases/download/v0.17.0/spacefast-darwin-arm64.tar.gz"
      sha256 "da5243e53b219a249403e82f69c846a06046bb37b97d9048026bdeb2264cf17f"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.17.0/spacefast-darwin-x64.tar.gz"
      sha256 "d5aaa0cbb77dfc8ff56fa8e0313fd1bfc78838f75d3438cb3cd76d21c5f07c41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacefast/cli/releases/download/v0.17.0/spacefast-linux-arm64.tar.gz"
      sha256 "3b67068308dd0747091d1bce731c69fe8620a1774bfd64d9f7177b1790a515ad"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.17.0/spacefast-linux-x64.tar.gz"
      sha256 "258f535a2545bd8a33df9bbb38c81b0db68322ee89d20a97a35bf7c4ca2afa17"
    end
  end

  def install
    # The executable loads its payload from the sibling lib/ directory, so keep
    # them together in libexec and expose only the entrypoints on PATH.
    libexec.install "spacefast", "lib"
    bin.install_symlink libexec/"spacefast"
    bin.install_symlink libexec/"spacefast" => "sf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spacefast --version")
    assert_match version.to_s, shell_output("#{bin}/sf --version")
  end
end
