class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.22/bykit-v0.4.22-aarch64-apple-darwin.tar.gz"
      sha256 "5d9adf8ef56a29624a375e7ae040db8e89eaf13608bd828c7b3332f6e33c0e5d"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.22/bykit-v0.4.22-x86_64-apple-darwin.tar.gz"
      sha256 "4605e88af7476bfdbdb53468e741ec9e0fee9293071b3b68ecfe2c330147ec41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.22/bykit-v0.4.22-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "04084f82c5c65be73a330c8b09979601099c84bfc4b99ad4eeed893caea63d56"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.22/bykit-v0.4.22-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f19b3348e08a4b8209730ca76a97a6f04ea4d99efff8a28f0ac32174122d2b1"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
