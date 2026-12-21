#!/system/bin/sh

LOG_TAG="ZesTPerf"

log_msg()
{
    log -t "$LOG_TAG" "$1" 2>/dev/null || true
}

write_node()
{
    [ -w "$1" ] && printf '%s' "$2" > "$1" 2>/dev/null || true
}

apply_ping()
{
    EN="$(getprop persist.sys.zest.stable_ping 2>/dev/null)"
    if [ "$EN" = "1" ]; then
        write_node /proc/sys/net/ipv4/tcp_low_latency 1
        write_node /proc/sys/net/ipv4/tcp_fastopen 3
        write_node /proc/sys/net/ipv4/tcp_tw_reuse 1
        write_node /proc/sys/net/ipv4/tcp_sack 1
        write_node /proc/sys/net/ipv4/tcp_timestamps 1
        write_node /proc/sys/net/ipv4/tcp_fin_timeout 15
        write_node /proc/sys/net/ipv4/tcp_ecn 0
        if grep -q "bbr" /proc/sys/net/ipv4/tcp_available_congestion_control 2>/dev/null; then
            write_node /proc/sys/net/ipv4/tcp_congestion_control bbr
        else
            write_node /proc/sys/net/ipv4/tcp_congestion_control cubic
        fi
        if command -v iw >/dev/null 2>&1; then
            iw dev wlan0 set power_save off 2>/dev/null || true
        fi
        log_msg "Stable Ping tuning applied"
    else
        write_node /proc/sys/net/ipv4/tcp_low_latency 0
        write_node /proc/sys/net/ipv4/tcp_fin_timeout 60
        if command -v iw >/dev/null 2>&1; then
            iw dev wlan0 set power_save on 2>/dev/null || true
        fi
        log_msg "Stable Ping tuning reverted"
    fi
}

apply_cooling()
{
    EN="$(getprop persist.sys.zest.cooling_mode 2>/dev/null)"
    if [ "$EN" = "1" ]; then
        write_node /sys/module/workqueue/parameters/power_efficient Y
        for POL in /sys/devices/system/cpu/cpufreq/policy*; do
            [ -d "$POL" ] || continue
            MAXF="$(cat "$POL/cpuinfo_max_freq" 2>/dev/null)"
            [ -n "$MAXF" ] || continue
            # Cap CPU frequency to ~75% to actively cool CPU
            CAP=$((MAXF * 75 / 100))
            BEST="$MAXF"
            if [ -r "$POL/scaling_available_frequencies" ]; then
                for F in $(cat "$POL/scaling_available_frequencies" 2>/dev/null); do
                    [ "$F" -le "$CAP" ] && BEST="$F"
                done
            else
                BEST="$CAP"
            fi
            write_node "$POL/scaling_max_freq" "$BEST"
        done
        KGSL="/sys/class/kgsl/kgsl-3d0"
        if [ -d "$KGSL" ]; then
            NUM="$(cat "$KGSL/num_pwrlevels" 2>/dev/null)"
            if [ -n "$NUM" ] && [ "$NUM" -gt 3 ]; then
                COOL_LVL=$((NUM / 2))
                write_node "$KGSL/min_pwrlevel" "$COOL_LVL"
                write_node "$KGSL/throttling" 1
            fi
        fi
        log_msg "CPU & GPU cooling mode enabled"
    else
        for POL in /sys/devices/system/cpu/cpufreq/policy*; do
            [ -d "$POL" ] || continue
            MAXF="$(cat "$POL/cpuinfo_max_freq" 2>/dev/null)"
            [ -n "$MAXF" ] && write_node "$POL/scaling_max_freq" "$MAXF"
        done
        KGSL="/sys/class/kgsl/kgsl-3d0"
        [ -d "$KGSL" ] && write_node "$KGSL/min_pwrlevel" 0
        log_msg "CPU & GPU cooling mode disabled (restored max clocks)"
    fi
}

apply_thermal()
{
    EN="$(getprop persist.sys.zest.disable_thermal 2>/dev/null)"
    if [ "$EN" = "1" ]; then
        stop thermal-engine 2>/dev/null || true
        stop sec-thermal-1-0 2>/dev/null || true
        stop vendor.thermal-hal-2-0 2>/dev/null || true
        for Z in /sys/class/thermal/thermal_zone*; do
            [ -w "$Z/mode" ] || continue
            TYPE="$(cat "$Z/type" 2>/dev/null)"
            case "$TYPE" in
                *batt*|*pmic*|*xo*|*chg*) continue ;;
            esac
            write_node "$Z/mode" disabled
        done
        for POL in /sys/devices/system/cpu/cpufreq/policy*; do
            [ -d "$POL" ] || continue
            MAXF="$(cat "$POL/cpuinfo_max_freq" 2>/dev/null)"
            [ -n "$MAXF" ] && write_node "$POL/scaling_max_freq" "$MAXF"
        done
        KGSL="/sys/class/kgsl/kgsl-3d0"
        if [ -d "$KGSL" ]; then
            write_node "$KGSL/min_pwrlevel" 0
            write_node "$KGSL/throttling" 0
        fi
        log_msg "Thermal throttling disabled"
    else
        for Z in /sys/class/thermal/thermal_zone*; do
            [ -w "$Z/mode" ] && write_node "$Z/mode" enabled
        done
        KGSL="/sys/class/kgsl/kgsl-3d0"
        [ -d "$KGSL" ] && write_node "$KGSL/throttling" 1
        start thermal-engine 2>/dev/null || true
        start sec-thermal-1-0 2>/dev/null || true
        start vendor.thermal-hal-2-0 2>/dev/null || true
        log_msg "Thermal throttling restored"
    fi
}

apply_touch()
{
    EN="$(getprop persist.sys.zest.touch_responsive 2>/dev/null)"
    if [ "$EN" = "1" ]; then
        write_node /sys/class/sec/tsp/sensitivity_mode 1
        write_node /sys/class/sec/tsp/cmd "set_game_mode,1"
        write_node /sys/class/sec/tsp/cmd "glove_mode,1"
        settings put system auto_adjust_touch 1 2>/dev/null || true
        log_msg "Touch Responsive mode enabled"
    else
        write_node /sys/class/sec/tsp/cmd "set_game_mode,0"
        write_node /sys/class/sec/tsp/cmd "glove_mode,0"
        write_node /sys/class/sec/tsp/sensitivity_mode 0
        settings put system auto_adjust_touch 0 2>/dev/null || true
        log_msg "Touch Responsive mode disabled"
    fi
}

drop_caches()
{
    sync 2>/dev/null || true
    write_node /proc/sys/vm/drop_caches 3
    setprop sys.zest.drop_caches 0 2>/dev/null || true
    log_msg "Dropped kernel caches"
}

case "$1" in
    ping) apply_ping ;;
    cooling) apply_cooling ;;
    thermal) apply_thermal ;;
    touch) apply_touch ;;
    drop_caches) drop_caches ;;
    apply_all|*)
        apply_ping
        apply_touch
        if [ "$(getprop persist.sys.zest.disable_thermal 2>/dev/null)" = "1" ]; then
            apply_thermal
        elif [ "$(getprop persist.sys.zest.cooling_mode 2>/dev/null)" = "1" ]; then
            apply_cooling
        fi
        ;;
esac
exit 0
