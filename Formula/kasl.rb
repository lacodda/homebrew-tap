# Written by tools/update.py from packages.json and the v1.29.1 release - edit those, not this file.
class Kasl < Formula
  desc "Work activity tracker: workday and break detection, tasks and reports"
  homepage "https://kasl.lacodda.com"
  version "1.29.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/kasl/releases/download/v1.29.1/kasl-v1.29.1-aarch64-apple-darwin.tar.gz"
      sha256 "734865611abfbed4deca316472b9dadf64b5ddfffc369c17f03dc5aa902de090"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/kasl/releases/download/v1.29.1/kasl-v1.29.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d4385dcd4bd38b0fdc6aa07f7b0a6cc9db960a760672a03dbefef41584be94e"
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
