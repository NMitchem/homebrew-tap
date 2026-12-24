class Crickets < Formula
  include Language::Python::Virtualenv

  desc "See if anyone uses your open source projects"
  homepage "https://github.com/NMitchem/crickets"
  url "https://github.com/NMitchem/crickets/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "aabb05b6cd4f481551c994aff2eb0923781f2ec2e0020df9dc08523de2835068"
  license "MIT"
  head "https://github.com/NMitchem/crickets.git", branch: "main"

  depends_on :macos
  depends_on "python@3.14"

  # The build its authors publish. Homebrew's own needs 38 other packages.
  resource "pillow" do
    on_arm do
      url "https://files.pythonhosted.org/packages/b5/f4/0bf6f1ac9ba7ee2ffe9914aeb410a1035a0c1a3c42f122388d7fc950bc4b/pillow-13.0.0-cp314-cp314-macosx_11_0_arm64.whl", using: :nounzip
      sha256 "d9b0a2bee3f3e03e9f29057aedb807dbf1e1d96ee1b9d0f422d9db6c8583271d"
    end
    on_intel do
      url "https://files.pythonhosted.org/packages/84/a1/be060135d85187b25fa8b2573786c0e45c62ae27527fff5257675eb97f4a/pillow-13.0.0-cp314-cp314-macosx_10_15_x86_64.whl", using: :nounzip
      sha256 "49c12af515073e9bf511e4ef736743bf70d531a643668722279314b937742ba4"
    end
  end

  def install
    venv = virtualenv_create(libexec, "python3.14")
    resources.each do |r|
      r.stage { venv.pip_install Pathname.pwd.glob("*.whl") }
    end
    venv.pip_install_and_link buildpath
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/crickets --version")
    assert_match "tidepool", shell_output("#{bin}/crickets --demo --text")
    system libexec/"bin/python", "-c", "import crickets.view"
  end
end
