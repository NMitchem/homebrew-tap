class Whydisk < Formula
  desc "See what fills your Mac's disk and what you could delete"
  homepage "https://github.com/NMitchem/whydisk"
  url "https://github.com/NMitchem/whydisk/releases/download/v0.1.0/whydisk-macos.tar.gz"
  sha256 "7f2c78a5c4c87a9959d0ca5a7dccf07fb21cf5fb4e4edf234e4c3512f14c677d"
  license "MIT"

  depends_on :macos

  def install
    bin.install "whydisk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whydisk --version")
  end
end
