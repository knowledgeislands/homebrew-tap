class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.22.0/ki-v0.22.0-darwin-arm64.tar.gz"
      sha256 "70b6085c639a5a2c18d5125e3d977a1641f7bf4dda91988b96d774f932bc2a28"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.22.0/ki-v0.22.0-darwin-x64.tar.gz"
      sha256 "6ac91ca786d82604ce0d86cca3d5558632420f6911491224112d0fda93653c51"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.22.0/ki-v0.22.0-linux-x64.tar.gz"
      sha256 "f27c0addd44651ece0281aef4eac67df4a71412ff3fb6147d0cfc0542d04ae6c"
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
