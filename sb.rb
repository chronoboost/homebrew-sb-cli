class Sb < Formula
  desc "CLI for Caddy, a private library for AI agents"
  homepage "https://caddy.chronoboost.com"
  version "2026.12.28"

  on_macos do
    on_arm do
      url "https://github.com/chronoboost/homebrew-sb-cli/releases/download/v2026.12.28/sb_darwin_arm64.tar.gz"
      sha256 "96cdd01c26573b2d49d1ee9048fc8bf1b1c4fa0b7f47386722da60f74a9a2cd3"
    end
    on_intel do
      url "https://github.com/chronoboost/homebrew-sb-cli/releases/download/v2026.12.28/sb_darwin_amd64.tar.gz"
      sha256 "32db2e536cbc917f08ea728b60d19c2535ddf8b645e85a462a089f415606a5cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chronoboost/homebrew-sb-cli/releases/download/v2026.12.28/sb_linux_arm64.tar.gz"
      sha256 "c0a5d78668b6eee2d4fb1d93c7479a8931a7f10ef3e7f54b5c9039cbafa6cfc0"
    end
    on_intel do
      url "https://github.com/chronoboost/homebrew-sb-cli/releases/download/v2026.12.28/sb_linux_amd64.tar.gz"
      sha256 "30ab60e2361620114049a1c138e108a1b44661a23da9732ee26665cc740acfa3"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    system "#{bin}/sb", "version"
  end
end
