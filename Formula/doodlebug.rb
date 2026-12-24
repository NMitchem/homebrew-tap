class Doodlebug < Formula
  include Language::Python::Virtualenv

  desc "Draw on a screenshot and give it to Claude Code"
  homepage "https://github.com/NMitchem/doodlebug"
  url "https://github.com/NMitchem/doodlebug/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "74e4669454e841fc6b0c86fa38b369f9e4bd2c588bb94ba42f4e0b1c0c217a73"
  license "MIT"
  head "https://github.com/NMitchem/doodlebug.git", branch: "main"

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
    assert_match version.to_s, shell_output("#{bin}/doodlebug --version")
    system libexec/"bin/python", "-c", "import doodlebug.editor"
  end
end
