class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.37/bykit-v0.4.37-aarch64-apple-darwin.tar.gz"
      sha256 "6f36604f665c6c478edec0484d6cb37e5b67910bde5c2c6b1941b5ed04dece3d"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.37/bykit-v0.4.37-x86_64-apple-darwin.tar.gz"
      sha256 "06abe8ff2c110047ac9e8187ae68cd1699f88e883b078968fc0faef113b3ea21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.37/bykit-v0.4.37-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6fea1e4bb6de853cb0d39572653b5657bf29e9d222b088702e774bec8e9763b4"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.37/bykit-v0.4.37-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "40a4794cf8447b568deba70968c763313cf13d4f4391a50311b99a7911dc0e8e"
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
