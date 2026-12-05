# Written by tools/update.py from packages.json and the v1.6.0 release - edit those, not this file.
class Turnout < Formula
  desc "Point local apps at any backend stand, keep servers and secrets, and deploy"
  homepage "https://lacodda.github.io/turnout/"
  version "1.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.6.0/turnout-v1.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "2ca0b9da4c9e8c590be9e41212f6aea51b89ea0491a3a7d3648801ae211da583"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/turnout/releases/download/v1.6.0/turnout-v1.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c199c762309494b9e4f6afa7d3f4c92b571288ddc5f0941bb83704c44a3597c"
    end
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.6.0/turnout-v1.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf28c61081e80c57c0453f99a87e4f1e7cb03b83f4de8cd1bac793cf906978d9"
    end
  end

  def install
    bin.install "turnout"
    bin.install_symlink "turnout" => "tn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/turnout --version")
  end
end
