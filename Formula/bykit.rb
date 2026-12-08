class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.9/bykit-v0.4.9-aarch64-apple-darwin.tar.gz"
      sha256 "de4ed76ef0f321d5beb06a6b9837bdb00979ef99c06e27e5e5242625572abb62"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.9/bykit-v0.4.9-x86_64-apple-darwin.tar.gz"
      sha256 "79e9b0a77b82cbc35d665aaad5e4dd980215a9817c319cdae3cd72073fbd97d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.9/bykit-v0.4.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92dd13dd97edcc069d951ee70f140fb8b726dab201a549ee10f8355b57385a41"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.9/bykit-v0.4.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "20a93bdbeeda185056a747d00f81b7f57fab77fcad92b6ad90e3cb33b90a431c"
    end
  end

  def install
    bin.install "bykit"
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
