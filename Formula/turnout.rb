# Written by tools/update.py from packages.json and the v1.9.0 release - edit those, not this file.
class Turnout < Formula
  desc "Point local apps at any backend stand, keep servers and secrets, and deploy"
  homepage "https://lacodda.github.io/turnout/"
  version "1.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.9.0/turnout-v1.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "4f08b69ca8d400f4369ee2726fc700ec0083fe0bdf2b20cc9e7720f55d3ec24e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/turnout/releases/download/v1.9.0/turnout-v1.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e6c1371a4c35a591ae8a1f7dae5c5e985e026808a1ccd6ac93c4ebdd8c706c3"
    end
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.9.0/turnout-v1.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fa213b4683bec33bdfbe99fa57897ed6d7eae36c9fde28dc7663ff097e0d68ef"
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
