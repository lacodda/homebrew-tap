# Written by tools/update.py from packages.json and the v2.25.0 release - edit those, not this file.
class Lyrn < Formula
  desc "Start a new web application on the lacodda line's stack with one command"
  homepage "https://lyrn.lacodda.com"
  version "2.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/lyrn/releases/download/v2.25.0/lyrn-v2.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "5d6894eb9e7e2f90904dd06e7cb3275445ecafae6bb416c4834408290410ea9e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/lyrn/releases/download/v2.25.0/lyrn-v2.25.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "21d6283ef20e44c68bfe4122132dd8c85348c3ac023e44e51c12a00d0ae68e86"
    end
  end

  def install
    bin.install "lyrn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lyrn --version")
  end
end
