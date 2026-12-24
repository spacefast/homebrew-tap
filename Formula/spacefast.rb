class Spacefast < Formula
  desc "Command-line interface for publishing and managing Spacefast spaces"
  homepage "https://spacefast.com"
  # Homebrew 4.6 reads "64" from arm64 or x64 in the URL. It then compares 64
  # with 64 and never upgrades. The scheme makes 64 older than any real version.
  version "0.19.0"
  license "MIT"
  version_scheme 1

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/spacefast/cli/releases/download/v0.19.0/spacefast-darwin-arm64.tar.gz"
      sha256 "6e9a1a8ff13999f2fda867c6de215c4145e2da26cb12880ce10fb0bd05a79b63"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.19.0/spacefast-darwin-x64.tar.gz"
      sha256 "b391b2491b2e55b61d5efa0a58fe5ab0644353e4c695ccc2a6e49f49eaeb1f25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacefast/cli/releases/download/v0.19.0/spacefast-linux-arm64.tar.gz"
      sha256 "481a2047fef79e6c3500b474c2d0d72c4289a70ed8810e063a7c74197149230f"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.19.0/spacefast-linux-x64.tar.gz"
      sha256 "24221f9d1fbd497a1110144843d405ab26a368491c4eb1009ed807ee39061aa0"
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
