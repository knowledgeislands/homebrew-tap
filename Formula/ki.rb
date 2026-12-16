class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.1/ki-v0.27.1-darwin-arm64.tar.gz"
      sha256 "c0185ccc27a2048a2746b913e661d87920abb299ec79108892996518916d031d"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.1/ki-v0.27.1-darwin-x64.tar.gz"
      sha256 "b229928f5e37cf329e2c047a5d0b863e76213ef3aed89bd72eab9028ab976807"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.1/ki-v0.27.1-linux-x64.tar.gz"
      sha256 "8a9df9d437cfb1dbe51a67f5172596273ed6cb6ae5dfd8f024f50ad5933e56a8"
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
