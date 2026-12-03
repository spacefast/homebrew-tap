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
      url "https://github.com/spacefast/cli/releases/download/v0.12.0/spacefast-darwin-arm64.tar.gz"
      sha256 "bf971e95160bfea55c9d414ca5e5edf98aba4c1ab1cfbebba24b48fca0198cce"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.12.0/spacefast-darwin-x64.tar.gz"
      sha256 "a40867fde7d1e34e6cd41cf12320139f10e8a1547f671b5399f1ec3446ce822b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacefast/cli/releases/download/v0.12.0/spacefast-linux-arm64.tar.gz"
      sha256 "9ba67eee0e65b9142afe732701ff429516b4ec515caa374defdc4747c3374631"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.12.0/spacefast-linux-x64.tar.gz"
      sha256 "0239b4fc1246a3f81c1e363a34caaf8b85b268929ce9cc3ccf43985184db95f6"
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
