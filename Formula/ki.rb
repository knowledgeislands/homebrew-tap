class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.5/ki-v0.29.5-darwin-arm64.tar.gz"
      sha256 "162f514cf53ec216913b52c14397e62d497c20df79403a6f0014375054f5011d"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.5/ki-v0.29.5-darwin-x64.tar.gz"
      sha256 "3e9b36b9c0f994c305a4a91896dcb478753680231ed5b65ce5a1ff5eec588ab0"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.5/ki-v0.29.5-linux-x64.tar.gz"
      sha256 "4f89fa5de3ceeaa8c5a644a2ba89b92b151f659aa5f78c48281c95463521ca22"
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
