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
      url "https://github.com/spacefast/cli/releases/download/v0.15.1/spacefast-darwin-arm64.tar.gz"
      sha256 "26b3ef5961ab40ffbd7944186ba9f08d9dee318884187b734a29ec9abd63e16b"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.15.1/spacefast-darwin-x64.tar.gz"
      sha256 "c8016cdcce8163ae8b4083536a3d32cd294da1646a698a4e9638041fe6dffacd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacefast/cli/releases/download/v0.15.1/spacefast-linux-arm64.tar.gz"
      sha256 "bbc1a8f2c85f4f5dc288b025de60e96c90a354b652d05d743a10c7074c2299ad"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.15.1/spacefast-linux-x64.tar.gz"
      sha256 "e69559b51073476d224d78aee1b028eb8aa6dd5b615e3577be30d5f6c3a61dd0"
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
