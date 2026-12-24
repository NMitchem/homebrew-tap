class Wiplash < Formula
  include Language::Python::Virtualenv

  desc "See what's unfinished in every project you work on with Claude Code"
  homepage "https://github.com/NMitchem/wiplash"
  url "https://github.com/NMitchem/wiplash/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "78749d4f75db9088897f1175bcbb9f1150a9c57ec80059493d9cb82bed3598b6"
  license "MIT"
  head "https://github.com/NMitchem/wiplash.git", branch: "main"

  depends_on :macos
  depends_on "python@3.14"

  # The build its authors publish. Homebrew's own needs a 160 MB compiler.
  resource "numpy" do
    on_arm do
      url "https://files.pythonhosted.org/packages/4c/e1/016c3d9c9c6e5a457d615cfbcf6bcd01a4cabde82c639776be23365186c1/numpy-2.5.5-cp314-cp314-macosx_14_0_arm64.whl", using: :nounzip
      sha256 "229743571f901a082f031f511dc4f926b4b4a714075d98b1ff2af62d836365ac"
    end
    on_intel do
      url "https://files.pythonhosted.org/packages/12/7f/f2369b42edb1a32a7f048c2126e6ab5b8bc527308ce9eb6e680ad9c3d2e7/numpy-2.5.5-cp314-cp314-macosx_14_0_x86_64.whl", using: :nounzip
      sha256 "1c24be6a82f5f257afc4dbefde4c3b56dee02146dfed2be2811940e79576b237"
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
    assert_match version.to_s, shell_output("#{bin}/wiplash --version")
    assert_match "orchard", shell_output("#{bin}/wiplash --demo --json")
    system libexec/"bin/python", "-c", "import wiplash.explorer"
  end
end
