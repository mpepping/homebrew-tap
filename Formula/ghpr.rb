class Ghpr < Formula
  desc "Manage GitHub pull requests from a multi-select terminal UI"
  homepage "https://github.com/mpepping/ghpr"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mpepping/ghpr/releases/download/v1.0.0/ghpr-darwin-arm64.tar.gz"
      sha256 "b350a8fb02256714e19df00c83e89b89cb07a209c8e6433e0abcf6655fc5e0c7"
    end
    on_intel do
      url "https://github.com/mpepping/ghpr/releases/download/v1.0.0/ghpr-darwin-amd64.tar.gz"
      sha256 "7fda86584e258591e8628cccb29d6cfd2d545171697f421f9c824f3c06536928"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpepping/ghpr/releases/download/v1.0.0/ghpr-linux-arm64.tar.gz"
      sha256 "622b6a3626d572ea2e41a6fddc7c4700ce6daa28a0d3d34f6004bd545d1bc462"
    end
    on_intel do
      url "https://github.com/mpepping/ghpr/releases/download/v1.0.0/ghpr-linux-amd64.tar.gz"
      sha256 "29f605ea11e5d86de0905d18fc221449f9605f0cd861323faf73f12b0e3114fe"
    end
  end

  def install
    bin.install "ghpr"
  end

  test do
    assert_match "ghpr", shell_output("#{bin}/ghpr --help")
  end
end
