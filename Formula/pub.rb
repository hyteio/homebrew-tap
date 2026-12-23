class Pub < Formula
  desc "Send, receive, browse and move messages on message brokers"
  homepage "https://hyteio.github.io/pub/"
  version "1.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/hyteio/pub/releases/download/v1.2.1/pub-v1.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "78e0cbd2c11212b993f1eea114cb4b5bbb328d4ed4b8f6e0a7d4576c6028de5d"
    end
    on_intel do
      url "https://github.com/hyteio/pub/releases/download/v1.2.1/pub-v1.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "730888c51cab5258abbbc591672e98d70d9f9ce8a6b47608e3424e6bf2923c60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hyteio/pub/releases/download/v1.2.1/pub-v1.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2e09b4f7bd8240ff031d851f92e8c974e3d327d96afce580a5e23f381b35aa39"
    end
    on_intel do
      url "https://github.com/hyteio/pub/releases/download/v1.2.1/pub-v1.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e82f58c482427a2fcace36ea98cbbfb26d66c447ed60474e44110056b24de24c"
    end
  end

  def install
    bin.install "pub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pub --version")
  end
end
