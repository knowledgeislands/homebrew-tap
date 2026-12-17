class Ki < Formula
  desc "Knowledge Islands command-line interface"
  homepage "https://github.com/knowledgeislands/tools-ki"
  license "MIT"

  on_arm do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.0/ki-v0.29.0-darwin-arm64.tar.gz"
      sha256 "3d577bdb9924371669527897331ad168ea054583b121309bd00fbe7c1b02140c"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.0/ki-v0.29.0-darwin-x64.tar.gz"
      sha256 "5d2e8ebf92dc3df7f46ca9124a937b19d82fbb1574748fac6c65fde2bd30a3e0"
    end

    on_linux do
      url "https://github.com/knowledgeislands/tools-ki/releases/download/v0.29.0/ki-v0.29.0-linux-x64.tar.gz"
      sha256 "976f379713966b29fc22f6196b4ea1e1bb6d61c0a83083b7c4b475014417f491"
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
