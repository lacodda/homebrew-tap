# Written by tools/update.py from packages.json and the v2.24.0 release - edit those, not this file.
class Lyrn < Formula
  desc "Start a new web application on the lacodda line's stack with one command"
  homepage "https://lyrn.lacodda.com"
  version "2.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/lyrn/releases/download/v2.24.0/lyrn-v2.24.0-aarch64-apple-darwin.tar.gz"
      sha256 "c3f09bbb8d9e5fc9767dea6a37534bb5546e8dba469e32ac806ee6e5f1ea3014"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/lyrn/releases/download/v2.24.0/lyrn-v2.24.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bde4c9b17ccb1e9d7158bdcb0c24cc161d876aae5b4978626fb8d09ce1145502"
    end
  end

  def install
    bin.install "lyrn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lyrn --version")
  end
end
