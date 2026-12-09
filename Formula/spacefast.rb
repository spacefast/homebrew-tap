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
      url "https://github.com/spacefast/cli/releases/download/v0.16.0/spacefast-darwin-arm64.tar.gz"
      sha256 "7a1376ef30ff0e9238ef8d4e92c6c1871f9b12204034f38921a1afc4655c69d3"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.16.0/spacefast-darwin-x64.tar.gz"
      sha256 "21a6951316860e41836ced1af657cb771fe4afb30203a5b07a0c1b6c1b6e6e78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacefast/cli/releases/download/v0.16.0/spacefast-linux-arm64.tar.gz"
      sha256 "8322bae273790c61b3821c8780ade1378e1b7b797d7dee57fce120e5371cbb5e"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.16.0/spacefast-linux-x64.tar.gz"
      sha256 "cddcf3a6cea57c693cc858b71f6d907e97bfbd50626fb467a778463252427314"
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
