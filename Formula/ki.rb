class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.6/ki-v0.29.6-darwin-arm64.tar.gz"
      sha256 "ee2501ac51a264716a3513144d55ebf0c79dc936dfb55496e0cd5f8ea5f0ef6c"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.6/ki-v0.29.6-darwin-x64.tar.gz"
      sha256 "7bedb10326ff48e83406ed13b05026339256570389424e8ddb85879da9c68c00"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.6/ki-v0.29.6-linux-x64.tar.gz"
      sha256 "c0aa3db57b2a8df85d35247964bd0f219bf131c45599e6bb4e061fb741689853"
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
