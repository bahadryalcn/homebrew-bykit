class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.21/bykit-v0.4.21-aarch64-apple-darwin.tar.gz"
      sha256 "4f05a146d824982c68a3ea97e42260714bc39485379e2be445e53b17f64342f6"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.21/bykit-v0.4.21-x86_64-apple-darwin.tar.gz"
      sha256 "6157a31e3bab40ad357d6919e0ed325c270070485945d9fde1ae8098da89aaf3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.21/bykit-v0.4.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "255aeb6871e0ccc33423f914a287aeef91e13ddbe1005649258d59a3a0b575a8"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.21/bykit-v0.4.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cec6560bc1f82e01bd9ad0a33495fed32180d80b3d1d63397fd637048757a04e"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
