class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.0/ki-v0.27.0-darwin-arm64.tar.gz"
      sha256 "96c2c0834721ba39df843342a06357156722928c03edf6aa0e665baf79b38902"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.0/ki-v0.27.0-darwin-x64.tar.gz"
      sha256 "c023f0c04220161b71f597dd6ffe415c2a648fcf2f6f413f2386c4c811bcb875"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.0/ki-v0.27.0-linux-x64.tar.gz"
      sha256 "1fa6e337c6cabd71e41340ac3a944b7c9f61e625c196e48cbba375b8a2c7114d"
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
