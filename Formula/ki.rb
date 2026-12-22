class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.16/ki-v0.29.16-darwin-arm64.tar.gz"
      sha256 "92e18732be67e41052dc4a7f3e4368949425f5d4c059a22c6d93f2a02979bb17"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.16/ki-v0.29.16-darwin-x64.tar.gz"
      sha256 "5e645fc5921bb5ab5efe650cb100eecb89f4f167b4283bb9051916e7a1fe0c8e"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.16/ki-v0.29.16-linux-x64.tar.gz"
      sha256 "b8b6bd2106c333c621a658e2def468319236f6136131723336a6162f5598bf73"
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
