class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.18/bykit-v0.4.18-aarch64-apple-darwin.tar.gz"
      sha256 "97a53c9799f0ec6e60dc0c0efcca4300592f002fde56855e84252322906c94a9"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.18/bykit-v0.4.18-x86_64-apple-darwin.tar.gz"
      sha256 "69e6bc782cc001cbb3a389e8ea56548c0bf9c34cb4a373693d9e5c779ebbe1e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.18/bykit-v0.4.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "74a904035240942dbffa400b6175e53d82c07112103f37d655358903b55c88e2"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.18/bykit-v0.4.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c9acbaed3f930b5c678aea870a5fdeb513e33c213076614948657e7dd6b35ade"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
