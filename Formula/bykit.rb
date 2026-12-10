class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.16/bykit-v0.4.16-aarch64-apple-darwin.tar.gz"
      sha256 "ca5dad5dbb5b57462a740ce40b89325576415458b0c151b46aef4ca9fdce95a7"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.16/bykit-v0.4.16-x86_64-apple-darwin.tar.gz"
      sha256 "32613841642cabb46c56d556ea502a75b19b80ee9b4e4f2f75eeec9367f71f81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.16/bykit-v0.4.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "434c780d8f8aa1758f1f48f0866b417775689f46875b61ccc298232b3feee92c"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.16/bykit-v0.4.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3681b9d35c8194b0cc678617b02df9119b11f1b4707132d6b0d5013e8d173ef4"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
