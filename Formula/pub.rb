class Pub < Formula
  desc "Send, receive, browse and move messages on message brokers"
  homepage "https://hyteio.github.io/pub/"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/hyteio/pub/releases/download/v1.2.0/pub-v1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "27cb6c6f809359c464606360f1f1cd81ec7a2ff40bf193e5bd9de7ed554d4fce"
    end
    on_intel do
      url "https://github.com/hyteio/pub/releases/download/v1.2.0/pub-v1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "261ab41b3bfd6db71eaf70ed42242d3eba0f9df19abb9f774c6816768300bee5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hyteio/pub/releases/download/v1.2.0/pub-v1.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f1a26194de6871b9ecfc2fa7f893cf07127eba275623e37cb2d3615e7c67be0"
    end
    on_intel do
      url "https://github.com/hyteio/pub/releases/download/v1.2.0/pub-v1.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "909b557539dfe9fab9b9f4fe4ea6c7193c2b7a2efd30664f949d19cd4ccd3b18"
    end
  end

  def install
    bin.install "pub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pub --version")
  end
end
