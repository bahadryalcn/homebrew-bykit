class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.24/bykit-v0.4.24-aarch64-apple-darwin.tar.gz"
      sha256 "78e9b3fa620a4a877fb832866c6c869b3dacc7ceacd8a26b4ab86e5f25422f87"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.24/bykit-v0.4.24-x86_64-apple-darwin.tar.gz"
      sha256 "1cb3b4d11a0e3bbf9ee74a7e52e97cf547ddc3d15b0bb45d2f9295157bb2d178"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.24/bykit-v0.4.24-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "de151537c7514bf76cee16ac38be2748d2c9d719251ebf2bf64f86c9dfcd5aa8"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.24/bykit-v0.4.24-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7d1374b9c65ce747e58e027e624d9ce293d9510abf1bfb0400fab3d6c0b45aa"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
