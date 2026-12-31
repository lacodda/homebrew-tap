# Written by tools/update.py from packages.json and the v1.30.0 release - edit those, not this file.
class Kasl < Formula
  desc "Work activity tracker: workday and break detection, tasks and reports"
  homepage "https://kasl.lacodda.com"
  version "1.30.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/kasl/releases/download/v1.30.0/kasl-v1.30.0-aarch64-apple-darwin.tar.gz"
      sha256 "97e161aa0b720153ecc329a809b16917aa349be0d8b3dbc053db81cf6a4288e3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/kasl/releases/download/v1.30.0/kasl-v1.30.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89a980ad64d530139bdbff01b80346fba7d4644efa123bf638f0bed9b63cbf0d"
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
