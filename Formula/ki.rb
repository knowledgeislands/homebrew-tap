class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.13/ki-v0.29.13-darwin-arm64.tar.gz"
      sha256 "3c726c74bce8fe522dd55c4a378e09b6dfa2757bb1a0e51753062ce61e519e70"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.13/ki-v0.29.13-darwin-x64.tar.gz"
      sha256 "e4603bf28b0f6f3484380ba400492ae7b25a807c09fb4607538e3568bebbb51b"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.13/ki-v0.29.13-linux-x64.tar.gz"
      sha256 "913680a12e76704c5d4b38ba425d3803a742b20385a0ef2f9411f6468e6544c0"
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
