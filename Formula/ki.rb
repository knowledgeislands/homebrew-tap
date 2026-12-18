class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.10/ki-v0.29.10-darwin-arm64.tar.gz"
      sha256 "6865f0c6602afaaccb70ddb93d004168d5e2bb414636033689ce649c53733d72"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.10/ki-v0.29.10-darwin-x64.tar.gz"
      sha256 "55aea3e2093f86526b7cf23b6176225de0e5afc472d0fdf20665ae6917840ffd"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.10/ki-v0.29.10-linux-x64.tar.gz"
      sha256 "cdb53a02e61ea4af147943738ca08eed495705b2cb1b9cdd774c67d48227780d"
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
