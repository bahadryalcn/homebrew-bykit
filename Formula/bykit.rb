class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.5/bykit-v0.4.5-aarch64-apple-darwin.tar.gz"
      sha256 "05f58da41a6686cd7c466861b5b6fdb0e7f84ddac9508a1beaf012d5dc28ce30"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.5/bykit-v0.4.5-x86_64-apple-darwin.tar.gz"
      sha256 "0d1e884655054bc2e25364ee89f7ea47f41e4ff203072322a7d68a0964c682ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.5/bykit-v0.4.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "edebde1183ea32521b2a8e7ac051b480bf2f0cb18000e5aa9d24cbaa641d2495"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.5/bykit-v0.4.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "50cd781f0988421e03384658c765bd23994250c0d41f06446173a896e6e807b7"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
