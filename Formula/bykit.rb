class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  version "0.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.4/bykit-v0.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "9feed2be5448e7fe001858ff92f41d704d202da17d6c51324fd7280eaa5927f1"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.4/bykit-v0.4.4-x86_64-apple-darwin.tar.gz"
      sha256 "8c4c83633aafe807bb4a3679fad96d1abb44cd5c017f76634f0d90fcf2c5c94c"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.4/bykit-v0.4.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4542814dc6334294d6619c8195fc95e6c2d3e451eebfea46770cbe5993681227"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
