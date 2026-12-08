class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.21.0/ki-v0.21.0-darwin-arm64.tar.gz"
      sha256 "d8da33e4e531808182daf53e2905295ee2260a5495195504a5f0f0d938284964"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.21.0/ki-v0.21.0-darwin-x64.tar.gz"
      sha256 "442000b25ef03c2fc1f2800dec5dd687e8c2a40eae5a5b570565b1e6c73fa8f1"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.21.0/ki-v0.21.0-linux-x64.tar.gz"
      sha256 "9496a075b9961b6e94c61c934b2c7c83d3d8429ef0d9460c8e9b5a0dcf542a04"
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
