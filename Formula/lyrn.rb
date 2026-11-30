# Written by tools/update.py from packages.json and the v2.23.0 release - edit those, not this file.
class Lyrn < Formula
  desc "Start a new web application on the lacodda line's stack with one command"
  homepage "https://lyrn.lacodda.com"
  version "2.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/lyrn/releases/download/v2.23.0/lyrn-v2.23.0-aarch64-apple-darwin.tar.gz"
      sha256 "d20ff023a8f6873e18152d562653892f1cd9fdcbee609ec2367db325c087b735"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/lyrn/releases/download/v2.23.0/lyrn-v2.23.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "916f3050e6b9f5580cb8009704f2b20e6b5e39897464f9bbf10477a07e691544"
    end
  end

  def install
    bin.install "lyrn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lyrn --version")
  end
end
