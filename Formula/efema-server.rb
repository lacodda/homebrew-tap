# Written by tools/update.py from packages.json and the v0.13.0 release - edit those, not this file.
class EfemaServer < Formula
  desc "Sync relay for local-first apps: it keeps changes in order and cannot read them"
  homepage "https://lacodda.github.io/efema/"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/efema/releases/download/v0.13.0/efema-server-v0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "91054879d950d1ea6ede95413a3b065bbe24d0a30b257244e85dda33e1c03016"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/efema/releases/download/v0.13.0/efema-server-v0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec25bfa997884b84067c2cd2adf489b227089ec568f614f8a7891aafd3e5dce4"
    end
    on_arm do
      url "https://github.com/lacodda/efema/releases/download/v0.13.0/efema-server-v0.13.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0537f23ac219bc7045e8dd7e5989af72bf53a58576fbd9e47023cc149a7173b9"
    end
  end

  def install
    bin.install "efema-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/efema-server --version")
  end
end
