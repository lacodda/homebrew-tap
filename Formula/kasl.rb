# Written by tools/update.py from packages.json and the v1.27.1 release - edit those, not this file.
class Kasl < Formula
  desc "Work activity tracker: workday and break detection, tasks and reports"
  homepage "https://kasl.lacodda.com"
  version "1.27.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/kasl/releases/download/v1.27.1/kasl-v1.27.1-aarch64-apple-darwin.tar.gz"
      sha256 "44c116494b5e4ea03f99c81ed92254a7bba03e2bd5cec62ff741303842bc242d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/kasl/releases/download/v1.27.1/kasl-v1.27.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a281fe083e0342594fd98682632ff4ce40a99bb9c5ee71c0be29d3f3f6cf5f4"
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
