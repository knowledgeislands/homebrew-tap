class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.14/ki-v0.29.14-darwin-arm64.tar.gz"
      sha256 "2e31460812ec6b13f916bf4dcf72f1f3bc8eb77010fe4658828e00bbe2028da6"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.14/ki-v0.29.14-darwin-x64.tar.gz"
      sha256 "18832702c6eb2eb15a9aceca103e504132f38356e27034ede268adff7947d442"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.14/ki-v0.29.14-linux-x64.tar.gz"
      sha256 "0ada22a6e48d1b475f4133cd263991bd1d7588a0248cdcb87e6683e6e746aff5"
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
