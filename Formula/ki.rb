class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.2/ki-v0.27.2-darwin-arm64.tar.gz"
      sha256 "bd7ccc1fd450819d476d4d04aa5d332c31ea1e5694b224845d692d70306046bd"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.2/ki-v0.27.2-darwin-x64.tar.gz"
      sha256 "83fa253af02e250b9f5b5d03c4c23448b11e290fde2effe1f8881febb1dd5e08"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.2/ki-v0.27.2-linux-x64.tar.gz"
      sha256 "c34c64a2dc614e8addf57d8eda69559fbf2ead9160d64a33ad647698ec5fa862"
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
