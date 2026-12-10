class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.24.0/ki-v0.24.0-darwin-arm64.tar.gz"
      sha256 "d7a2f9f411c3f907a2dde3ede4ce7cae88d8a1f73a46c05b422e5dff84a00c42"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.24.0/ki-v0.24.0-darwin-x64.tar.gz"
      sha256 "f1d03ae216c10e8a8878508358fd8717c4c05f7ea7d218371274782fd8a16142"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.24.0/ki-v0.24.0-linux-x64.tar.gz"
      sha256 "faba93f1ace7f02773c4cbf81f8379c44107e75a91cf3087ee7649f52f429786"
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
