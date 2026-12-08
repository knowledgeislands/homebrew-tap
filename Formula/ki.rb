class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.20.2/ki-v0.20.2-darwin-arm64.tar.gz"
      sha256 "f31e919f0c6ee9f14496883fba04e6b69c7f02f759d33abb5603ac8a8b496784"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.20.2/ki-v0.20.2-darwin-x64.tar.gz"
      sha256 "e20bc7e20881823bc8541b9d970e04d503d92c65eed1b00dc3d00569b63ab32a"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.20.2/ki-v0.20.2-linux-x64.tar.gz"
      sha256 "a3c17db10853b6d505810d37576d4f2c6b5ca3fec6b99e48fac6908a316f4cc1"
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
