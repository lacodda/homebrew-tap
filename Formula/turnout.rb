# Written by tools/update.py from packages.json and the v1.10.0 release - edit those, not this file.
class Turnout < Formula
  desc "Point local apps at any backend stand, keep servers and secrets, and deploy"
  homepage "https://lacodda.github.io/turnout/"
  version "1.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.10.0/turnout-v1.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "0156cc211fbddcf907610df40588d67fa8967af3010fb3351811658f3b6678a6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/turnout/releases/download/v1.10.0/turnout-v1.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "46fc411063f4b37551f2a9cf4452598ada9a3be45947b2ff93970531f545c5f2"
    end
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.10.0/turnout-v1.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2dbdc2538415884a25d81312c6412bb6ecf7f660415f38fcaaf98c1a917b9054"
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
