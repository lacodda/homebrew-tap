# Written by tools/update.py from packages.json and the v1.26.0 release - edit those, not this file.
class Kasl < Formula
  desc "Work activity tracker: workday and break detection, tasks and reports"
  homepage "https://kasl.lacodda.com"
  version "1.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/kasl/releases/download/v1.26.0/kasl-v1.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "5b0a23cc91a508692477e23181964f542f91b0a4bba872ebddacf2b971aceff4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/kasl/releases/download/v1.26.0/kasl-v1.26.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e89955c7ac14f40b22a0d302ece5fbd01ef5bebc62881c4893ea8b6391c9dda"
    end
  end

  def install
    bin.install "kasl"
    bin.install "kasl-plugin-gitlab"
    bin.install_symlink "kasl" => "ka"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kasl --version")
  end
end
