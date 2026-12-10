class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.13/bykit-v0.4.13-aarch64-apple-darwin.tar.gz"
      sha256 "0b92b00a582344281866cea0238549dc9b6ee32679a4d74362fd72f7e89e04c3"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.13/bykit-v0.4.13-x86_64-apple-darwin.tar.gz"
      sha256 "2d12638b32c7130946c961a63686e6e4345f4b9c8abeb3b24fec1f3f2364312d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.13/bykit-v0.4.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "01aed5d776571a04335bcf9e09aaea88c21dc543391cb1cbfe5c69ed31a2df43"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.13/bykit-v0.4.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa4f6680f392312db3576b69c39807d691c4c22b0411c00987e7b049a8da6c70"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
