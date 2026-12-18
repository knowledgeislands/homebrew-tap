class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.9/ki-v0.29.9-darwin-arm64.tar.gz"
      sha256 "b3b1c60203bddddb863016633820561eb27f0f4c23db9c8b5d4be52f4c6140f6"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.9/ki-v0.29.9-darwin-x64.tar.gz"
      sha256 "a780c90a841f1659e3a7f94a59313f8f1939288d18690ebec078d92a70bbcf1a"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.9/ki-v0.29.9-linux-x64.tar.gz"
      sha256 "ed315fef61068504b7f5f51af0802003c5e87e75a92f69ae8e7638e09fc3a26f"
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
