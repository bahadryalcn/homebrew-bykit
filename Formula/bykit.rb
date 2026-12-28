class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.38/bykit-v0.4.38-aarch64-apple-darwin.tar.gz"
      sha256 "320419618a5cbef291a97bcad4e4b0518e8faf0b1428151e4a0bd938727758bd"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.38/bykit-v0.4.38-x86_64-apple-darwin.tar.gz"
      sha256 "9c10dc68c10250a3545ecb79506aca1870f080f0602805d19b4aa04b8fca0d99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.38/bykit-v0.4.38-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ed96f6176f71d70d71c59bf7decc6f1b915d95159228062cbd8a6a1bf634984"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.38/bykit-v0.4.38-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e185f3eedec0f41ffaaa24f99f66ab5e1f35ac3386628528cc26cea2673679fd"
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
