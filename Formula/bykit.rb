class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.11/bykit-v0.4.11-aarch64-apple-darwin.tar.gz"
      sha256 "33fba08ca5d404d0ef4ba9c546dccb5fe74a1f79c49e25c531a2c87650dff1ae"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.11/bykit-v0.4.11-x86_64-apple-darwin.tar.gz"
      sha256 "c32588b7b7b8ece1f8810c8e19d70ad6218a8725285465d903ad7b173a3185f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.11/bykit-v0.4.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "debb049c4443fea38121d7027443177d43ec9e73fdbd4eabe53ea782f5448277"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.11/bykit-v0.4.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "46e00677dbb148b6dd613f5898ed5dbfc90bc393b8456c155f26d8edd979926d"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
