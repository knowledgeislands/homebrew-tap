class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.3/ki-v0.27.3-darwin-arm64.tar.gz"
      sha256 "858220b4aa8a57e66aa87a030efee9f6f4539830caf62abdabfbaacef139a155"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.3/ki-v0.27.3-darwin-x64.tar.gz"
      sha256 "26e927afbcad1801c0e582f85e0fd05e4a4d5e792eec5d19797cfdbf58ed0078"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.27.3/ki-v0.27.3-linux-x64.tar.gz"
      sha256 "f73198bbbdcade4a236b1d7ade9136c0dd4abb2071b5d43b4f85d96fb5aa5896"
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
