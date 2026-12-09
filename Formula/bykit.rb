class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.10/bykit-v0.4.10-aarch64-apple-darwin.tar.gz"
      sha256 "aa8eb8461ace795be249909bbe31332cf600b16dc877ac6fa7f8b9db9796734a"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.10/bykit-v0.4.10-x86_64-apple-darwin.tar.gz"
      sha256 "1b548a2ddfdac5230e3084f45f7b85dd7bc5bd28bd90cb23f9c06cb31c39d793"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.10/bykit-v0.4.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ee148db3fbbac0ea66837d6011115802cf83e877fda3a07387a98a454e7035c8"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.10/bykit-v0.4.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6807ad435667632d176fbed6f66cc92d36a55eb27a10f18103c6f98c1b8e3c73"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
