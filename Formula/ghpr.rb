class Ghpr < Formula
  desc "Manage GitHub pull requests from a multi-select terminal UI"
  homepage "https://github.com/mpepping/ghpr"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mpepping/ghpr/releases/download/v1.1.0/ghpr-darwin-arm64.tar.gz"
      sha256 "980de63edca58fa548158210d8ab611c8eb6c92f8776538b4aaf466ae66c8edc"
    end
    on_intel do
      url "https://github.com/mpepping/ghpr/releases/download/v1.1.0/ghpr-darwin-amd64.tar.gz"
      sha256 "32f0ca9edeeb6e5f89a9b50d0653fc953ae9a0f93a2cadf8950c7d2331067add"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpepping/ghpr/releases/download/v1.1.0/ghpr-linux-arm64.tar.gz"
      sha256 "f3c289d1dbfa4ea29a070a257ab9f91d8015c0f4e5a7544c7df81aca979fac7b"
    end
    on_intel do
      url "https://github.com/mpepping/ghpr/releases/download/v1.1.0/ghpr-linux-amd64.tar.gz"
      sha256 "53113c58704f47d9fe864471dbd321372b4007a77c3b2c8292c92b078de07b7a"
    end
  end

  def install
    bin.install "ghpr"
  end

  test do
    assert_match "ghpr", shell_output("#{bin}/ghpr --help")
  end
end
