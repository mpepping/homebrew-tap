class Presign < Formula
  desc "Copy files to S3-compatible object storage and generate presigned URLs"
  homepage "https://github.com/mpepping/presign"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mpepping/presign/releases/download/v1.2.0/presign-darwin-arm64.tar.gz"
      sha256 "9b9bf5860a26cfd242974f7a8dfe88b7cf51d3a8983ef6f033fc9d997324da78"
    end
    on_intel do
      url "https://github.com/mpepping/presign/releases/download/v1.2.0/presign-darwin-amd64.tar.gz"
      sha256 "3a9909e328c9c37cd9c31c75fcba0b98c193ae875cc29a59a7d2e9cd92a92ebd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpepping/presign/releases/download/v1.2.0/presign-linux-arm64.tar.gz"
      sha256 "ac0df1a63621a9842a7d92069e016765a28b8f221bd95ec384e7100cd6f617a3"
    end
    on_intel do
      url "https://github.com/mpepping/presign/releases/download/v1.2.0/presign-linux-amd64.tar.gz"
      sha256 "3bc32bf784e44f20dfb3132a9c2b3bf648d77c06f3475f379bf5069b0c88e607"
    end
  end

  def install
    bin.install "presign"
  end

  test do
    assert_match "presign", shell_output("#{bin}/presign --help")
  end
end
