# Written by tools/update.py from packages.json and the v2.28.0 release - edit those, not this file.
class Lyrn < Formula
  desc "Start a new web application on the lacodda line's stack with one command"
  homepage "https://lyrn.lacodda.com"
  version "2.28.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/lyrn/releases/download/v2.28.0/lyrn-v2.28.0-aarch64-apple-darwin.tar.gz"
      sha256 "9df4013f665983ce04c3cb5e63400e80995c2458767fc3118b39e6cfdeb4b7a9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/lyrn/releases/download/v2.28.0/lyrn-v2.28.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5cf39e2c60004f28a198241a533692a76b43e7ab5aec56cfd5128ead5ad58b0"
    end
  end

  def install
    bin.install "lyrn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lyrn --version")
  end
end
