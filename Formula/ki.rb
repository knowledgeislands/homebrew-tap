class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.20.1/ki-v0.20.1-darwin-arm64.tar.gz"
      sha256 "dcfd58b83c2e662ad5b0e0286e7fda6d69b8b7d77400d03b0e80dfba42284871"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.20.1/ki-v0.20.1-darwin-x64.tar.gz"
      sha256 "178b6cea984059d972d1cdfa952cd28d6b85e268406bd185375505ddd476b6bb"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.20.1/ki-v0.20.1-linux-x64.tar.gz"
      sha256 "4e1929842e80122ee17998fce4ec4f53fe6ec64e9a71e952c38348d026cb518b"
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
