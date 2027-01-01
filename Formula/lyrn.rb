# Written by tools/update.py from packages.json and the v2.29.0 release - edit those, not this file.
class Lyrn < Formula
  desc "Start a new web application on the lacodda line's stack with one command"
  homepage "https://lyrn.lacodda.com"
  version "2.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/lyrn/releases/download/v2.29.0/lyrn-v2.29.0-aarch64-apple-darwin.tar.gz"
      sha256 "2d5727857ed2cc4ed591edf822fd56aeee78df342a0b2ca465679d4afafd6547"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/lyrn/releases/download/v2.29.0/lyrn-v2.29.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "346313b076b0023bd9f86e6816bdabefc91aea15979885fda9cfa6a9f074af4f"
    end
  end

  def install
    bin.install "lyrn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lyrn --version")
  end
end
