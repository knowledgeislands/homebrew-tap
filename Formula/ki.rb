class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.39.0/ki-v0.39.0-darwin-arm64.tar.gz"
      sha256 "9c39796e4cf41a746191f8a513350970da7ee2bb88277424fbfa3d72eeba7012"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.39.0/ki-v0.39.0-darwin-x64.tar.gz"
      sha256 "7478937d6e9fbe3738fb112d95e0733d148c352cd5984e4d1fc8213858fcfe76"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.39.0/ki-v0.39.0-linux-x64.tar.gz"
      sha256 "8162d720529073d0d219bc3786b22930d2bb02b80e5054c142259b40859389e6"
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
