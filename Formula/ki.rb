class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.8/ki-v0.29.8-darwin-arm64.tar.gz"
      sha256 "4142de3801f40b58c6b248da3929eb9ffd4cea0b0acbad389eac8bcfdaf98a5d"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.8/ki-v0.29.8-darwin-x64.tar.gz"
      sha256 "45172ee40d10ca76589b987c51d8a333c1430fd521d66b71a50eb2956fc04e48"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.8/ki-v0.29.8-linux-x64.tar.gz"
      sha256 "4d965b94f642399d0b5e20bb90c430fdd541be952fd02a1d7abd1e655d6fc5a9"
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
