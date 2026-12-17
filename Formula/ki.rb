class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.1/ki-v0.29.1-darwin-arm64.tar.gz"
      sha256 "67c8c015acf70b1229d8be71b4e92f517f3a0b5079743aeed1ffbccdf0c83bd7"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.1/ki-v0.29.1-darwin-x64.tar.gz"
      sha256 "0fe5834478ad41575441c57e5d88e87ada9cf0024bc2cfc9b915acf8df6d7aca"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.1/ki-v0.29.1-linux-x64.tar.gz"
      sha256 "1314a10d43ea526baf649a574e0e3aae115354416c129d80791d95a8a7f71bff"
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
