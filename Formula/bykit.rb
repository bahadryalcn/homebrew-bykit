class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.15/bykit-v0.4.15-aarch64-apple-darwin.tar.gz"
      sha256 "949b1b8918a2bbf2d279c61cd455d1734b4bfb1fe4d1c3d43777684cbfdee749"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.15/bykit-v0.4.15-x86_64-apple-darwin.tar.gz"
      sha256 "c04c184a75a953603bafec2e2f8e915c3b7bf0df80cc89a53ffa5a33a3c6bc40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.15/bykit-v0.4.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aff211b2ff9910d1b01d1403e7eb20f393b9d4f4bb52c2ca4abc2ef566017a96"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.15/bykit-v0.4.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f085e33f5eedcb64f0e2aadaef0f947cab0b6ae970b9d836c3ba721e723cd5d"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
