class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.23.0/ki-v0.23.0-darwin-arm64.tar.gz"
      sha256 "d4ccd2f40d39e18aefc6772dae46b47a1e8bc764531e51a0fd8573e57d88411a"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.23.0/ki-v0.23.0-darwin-x64.tar.gz"
      sha256 "56c07d0277ae3bf0c83a5c3d34dfd9af8db9b81d06dd568e6080f577aaca6c20"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.23.0/ki-v0.23.0-linux-x64.tar.gz"
      sha256 "3bcc4011b37e78d12dc99362dad1e0185aecdd088827c5bd6b9b9eaf91fa0407"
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
