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
      url "https://github.com/spacefast/cli/releases/download/v0.13.0/spacefast-darwin-arm64.tar.gz"
      sha256 "ac8f419adc9f7df2b3d327b0f1dc3920ddd8c08466bdf9cda0d682e65e304ebf"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.13.0/spacefast-darwin-x64.tar.gz"
      sha256 "5a43a4d6236b391650ef8292313c44f8ccccc7d033e3ae0d5275a0509aae9f1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacefast/cli/releases/download/v0.13.0/spacefast-linux-arm64.tar.gz"
      sha256 "2e2d488bad5977bf5d291dc3504ad85ae984ca19719236aced41de26cc531b70"
    end
    on_intel do
      url "https://github.com/spacefast/cli/releases/download/v0.13.0/spacefast-linux-x64.tar.gz"
      sha256 "2f69b552af91c737036fd700d627b1d392e1d1254f5592874b01dbe7b4109114"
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
