# Written by tools/update.py from packages.json and the v1.28.0 release - edit those, not this file.
class Kasl < Formula
  desc "Work activity tracker: workday and break detection, tasks and reports"
  homepage "https://kasl.lacodda.com"
  version "1.28.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/kasl/releases/download/v1.28.0/kasl-v1.28.0-aarch64-apple-darwin.tar.gz"
      sha256 "e3d6773d7e3403bafe2fdd8330a2355573233eb04ebade7da61936036c54c4f9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/kasl/releases/download/v1.28.0/kasl-v1.28.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76de44ed766cb4c6f1d7977c4357c84e942d604ef9d27d19db01d2a114e9bc47"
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
