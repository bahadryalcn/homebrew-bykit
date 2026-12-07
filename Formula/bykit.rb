class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.6/bykit-v0.4.6-aarch64-apple-darwin.tar.gz"
      sha256 "5d2f7f8d137c5010342f4067737a0c32a392890da605f6cffc74c729be45e210"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.6/bykit-v0.4.6-x86_64-apple-darwin.tar.gz"
      sha256 "be2fbce3cda13958ec41f109d5c14b0f9e815813cc86d58a1934ad8066f11d59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.6/bykit-v0.4.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ee06ea2b4c22c585ddf7a1d338c25abf2cf78425dcf1272bb5aa17536909a7f"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.6/bykit-v0.4.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c1eada6008e87c79324106a6f0b1250ddf3978a5642f1cc6b807dc91ed9480c5"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
