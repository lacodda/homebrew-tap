# Written by tools/update.py from packages.json and the v2.28.1 release - edit those, not this file.
class Lyrn < Formula
  desc "Start a new web application on the lacodda line's stack with one command"
  homepage "https://lyrn.lacodda.com"
  version "2.28.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/lyrn/releases/download/v2.28.1/lyrn-v2.28.1-aarch64-apple-darwin.tar.gz"
      sha256 "37ea9783171e00ec5361d4512d7fba9d6c4e719aff9510e8798715e272ac80b0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/lyrn/releases/download/v2.28.1/lyrn-v2.28.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bc5c897726971f87d1e69ac07c7248b22096d69ff2724abe5dd8210598b541fd"
    end
  end

  def install
    bin.install "lyrn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lyrn --version")
  end
end
