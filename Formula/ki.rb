class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.17/ki-v0.29.17-darwin-arm64.tar.gz"
      sha256 "982adbcf0285c77e874a9c988a0132e6edf39720d7b45d384eadbb972d306314"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.17/ki-v0.29.17-darwin-x64.tar.gz"
      sha256 "6230e15c39894f3c0cba947bbeee6bd095fd1872ef5666072d27bedb7a4e468c"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.17/ki-v0.29.17-linux-x64.tar.gz"
      sha256 "b7f3439d8b2e3cee6a2fbd6c15996260686832fbee8b246ab91ac9c1746130eb"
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
