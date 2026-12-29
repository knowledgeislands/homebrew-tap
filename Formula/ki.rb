class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.40.0/ki-v0.40.0-darwin-arm64.tar.gz"
      sha256 "364151f771dfcb765276db0b3048a6b0f99a81f27232b76c733b67740d737f0a"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.40.0/ki-v0.40.0-darwin-x64.tar.gz"
      sha256 "69ff4204c0c721fec1afa45b6b1db3208870f78ac94206919dea5fd37b756a18"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.40.0/ki-v0.40.0-linux-x64.tar.gz"
      sha256 "941167e4b45d06f4c00d05f7aa55885afffa0d52283ab1334229a56da1cb3f0e"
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
