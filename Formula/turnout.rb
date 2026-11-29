# Written by tools/update.py from packages.json and the v1.4.0 release - edit those, not this file.
class Turnout < Formula
  desc "Point local apps at any backend stand, keep servers and secrets, and deploy"
  homepage "https://lacodda.github.io/turnout/"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.4.0/turnout-v1.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "d82ddb55c2ba261ed8c7c5451438aaa47f93092222f05c5e56e414309728c0ec"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/turnout/releases/download/v1.4.0/turnout-v1.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f884422e03c3a8a459f2b39ce9fc0388a7ef14e7cbd1c13be4e7bc9c033af55e"
    end
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.4.0/turnout-v1.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4fa703b493e0824fdead4171a72ea474e04a0931009e11ccb69256c0b016fdb5"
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
