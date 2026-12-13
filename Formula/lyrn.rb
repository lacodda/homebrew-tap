# Written by tools/update.py from packages.json and the v2.26.0 release - edit those, not this file.
class Lyrn < Formula
  desc "Start a new web application on the lacodda line's stack with one command"
  homepage "https://lyrn.lacodda.com"
  version "2.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/lyrn/releases/download/v2.26.0/lyrn-v2.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "4fcfa76f5f83f7272c68795d400a4fc81fb1972bdfc649f25506b796851973c0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/lyrn/releases/download/v2.26.0/lyrn-v2.26.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d63883eaa09b55756a22a03485fec7db50a4fe763c53900144d55416a8e9dec"
    end
  end

  def install
    bin.install "lyrn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lyrn --version")
  end
end
