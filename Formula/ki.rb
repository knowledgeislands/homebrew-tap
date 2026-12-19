class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.12/ki-v0.29.12-darwin-arm64.tar.gz"
      sha256 "17f59d09ceb3040da958aa27cd7795b2752c106500915160b0da240c29b02986"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.12/ki-v0.29.12-darwin-x64.tar.gz"
      sha256 "8a157331ae88748c8ce27ea4b2d9483da208a33c3a7f5f61673f3770157a42a5"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.12/ki-v0.29.12-linux-x64.tar.gz"
      sha256 "8b5b3d0887965b07db38719e9a2e4620a5f13be38465e02c38606afc33eed1f1"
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
