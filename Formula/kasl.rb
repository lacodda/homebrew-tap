# Written by tools/update.py from packages.json and the v1.27.0 release - edit those, not this file.
class Kasl < Formula
  desc "Work activity tracker: workday and break detection, tasks and reports"
  homepage "https://kasl.lacodda.com"
  version "1.27.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/kasl/releases/download/v1.27.0/kasl-v1.27.0-aarch64-apple-darwin.tar.gz"
      sha256 "ee0badd1ed9123ebb58d31e4f69b53ea9d7354d0767c169fea9aaa1dc44de9da"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/kasl/releases/download/v1.27.0/kasl-v1.27.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89e7dba35f7021fc59152967ec7836c7c586e020a788f433655063308ecc4cac"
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
