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
      url "https://github.com/spacefast/cli/releases/download/v0.15.0/spacefast-darwin-arm64.tar.gz"
      sha256 "ca93d560cfd32cbbd49532c14d1e1babe9a3af43e1d5f5d32d4c01579b089ec2"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.15.0/spacefast-darwin-x64.tar.gz"
      sha256 "f4d563b1f996e0796f06a622157337280937b5771f7d81c599db8defc202197b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacefast/cli/releases/download/v0.15.0/spacefast-linux-arm64.tar.gz"
      sha256 "63851194744f1c416af499e8f6a7f006b788a21a3a580412dd0250f5ea1e1b4e"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.15.0/spacefast-linux-x64.tar.gz"
      sha256 "cb501b883ce43763a4cd118ee2679c0ac896bfee1e858412a5917bd10a88be8e"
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
