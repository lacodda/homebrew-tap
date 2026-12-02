# Written by tools/update.py from packages.json and the v1.5.0 release - edit those, not this file.
class Turnout < Formula
  desc "Point local apps at any backend stand, keep servers and secrets, and deploy"
  homepage "https://lacodda.github.io/turnout/"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.5.0/turnout-v1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "8b6eef0fc551b69319f3d400e98c9ee0348d672de520445e626dff983cb8000d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/turnout/releases/download/v1.5.0/turnout-v1.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d58d4bdfab87ef6a87ead8fc9a8b3d42ec8630c2ce25b42d05edf2410ae7429"
    end
    on_arm do
      url "https://github.com/lacodda/turnout/releases/download/v1.5.0/turnout-v1.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ee9abad823771303e2795e1475b1359ecd027a1cc052e98d8011608e4c72f005"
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
