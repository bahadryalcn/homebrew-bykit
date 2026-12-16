class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.29/bykit-v0.4.29-aarch64-apple-darwin.tar.gz"
      sha256 "47031acff3d8b87b432cc06a0f1a13ae9c16ef225a8ae0c2716186963503e419"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.29/bykit-v0.4.29-x86_64-apple-darwin.tar.gz"
      sha256 "a7a3a554775adddad5948cb8ebe651c36888bebd243e4c2645a69ee8d161d27a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.29/bykit-v0.4.29-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ccb30a0f7442f4689e9f2ac543c010c9b5548558e0d72053af9d3e58c05720d1"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.29/bykit-v0.4.29-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1e7e9f15419fee7f86bd32fe3dff806aee6e7a20c0f621e9009386ab7d9a99ab"
    end
  end
  def install
    libexec.install "bykit"
    # Homebrew's install sandbox is not the user's agent configuration.
    # Use a stable opt path even when the Cellar version changes.
    (bin/"bykit").write <<~SH
      #!/bin/sh
      cli="#{opt_libexec}/bykit"
      stamp="$HOME/.local/state/bykit/homebrew-setup"
      case "$HOME" in /*) ;; *) exec "$cli" "$@" ;; esac
      if [ -e "$stamp" ] || [ "$BYKIT_READ_ONLY" = 1 ] || [ -n "$CI" ]; then
        exec "$cli" "$@"
      fi
      # A manual global setup or uninstall also settles the first-run choice.
      if [ "$1" = setup ]; then
        global=no
        for arg in "$@"; do
          case "$arg" in
            --global) global=yes ;;
            --dry-run|--print|-h|--help) exec "$cli" "$@" ;;
          esac
        done
        "$cli" "$@" || exit $?
        if [ "$global" = yes ]; then mkdir -p "$stamp"; fi
        exit 0
      fi
      for arg in "$@"; do
        case "$arg" in setup|hook|mcp) exec "$cli" "$@" ;; esac
      done
      if [ -t 0 ] && [ -t 1 ] && [ -t 2 ] && [ "$BYKIT_NO_SETUP" != 1 ]; then
        if report=$(cd "$HOME" && BYKIT_STATS=off "$cli" setup --global --binary "$cli" 2>&1); then
          mkdir -p "$stamp"
          [ -z "$report" ] || echo "$report" >&2
        else
          case "$report" in
            *"no installed coding agents detected"*) mkdir -p "$stamp" ;;
            *) echo "Bykit agent setup skipped. Run bykit setup --global to retry." >&2 ;;
          esac
        fi
      fi
      exec "$cli" "$@"
    SH
    (bin/"bykit").chmod 0755
  end

  def caveats
    <<~EOS
      Run bykit --version in a terminal to configure detected coding agents on first use.
      Set BYKIT_NO_SETUP=1 to skip setup. Undo with bykit setup --global --uninstall.
    EOS
  end

  test do
    assert_match "bykit #{version}", shell_output("#{bin}/bykit --version")
  end
end
