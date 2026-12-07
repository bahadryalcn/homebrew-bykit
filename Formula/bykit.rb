class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.7/bykit-v0.4.7-aarch64-apple-darwin.tar.gz"
      sha256 "880cae71b17a3581a1f85ce1d97052c9b8d4be855d6b9caea5160eb500bb0942"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.7/bykit-v0.4.7-x86_64-apple-darwin.tar.gz"
      sha256 "5f26e79366be7dba5a51b9952f119a0388b5280ad282f02131891d75d8335d1d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.7/bykit-v0.4.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1cbc3885542c55cd23da9688c88830eb8099d6be8419b96e023aed327f06618f"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.7/bykit-v0.4.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "068c8e61120fe83361f0afa184ea4fece884d1f35ae36b1c6853b638d06ae20a"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
