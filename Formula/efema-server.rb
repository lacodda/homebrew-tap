# Written by tools/update.py from packages.json and the v0.14.0 release - edit those, not this file.
class EfemaServer < Formula
  desc "Sync relay for local-first apps: it keeps changes in order and cannot read them"
  homepage "https://lacodda.github.io/efema/"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lacodda/efema/releases/download/v0.14.0/efema-server-v0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "13d92e910aff4f437755109abe77ba433459c2c88a26321cfb39d7dada7b5337"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lacodda/efema/releases/download/v0.14.0/efema-server-v0.14.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ce1680ef39556557b9b9054014b67b0c7d18ffc262978b45c50ddd471fa43b3"
    end
    on_arm do
      url "https://github.com/lacodda/efema/releases/download/v0.14.0/efema-server-v0.14.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed7f8b45f6962e7c82b3d5ba384bdb82098954769a4e144fca7745560a1f8d8b"
    end
  end

  def install
    bin.install "efema-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/efema-server --version")
  end
end
