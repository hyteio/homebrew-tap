class Pub < Formula
  desc "Send, receive, browse and move messages on message brokers"
  homepage "https://hyteio.github.io/pub/"
  version "1.0.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/hyteio/pub/releases/download/v1.0.4/pub-v1.0.4-aarch64-apple-darwin.tar.gz"
      sha256 "e2e5fe97482dbbdaae2848cb2d0a477c0833107be5d62b694757c22ea7a7cf81"
    end
    on_intel do
      url "https://github.com/hyteio/pub/releases/download/v1.0.4/pub-v1.0.4-x86_64-apple-darwin.tar.gz"
      sha256 "4ce64343db91b040283d28c3363395d814bd7ce7a7cb343804b4a6abc68bfa48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hyteio/pub/releases/download/v1.0.4/pub-v1.0.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f76c7d14787144e087ae9241d272a07257102de604406e048309c5c7357523d"
    end
    on_intel do
      url "https://github.com/hyteio/pub/releases/download/v1.0.4/pub-v1.0.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b918bcb1db5ffb0b4993a853c2e143f6a8e3c29a45675a6fa1a6ae738ff914a6"
    end
  end

  def install
    bin.install "pub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pub --version")
  end
end
