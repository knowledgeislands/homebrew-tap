class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.26.0/ki-v0.26.0-darwin-arm64.tar.gz"
      sha256 "75a2ca67b9d5a273a61704fc8ae3e4756716efade7fd2d8f5480261fa7ce4c88"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.26.0/ki-v0.26.0-darwin-x64.tar.gz"
      sha256 "8614ff73d1088b17d59b4094ce2f40ca2fdc775e94cc40386d8f5370b182fec8"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.26.0/ki-v0.26.0-linux-x64.tar.gz"
      sha256 "dd4e501b14e612ab933c98af3803a45ce9e3c83b7b372aecd88b6e5fac2de74b"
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
