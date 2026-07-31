class Ghpr < Formula
  desc "Manage GitHub pull requests from a multi-select terminal UI"
  homepage "https://github.com/mpepping/ghpr"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mpepping/ghpr/releases/download/v0.1.0/ghpr-darwin-arm64.tar.gz"
      sha256 "a3bb6985c7b4698915b106eda2e7cfa2fc1a43b61eb0369045c397cda6f440c0"
    end
    on_intel do
      url "https://github.com/mpepping/ghpr/releases/download/v0.1.0/ghpr-darwin-amd64.tar.gz"
      sha256 "30f961108ab6a7bcc30ce4e7dbd184fa172770c73eaabcce32305736e12058d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpepping/ghpr/releases/download/v0.1.0/ghpr-linux-arm64.tar.gz"
      sha256 "43e9a2a9e2e535d69f8c954f8489861cf98b070814c2c5a8210ffcbe99570997"
    end
    on_intel do
      url "https://github.com/mpepping/ghpr/releases/download/v0.1.0/ghpr-linux-amd64.tar.gz"
      sha256 "582e23e1b0e72b15d03db36d719628fc82009b0dd260857c51d8fb6a658619d4"
    end
  end

  def install
    bin.install "ghpr"
  end

  test do
    assert_match "ghpr", shell_output("#{bin}/ghpr --help")
  end
end
