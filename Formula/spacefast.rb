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
      url "https://github.com/spacefast/cli/releases/download/v0.11.2/spacefast-darwin-arm64.tar.gz"
      sha256 "3b3221c24876dee264d28c9b32fdf111352a3123eedb0fc877b04fc3c61f07f0"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.11.2/spacefast-darwin-x64.tar.gz"
      sha256 "d2cc5a812baeb51447d62940ece6a256817e3993777284223d420831dcbffa94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacefast/cli/releases/download/v0.11.2/spacefast-linux-arm64.tar.gz"
      sha256 "de433df2d1e34d3d6dbf77b616ec4c0187f51311296f32c09f48e8213167cb68"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.11.2/spacefast-linux-x64.tar.gz"
      sha256 "c2fc166d86b63dddb14980147fdfd12594a7a341da5c073ac10ffd8924b449f7"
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
