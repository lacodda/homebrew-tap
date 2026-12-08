# Written by tools/update.py from packages.json and the v1.7.0 release - edit those, not this file.
class Turnout < Formula
  desc "Point local apps at any backend stand, keep servers and secrets, and deploy"
  homepage "https://lacodda.github.io/turnout/"
  version "1.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.7.0/turnout-v1.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "1ddf2c26bf53193798bb4d505543431408bd8776d3941c77fd5960d86c3da63e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/turnout/releases/download/v1.7.0/turnout-v1.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "02805d4dd705719fc440453de3560c524572ec66308b8419510aff02a3237639"
    end
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.7.0/turnout-v1.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe775a7ac7a7e7029b92f180f9fbc9c4294cf6ed39b1e25d28220e0b40e2df59"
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
