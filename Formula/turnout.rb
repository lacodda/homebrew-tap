# Written by tools/update.py from packages.json and the v1.8.0 release - edit those, not this file.
class Turnout < Formula
  desc "Point local apps at any backend stand, keep servers and secrets, and deploy"
  homepage "https://lacodda.github.io/turnout/"
  version "1.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.8.0/turnout-v1.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "0d0afde8f1ff446c1d3cdd4c2038a7338b6e29c9f8bda011b061e7dbdb8bdf5c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/turnout/releases/download/v1.8.0/turnout-v1.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b11127f591a568ba3bbab3b98610f97ff75a1a6e937de4ea379bd2cbaf6f8ad"
    end
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.8.0/turnout-v1.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "18b4513997963ec3be6ba3ff7b67fed9c5750d05b1b3c448605b4a0f7245ce29"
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
