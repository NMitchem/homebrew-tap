class Fanclub < Formula
  desc "See which Claude Code session is slowing down your Mac"
  homepage "https://github.com/NMitchem/fanclub"
  url "https://github.com/NMitchem/fanclub/releases/download/v0.1.0/fanclub-macos.tar.gz"
  sha256 "2d26b30f06de85596b79fae520eef3d6816f73c2c262ae30c666602b9a98c36b"
  license "MIT"

  depends_on :macos

  def install
    bin.install "fanclub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fanclub --version")
  end
end
