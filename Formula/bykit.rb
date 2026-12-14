class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.25/bykit-v0.4.25-aarch64-apple-darwin.tar.gz"
      sha256 "b8d723d06c2df0d4e74b8e7f0ffcc3d6e5e877031eb14de17aeaade790600f75"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.25/bykit-v0.4.25-x86_64-apple-darwin.tar.gz"
      sha256 "31e2ba5757989365cd64672c08e2f9e8b406ab85b84ff2e82d3cc8a67f3d2afc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.25/bykit-v0.4.25-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8189b65dc9ed1119fa6f09d37a1a27472b40551d07ed97e7e1ed86e2f2925c8d"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.25/bykit-v0.4.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "275d6b1f8c8180f71bfc7bf0d8f948b14a546ddf7da2963ba30df3c2425d2033"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
