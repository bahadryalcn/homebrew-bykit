class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.12/bykit-v0.4.12-aarch64-apple-darwin.tar.gz"
      sha256 "557fffcb39cdef0266946170e61d039cb9223771eb300b176fbb8b4b09dce60f"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.12/bykit-v0.4.12-x86_64-apple-darwin.tar.gz"
      sha256 "23998a63f112c0f0dba65137390b460605eb3167b23dcd5f1c89881dd714b626"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.12/bykit-v0.4.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "959f1796001defa2fa83243e87d8869256d53573083d9843d413eac81ea6c669"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.12/bykit-v0.4.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "51fe31c3f072b745818c8c1eb0613098ecf0602b68f4f43823b6485f24e03352"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
