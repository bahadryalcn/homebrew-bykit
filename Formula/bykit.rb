class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.26/bykit-v0.4.26-aarch64-apple-darwin.tar.gz"
      sha256 "e6f0881d9d6d17f34db42ab2d1f36dbf59a1f27931110be4c87a0d135763276d"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.26/bykit-v0.4.26-x86_64-apple-darwin.tar.gz"
      sha256 "e108f342e4f2e3d5ed3cd77c92d0369f885627c2de826253a6e35b6742cab109"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.26/bykit-v0.4.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c0614464f09a9f8815999751cbd08c834276ad3282420ddbe68762ad3b215dd"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.26/bykit-v0.4.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7bd756381533d135c2b19a1b9c139b3e222dfe5186b6444189dbd04af34a673d"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
