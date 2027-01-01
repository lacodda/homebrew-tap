# Written by tools/update.py from packages.json and the v1.11.0 release - edit those, not this file.
class Turnout < Formula
  desc "Point local apps at any backend stand, keep servers and secrets, and deploy"
  homepage "https://lacodda.github.io/turnout/"
  version "1.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.11.0/turnout-v1.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "58506f0444f0be65134eb7d9dde8f3ee6c0a7dd454cc556010fbd782a8138793"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/turnout/releases/download/v1.11.0/turnout-v1.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6f0101717d7db1737e38077a8f7fc6e0f58542729db1bf8b7dbb9f2afd9db495"
    end
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.11.0/turnout-v1.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fd73b6a696590b51453e4358ae21257ebe08662371f4b9b15fd565ec5fdbb63e"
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
