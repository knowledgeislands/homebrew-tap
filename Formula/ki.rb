class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.30.0/ki-v0.30.0-darwin-arm64.tar.gz"
      sha256 "68d257f32d0649eff237ed0873a7e72e94136da7a1ca210964fac51bf182920b"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.30.0/ki-v0.30.0-darwin-x64.tar.gz"
      sha256 "ab16ec72e8ab26fb40118f90d69ea37caaecc1df40bdf33e2c89c159084fedb8"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.30.0/ki-v0.30.0-linux-x64.tar.gz"
      sha256 "1696a51562362e154f24182a4e4d16e6d9945923b20d415aa13b018014dc36a7"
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
