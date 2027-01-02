class Bykit < Formula
  desc "Compact, safe file work for coding agents"
  homepage "https://bykit.bycoda.codes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.40/bykit-v0.4.40-aarch64-apple-darwin.tar.gz"
      sha256 "167d6a60ea88d96eea04c05c2e6b8b345a248ac643a45fc04e061f752f88d44b"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.40/bykit-v0.4.40-x86_64-apple-darwin.tar.gz"
      sha256 "2dddec89dae2c4dd3795408a9eb4485aeb376e2befb20ba2c5f98701e238b39d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.40/bykit-v0.4.40-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a3f599605e296b3d01acf6f29f2a302578c78ddb6dd9d0aa9e034879dc409aae"
    end
    on_intel do
      url "https://github.com/bahadryalcn/bykit/releases/download/v0.4.40/bykit-v0.4.40-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0483c6762afc087d3ed6874a4a283db649bf291906b56571cf2f5e5a4cf806ef"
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
