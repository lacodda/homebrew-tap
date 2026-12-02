# Written by tools/update.py from packages.json and the v0.12.0 release - edit those, not this file.
class EfemaServer < Formula
  desc "Sync relay for local-first apps: it keeps changes in order and cannot read them"
  homepage "https://lacodda.github.io/efema/"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/efema/releases/download/v0.12.0/efema-server-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "4013ed8f5a08031c2ad427143636d6ea01a4eaa6d786bc60ba60a30d7b5f1be4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/efema/releases/download/v0.12.0/efema-server-v0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e7ffbea34c0274f69cf34ba85439bb56c5e859c64bece49877a916008c39ac9f"
    end
    on_arm do
      url "https://github.com/lacodda/efema/releases/download/v0.12.0/efema-server-v0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "38d035434ef6b0685189886f20759ad6db1e6a2a48bb213e54a68fe3cee77efd"
    end
  end

  def install
    bin.install "efema-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/efema-server --version")
  end
end
