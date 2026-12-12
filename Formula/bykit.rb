class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.20/bykit-v0.4.20-aarch64-apple-darwin.tar.gz"
      sha256 "ad8c64ec615979eba609f5b19c163766e01dbef9368d2f86704133234a9b9d36"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.20/bykit-v0.4.20-x86_64-apple-darwin.tar.gz"
      sha256 "d0efe21d8c1aed6e74416c2fabd3fb5a56a1b1cfb474aa7badaefc163ce5a4c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.20/bykit-v0.4.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1994d3af35e9f0fa5367111e446477829158cd6c7a96ef67fc840c11f57a083f"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.20/bykit-v0.4.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b54262b0cf894f075602fe30ef5d01ca095a1484aa26f56e9b4c41b53aaaa7b0"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
