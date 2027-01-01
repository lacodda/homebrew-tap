# Written by tools/update.py from packages.json and the v1.32.0 release - edit those, not this file.
class Kasl < Formula
  desc "Work activity tracker: workday and break detection, tasks and reports"
  homepage "https://kasl.lacodda.com"
  version "1.32.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/kasl/releases/download/v1.32.0/kasl-v1.32.0-aarch64-apple-darwin.tar.gz"
      sha256 "2c74e3dfcab11c590e0041764948e4f8046dfc7015f5a2a2a1985cfb28d09aa1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/kasl/releases/download/v1.32.0/kasl-v1.32.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a231c2da3cb18186db9a90becd9df5b00fee5e8df041fb10b6417d0079961104"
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
