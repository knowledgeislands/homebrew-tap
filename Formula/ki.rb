class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.4/ki-v0.29.4-darwin-arm64.tar.gz"
      sha256 "60afd11c35c5429645cdfdb43450c2db56abfc7f2a3495278e2c06c06dd4c346"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.4/ki-v0.29.4-darwin-x64.tar.gz"
      sha256 "d94d5108e50ec5e93d7d7f64d4d3f7684dd715c3a29b62b9368132f623064cc7"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.4/ki-v0.29.4-linux-x64.tar.gz"
      sha256 "67a9d69fa4f3f613b021481784caaf9a50be2d49fe500495b98df18495b563d3"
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
