# Written by tools/update.py from packages.json and the v1.31.0 release - edit those, not this file.
class Kasl < Formula
  desc "Work activity tracker: workday and break detection, tasks and reports"
  homepage "https://kasl.lacodda.com"
  version "1.31.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/kasl/releases/download/v1.31.0/kasl-v1.31.0-aarch64-apple-darwin.tar.gz"
      sha256 "dd1d4a07102cf1497a0cc0bda5dacba6c739a86599ea9fb2b783301a2127738c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/kasl/releases/download/v1.31.0/kasl-v1.31.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0021c82cb146e8db6441a3a48f64f58e1ce047ab2995af47bcf858748bbdf6e3"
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
