class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.4/ki-v0.27.4-darwin-arm64.tar.gz"
      sha256 "d465fd31206be3365bdf2261753bc9ca59f43d81ae9b46ca37e6b1a64755112d"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.4/ki-v0.27.4-darwin-x64.tar.gz"
      sha256 "f33b047f77f3fb23e5a736a90543f130bacefc0105b2d469e2b03941c544ba28"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.4/ki-v0.27.4-linux-x64.tar.gz"
      sha256 "795ae5d2a574ea1da79d8eac0b5593c230013cb7f500a262ee2640bbc5f80857"
    end
  end

  def install
    bin.install "ki"
    man1.install "man/ki.1"
  end

  test do
    assert_equal "#{version}\n", shell_output("#{bin}/ki --version")
  end
end
