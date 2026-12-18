class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.7/ki-v0.29.7-darwin-arm64.tar.gz"
      sha256 "fc05e6f966de348668d02f316039b8780af2eff4324f50fb5a29f6bed0189c44"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.7/ki-v0.29.7-darwin-x64.tar.gz"
      sha256 "93b44caf75899d1cf723dd6dead499c556a5541d2c983b92d29a1bc20cdd4f36"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.7/ki-v0.29.7-linux-x64.tar.gz"
      sha256 "a8de2fd087ebbb420c8bd8945409680883d136d5023c2a1661188a0ced4b5feb"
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
