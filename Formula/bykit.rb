class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.19/bykit-v0.4.19-aarch64-apple-darwin.tar.gz"
      sha256 "f95458eb58134e97242a62e4b63f7ec34916d25765c4a6f15ad4489ad7d7d371"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.19/bykit-v0.4.19-x86_64-apple-darwin.tar.gz"
      sha256 "2965ca00f582f2f7d799e7fc96a55b6784d656150733c0ebe4c7a52b1197e772"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.19/bykit-v0.4.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aabd2351699c4e762946332e8bfe30830f2952374a2a3e544ee79c8c125f3fe5"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.19/bykit-v0.4.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3096e523703ab274d8bba636b6ca2cb5225c5da22c07d3646d125b919b39b98a"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
