class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.2/ki-v0.29.2-darwin-arm64.tar.gz"
      sha256 "e12d238489fe76c06bf72815a7f79e0040c83ec260d2bcf41915a594d919125e"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.2/ki-v0.29.2-darwin-x64.tar.gz"
      sha256 "29c06e8cfdf11a5ca5bf4aa0f68baede61c6706c6e0dec6f30a8b21dc1acc809"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.2/ki-v0.29.2-linux-x64.tar.gz"
      sha256 "189e793f60134fdffee08e4588ba0e361513b25796d301b2990d91bcc7bf26de"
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
