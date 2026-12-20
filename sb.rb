class Sb < Formula
  desc "CLI for SkillsBin, a private library for AI agent skills"
  homepage "https://skills.chronoboost.com"
  version "2026.12.20"

  on_macos do
    on_arm do
      url "https://github.com/chronoboost/homebrew-sb-cli/releases/download/v2026.12.20/sb_darwin_arm64.tar.gz"
      sha256 "067818f408ad080ada187170111f40e1da572596b989205daf4828717203188c"
    end
    on_intel do
      url "https://github.com/chronoboost/homebrew-sb-cli/releases/download/v2026.12.20/sb_darwin_amd64.tar.gz"
      sha256 "0a1bfd96077ad647aaa1c29625ffe74e3a027d7d1454f19947860fa460e57e0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chronoboost/homebrew-sb-cli/releases/download/v2026.12.20/sb_linux_arm64.tar.gz"
      sha256 "2bdb65b1b9048926cd1f2590546b35f4f349eac553a00f4262fe0a267bf840d4"
    end
    on_intel do
      url "https://github.com/chronoboost/homebrew-sb-cli/releases/download/v2026.12.20/sb_linux_amd64.tar.gz"
      sha256 "6e9e62a0d05785b1dfcad0d539f629e0d82d365dbb604e38164403f3a5eb6618"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    system "#{bin}/sb", "version"
  end
end
