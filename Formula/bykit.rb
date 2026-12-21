class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.33/bykit-v0.4.33-aarch64-apple-darwin.tar.gz"
      sha256 "3c75335510969b1d25807853caaa911ead3297d39e050f49ef1aa1b619f7f5c5"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.33/bykit-v0.4.33-x86_64-apple-darwin.tar.gz"
      sha256 "210f651fcd2988cf4a67b04431c9960578f7a6372891ed56f87db04a0bf2cf8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.33/bykit-v0.4.33-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c9d3fd9608410f0c5ed7c69ac2d3d893960ef80cd4b9aeb5f281e87539b6cb17"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.33/bykit-v0.4.33-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e610d97c4b7139fbd892d98fd15190a9b3d6df3baf935d49fd9de2bf3d0452c"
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
