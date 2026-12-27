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
    # Always enforce safe non-bufferbloat TCP buffers + cubic on pfifo_fast (prevents Telegram upload stalls & kernel slab freezes!)
    write_node /proc/sys/net/ipv4/tcp_congestion_control cubic
    write_node /proc/sys/net/core/wmem_max 4194304
    write_node /proc/sys/net/core/rmem_max 6291456
    write_node /proc/sys/net/ipv4/tcp_wmem "4096 65536 4194304"
    write_node /proc/sys/net/ipv4/tcp_rmem "4096 87380 6291456"
    write_node /proc/sys/net/ipv4/tcp_notsent_lowat 16384
    if [ "$EN" = "1" ]; then
        write_node /proc/sys/net/ipv4/tcp_low_latency 1
        write_node /proc/sys/net/ipv4/tcp_fastopen 3
        write_node /proc/sys/net/ipv4/tcp_tw_reuse 1
        write_node /proc/sys/net/ipv4/tcp_sack 1
        write_node /proc/sys/net/ipv4/tcp_timestamps 1
        write_node /proc/sys/net/ipv4/tcp_fin_timeout 15
        write_node /proc/sys/net/ipv4/tcp_ecn 0
        if command -v iw >/dev/null 2>&1; then
            iw dev wlan0 set power_save off 2>/dev/null || true
        fi
        log_msg "Stable Ping tuning applied (cubic + low-latency TCP buffers)"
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
    THERMAL_SVCS="thermal-engine vendor.thermal-engine sec-thermal-1-0 vendor.thermal-hal-2-0 vendor.thermal-hal android.thermal-hal thermald thermalservice thermal-hal vendor.thermal-symlinks"
    if [ "$EN" = "1" ]; then
        for SVC in $THERMAL_SVCS; do
            stop "$SVC" 2>/dev/null || true
        done
        for Z in /sys/class/thermal/thermal_zone*; do
            [ -d "$Z" ] || continue
            TYPE="$(cat "$Z/type" 2>/dev/null)"
            case "$TYPE" in
                *batt*|*pmic*|*xo*|*chg*) continue ;;
            esac
            [ -w "$Z/mode" ] && write_node "$Z/mode" disabled
            [ -w "$Z/policy" ] && write_node "$Z/policy" userspace
        done
        write_node /sys/kernel/msm_thermal/enabled 0
        write_node /sys/module/msm_thermal/parameters/enabled N
        write_node /sys/module/msm_thermal/core_control/enabled 0
        write_node /sys/module/msm_thermal/vdd_restriction/enabled 0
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
            [ -d "$Z" ] || continue
            [ -w "$Z/policy" ] && write_node "$Z/policy" step_wise
            [ -w "$Z/mode" ] && write_node "$Z/mode" enabled
        done
        write_node /sys/kernel/msm_thermal/enabled 1
        write_node /sys/module/msm_thermal/parameters/enabled Y
        write_node /sys/module/msm_thermal/core_control/enabled 1
        write_node /sys/module/msm_thermal/vdd_restriction/enabled 1
        KGSL="/sys/class/kgsl/kgsl-3d0"
        [ -d "$KGSL" ] && write_node "$KGSL/throttling" 1
        for SVC in $THERMAL_SVCS; do
            start "$SVC" 2>/dev/null || true
        done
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
        write_node /sys/class/sec/tsp/cmd "set_scan_rate,1"
        write_node /sys/class/sec/tsp/cmd "boost_level,1"
        write_node /sys/module/msm_performance/parameters/touchboost 1
        settings put system auto_adjust_touch 1 2>/dev/null || true
        settings put system touch_sensitivity 1 2>/dev/null || true
        settings put secure high_touch_sensitivity 1 2>/dev/null || true
        log_msg "Touch Responsive mode enabled (TSP game/scan/glove + touchboost)"
    else
        write_node /sys/class/sec/tsp/cmd "set_game_mode,0"
        write_node /sys/class/sec/tsp/cmd "glove_mode,0"
        write_node /sys/class/sec/tsp/cmd "set_scan_rate,0"
        write_node /sys/class/sec/tsp/cmd "boost_level,0"
        write_node /sys/class/sec/tsp/sensitivity_mode 0
        write_node /sys/module/msm_performance/parameters/touchboost 0
        settings put system auto_adjust_touch 0 2>/dev/null || true
        settings put system touch_sensitivity 0 2>/dev/null || true
        settings put secure high_touch_sensitivity 0 2>/dev/null || true
        log_msg "Touch Responsive mode disabled"
    fi
}

apply_vm_and_render()
{
    # Reduce kswapd0 thrashing & speed up app launch/rendering on 4GB/6GB RAM devices
    write_node /proc/sys/vm/swappiness 60
    write_node /proc/sys/vm/vfs_cache_pressure 80
    write_node /proc/sys/vm/page-cluster 0
    write_node /proc/sys/vm/dirty_ratio 15
    write_node /proc/sys/vm/dirty_background_ratio 5
    write_node /proc/sys/vm/stat_interval 15
    write_node /proc/sys/vm/dirty_writeback_centisecs 1500
    write_node /proc/sys/kernel/sched_boost 0
    # Lower storage read-ahead to 128KB for faster random app reads & lower latency
    for Q in /sys/block/sda/queue /sys/block/mmcblk0/queue /sys/block/dm-*/queue; do
        [ -d "$Q" ] || continue
        write_node "$Q/read_ahead_kb" 128
        write_node "$Q/iostats" 0
    done
    log_msg "VM, I/O and fast-render sysctls applied"
}

drop_caches()
{
    am kill-all >/dev/null 2>&1 || true
    sync 2>/dev/null || true
    write_node /proc/sys/vm/drop_caches 3
    write_node /proc/sys/vm/compact_memory 1
    setprop sys.zest.drop_caches 0 2>/dev/null || true
    log_msg "Cleaned background apps & dropped/compacted RAM caches"
}

optimize_ui_aot()
{
    # Do NOT force -m speed on com.android.systemui or com.sec.android.app.launcher because AOT inlining breaks LSPosed hooks!
    (
        for PKG in com.android.settings com.samsung.android.app.dressroom com.samsung.android.game.gametools; do
            if dumpsys package "$PKG" 2>/dev/null | grep -q "status=run-from-apk"; then
                log_msg "AOT compiling $PKG (speed-profile)"
                cmd package compile -m speed-profile "$PKG" >/dev/null 2>&1 || true
            fi
        done
    ) &
}

case "$1" in
    ping) apply_ping ;;
    cooling) apply_cooling ;;
    thermal) apply_thermal ;;
    touch) apply_touch ;;
    drop_caches) drop_caches ;;
    optimize_ui) optimize_ui_aot ;;
    apply_all|*)
        apply_vm_and_render
        apply_ping
        apply_touch
        if [ "$(getprop persist.sys.zest.disable_thermal 2>/dev/null)" = "1" ]; then
            apply_thermal
        elif [ "$(getprop persist.sys.zest.cooling_mode 2>/dev/null)" = "1" ]; then
            apply_cooling
        fi
        optimize_ui_aot
        ;;
esac
exit 0
