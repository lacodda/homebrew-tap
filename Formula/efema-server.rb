# Written by tools/update.py from packages.json and the v0.15.0 release - edit those, not this file.
class EfemaServer < Formula
  desc "Sync relay for local-first apps: it keeps changes in order and cannot read them"
  homepage "https://lacodda.github.io/efema/"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/efema/releases/download/v0.15.0/efema-server-v0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "48700103c9347fc7ec9573c2e3411c71c721bcf23109976d07b9c231ad0cd303"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/efema/releases/download/v0.15.0/efema-server-v0.15.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5703bf99bac131acef70234dbc53d30e670653b0751d95d6f80462f188c6ceb"
    end
    on_arm do
      url "https://github.com/lacodda/efema/releases/download/v0.15.0/efema-server-v0.15.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4664a38732daeccd45fb3f52366860cf61b224ffdc4dea3e852efce6cff125b7"
    end
  end

  def install
    bin.install "efema-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/efema-server --version")
  end
end
