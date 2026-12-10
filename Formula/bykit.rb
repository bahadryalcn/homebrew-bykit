class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.14/bykit-v0.4.14-aarch64-apple-darwin.tar.gz"
      sha256 "be41a5e7085547120a9516d066cd9898103d84c60a2efe7d78f1d20ea97b2017"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.14/bykit-v0.4.14-x86_64-apple-darwin.tar.gz"
      sha256 "f26a8047497c335cf7e75e80d3d3b70a0b8c9753f0f22f8d43fed1984bc087bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.14/bykit-v0.4.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f241253edadea6da55cb56dbd3454569375d78c72db9d7642e03476460190765"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.14/bykit-v0.4.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be558807f4781fb06f07cd176d262bc0675bbd9669b1e6f98a86e1ba20e252cc"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
