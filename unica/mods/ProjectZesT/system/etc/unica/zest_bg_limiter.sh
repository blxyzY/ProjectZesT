#!/system/bin/sh
# ProjectZesT Background User-App Limiter
# Automatically force-stops idle third-party (non-system) apps when more than 5 run in background.
# Never touches system apps, foreground/visible apps, active foreground services (music/calls/VPN/downloads), or IMEs.

sleep 60

THIRD_PARTY_CACHE=""
CACHE_TICKS=0

while true; do
    LIMIT="$(getprop persist.sys.zest.bg_limit)"
    [ -z "$LIMIT" ] && LIMIT=5
    if [ "$LIMIT" -le 0 ] 2>/dev/null; then
        sleep 60
        continue
    fi

    # Refresh third-party package list every ~5 minutes (7 ticks * 45s)
    if [ -z "$THIRD_PARTY_CACHE" ] || [ "$CACHE_TICKS" -ge 7 ]; then
        THIRD_PARTY_CACHE="$(pm list packages -3 2>/dev/null | sed 's/^package://' | tr '\n' ' ')"
        CACHE_TICKS=0
    fi
    CACHE_TICKS=$((CACHE_TICKS + 1))

    if [ -n "$THIRD_PARTY_CACHE" ]; then
        # Active IME package (never kill active keyboard)
        ACTIVE_IME="$(settings get secure default_input_method 2>/dev/null | cut -d'/' -f1)"

        # Parse LRU list (most recent first); collect only idle/cached third-party background packages
        # Skip TOP / VIS / FGS / BFGS / PER / PERS / IMPF / IMPB / BTOP states
        BG_PKGS=""
        BG_COUNT=0
        SEEN=" "
        for LINE in $(dumpsys activity lru 2>/dev/null | awk '
            /ProcessRecord\{/ {
                state = ""
                for (i = 1; i <= NF; i++) {
                    if ($i ~ /^(PER|PERS|TOP|BTOP|FGS|BFGS|IMPF|IMPB|TRNB|BKUP|SVC|RCVR|HOME|LAST|CAC|CACC|CEM)\+?$/) {
                        state = $i
                    }
                    if ($i ~ /ProcessRecord\{/) {
                        split($i, a, ":")
                        if (length(a) >= 2) {
                            pkg = a[2]
                            sub(/\/.*$/, "", pkg)
                            sub(/:.*$/, "", pkg)
                            if (pkg ~ /^[a-zA-Z0-9_]+(\.[a-zA-Z0-9_]+)+$/) {
                                print state "|" pkg
                            }
                        }
                    }
                }
            }
        '); do
            STATE="${LINE%%|*}"
            PKG="${LINE#*|}"
            [ -z "$PKG" ] && continue

            # Deduplicate packages while preserving MRU order
            case "$SEEN" in
                *" $PKG "*) continue ;;
            esac
            SEEN="$SEEN$PKG "

            # Only touch third-party (non-system) apps
            case " $THIRD_PARTY_CACHE " in
                *" $PKG "*) ;;
                *) continue ;;
            esac

            # Never touch active keyboard
            [ "$PKG" = "$ACTIVE_IME" ] && continue

            # Never touch foreground, visible, persistent, or active foreground-service apps
            case "$STATE" in
                TOP*|BTOP*|PER*|FGS*|BFGS*|IMPF*|IMPB*|HOME*) continue ;;
            esac

            BG_COUNT=$((BG_COUNT + 1))
            if [ "$BG_COUNT" -gt "$LIMIT" ]; then
                am force-stop "$PKG" >/dev/null 2>&1
            fi
        done
    fi

    sleep 45
done
