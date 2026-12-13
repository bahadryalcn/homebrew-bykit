class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.23/bykit-v0.4.23-aarch64-apple-darwin.tar.gz"
      sha256 "d41bf707e2a554f1eccd68a47b54ff0f9bf9ced0c3a71d705b127486a7043a94"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.23/bykit-v0.4.23-x86_64-apple-darwin.tar.gz"
      sha256 "90940fa728e59196430b0fa91aed02f118b86bc7b728b5d17a818ce1cadd0486"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.23/bykit-v0.4.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7e2424776041044a49a1204a4c325f7429d87c8e9f9a85430be00346023ae08d"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.23/bykit-v0.4.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7df9d4684e55d696a4f3d859ba6cc81503c9e7c9cad15ff00f747e61076ee0ab"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
