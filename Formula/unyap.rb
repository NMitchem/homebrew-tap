class Unyap < Formula
  include Language::Python::Virtualenv

  desc "Read the long Markdown files Claude Code writes, in minutes"
  homepage "https://github.com/NMitchem/unyap"
  url "https://github.com/NMitchem/unyap/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3123882179bd03675059d9d5e7d8d7c80e4b911f6106c65e375fcf6e641fbfd4"
  license "MIT"
  head "https://github.com/NMitchem/unyap.git", branch: "main"

  depends_on :macos
  depends_on "python@3.14"

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/18/9e/fe8e0e95757f448e97099819bdfcd0efeea28b85abb4944c13fa9165fe16/markdown_it_py-4.4.0-py3-none-any.whl", using: :nounzip
    sha256 "54aabf22be5c222fb6267aa11bed4c616658c7cee1ba0dc9bd87a1e3258395ad"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/b3/38/89ba8ad64ae25be8de66a6d463314cf1eb366222074cfda9ee839c56a4b4/mdurl-0.1.2-py3-none-any.whl", using: :nounzip
    sha256 "84008a41e51615a49fc9966191ff91509e3c40b939176e643fd50a5c2196b8f8"
  end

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
    assert_match version.to_s, shell_output("#{bin}/unyap --version")
    system libexec/"bin/python", "-c", "import unyap.explorer"
  end
end
