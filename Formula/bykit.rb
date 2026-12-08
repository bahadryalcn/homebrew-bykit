class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.8/bykit-v0.4.8-aarch64-apple-darwin.tar.gz"
      sha256 "1a87550c8cbeab7041d04fd3cb1de818e0f0fdf0888dc3d55dc8e25809cc8680"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.8/bykit-v0.4.8-x86_64-apple-darwin.tar.gz"
      sha256 "2b0a7ae7b7d7735e346d7cabce48176605e44d4ea3ab6afb00400c73f8c0cb67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.8/bykit-v0.4.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b45332d6087e8b7ff78aff2bdeca4b883cce1c20291979f92e9f2a0385cf394a"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.8/bykit-v0.4.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "421926bcc69291ad6ac65a4e26f6e907d312894fccb119a79b3020f28fd13f3c"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
