# Written by tools/update.py from packages.json and the v1.29.0 release - edit those, not this file.
class Kasl < Formula
  desc "Work activity tracker: workday and break detection, tasks and reports"
  homepage "https://kasl.lacodda.com"
  version "1.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/kasl/releases/download/v1.29.0/kasl-v1.29.0-aarch64-apple-darwin.tar.gz"
      sha256 "0984aa9b623cf4a7c07a3bcfac58bd37b5e83078df96b119afbc3b44f651c0da"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/kasl/releases/download/v1.29.0/kasl-v1.29.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e897891fe9d3aaae7965e039f54740841b7ad0b3c777e6dfecfff426a78a484c"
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
