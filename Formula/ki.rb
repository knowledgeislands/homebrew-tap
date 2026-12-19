class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.11/ki-v0.29.11-darwin-arm64.tar.gz"
      sha256 "a456692a345b3c6234acf52f20b2520c70e9512c8446aa2b62dc5cc38d9a48d5"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.11/ki-v0.29.11-darwin-x64.tar.gz"
      sha256 "87dc12366d59fb5fc074b9b3d6376a38396824d73d25dde74fa2b048ccca3e6d"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.11/ki-v0.29.11-linux-x64.tar.gz"
      sha256 "31df577a512a62002c311f2b8b2b596527f6018fc804b272013da4e322e9c9da"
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
