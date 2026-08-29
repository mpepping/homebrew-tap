class Ghpr < Formula
  desc "Manage GitHub pull requests from a multi-select terminal UI"
  homepage "https://github.com/mpepping/ghpr"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mpepping/ghpr/releases/download/v1.2.0/ghpr-darwin-arm64.tar.gz"
      sha256 "2b9255deb831e2446831d7428ce762f5d50cc9f84e31e8980994f3e8ddd06057"
    end
    on_intel do
      url "https://github.com/mpepping/ghpr/releases/download/v1.2.0/ghpr-darwin-amd64.tar.gz"
      sha256 "40913b69b5235cc2b33950d63eeaf206392b1459bb1f2b59e61dc200739ecf6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpepping/ghpr/releases/download/v1.2.0/ghpr-linux-arm64.tar.gz"
      sha256 "9bba7cbaa98e3e3e9dc8894c15006f936e344beba7d925b8b16e03b29c2f10a7"
    end
    on_intel do
      url "https://github.com/mpepping/ghpr/releases/download/v1.2.0/ghpr-linux-amd64.tar.gz"
      sha256 "57deed334267544ba65ca6e4a4b35e1e53098c285dda4ffbd892e4be55de1be2"
    end
  end

  def install
    bin.install "ghpr"
  end

  test do
    assert_match "ghpr", shell_output("#{bin}/ghpr --help")
  end
end
