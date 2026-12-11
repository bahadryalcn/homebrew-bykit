class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.17/bykit-v0.4.17-aarch64-apple-darwin.tar.gz"
      sha256 "a509d8fc52de3a88f637c9bac8593d3469ab603e4831aed9e52286230c08388d"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.17/bykit-v0.4.17-x86_64-apple-darwin.tar.gz"
      sha256 "0c115c72188c5e1653b48dae21ed558f7ba64c1159a99dcdbb92ce87de123931"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.17/bykit-v0.4.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "deebce2f7203c0f7b79bcddfad9d92bcf89336e80a56e05f35accb8594c9276a"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.17/bykit-v0.4.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "854d4185b6b54e3dca4c747687482585ec48ef1329bad10e965174e2e03997c9"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
