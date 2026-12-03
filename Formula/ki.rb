class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.18.0/ki-v0.18.0-darwin-arm64.tar.gz"
      sha256 "bb1cd4c3e7bffea90f2ca0fc571dc0d7566c4bde35bd5617cab439cc839a160e"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.18.0/ki-v0.18.0-darwin-x64.tar.gz"
      sha256 "a0ecd9e63f83620e1621e43664b6517b156891c3bcef128e61e67a5418408742"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.18.0/ki-v0.18.0-linux-x64.tar.gz"
      sha256 "64436b139308a09aee9ac3dd67d9f46d718c66f1926f4516cafb342ee7ace25a"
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
