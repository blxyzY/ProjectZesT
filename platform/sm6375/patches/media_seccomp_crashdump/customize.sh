# Android 17's crash_dump also uses getppid, setsockopt, uname, readlinkat and recvfrom. crash_dump inherits the seccomp
# filter of the process it dumps, so a native stack dump (ANR, watchdog, bugreport) kills every vendor HAL whose A14
# policy lacks those syscalls (e.g. both Codec2 services restart, Chrome: "Codec2 component died" / MediaCodec 1101).
# Append the exact system crash_dump rules for the missing syscalls to every vendor seccomp policy. Policies are found
# by glob (file names differ between vendors), and the arch is picked from the policy content (arm-only syscalls such
# as mmap2/_llseek/fstat64 => arm). Duplicate rules are harmless; fragments without read/write are left alone.
python3 - "$WORK_DIR" << 'PYEOF' || ABORT "Failed to update the vendor seccomp policies"
import glob, os, sys
wd = sys.argv[1]
crash = {a: os.path.join(wd, "system/system/etc/seccomp_policy/crash_dump.%s.policy" % a) for a in ("arm", "arm64")}
for a, p in crash.items():
    assert os.path.isfile(p), "missing " + p
def rules(path):
    out = {}
    for line in open(path):
        t = line.strip()
        if t and not t.startswith(("#", "@")):
            out.setdefault(t.split(":", 1)[0].strip(), t)
    return out
wanted = ("getppid", "setsockopt", "uname", "readlinkat", "recvfrom")
pols = sorted(glob.glob(os.path.join(wd, "vendor/etc/seccomp_policy/*")))
if not pols:
    print("no vendor seccomp policies found, nothing to do")
for pol_p in pols:
    if not os.path.isfile(pol_p):
        continue
    name = os.path.basename(pol_p)
    have = rules(pol_p)
    if "read" not in have or "write" not in have:
        continue
    arch = "arm" if any(k in have for k in ("mmap2", "_llseek", "fstat64", "fcntl64")) else "arm64"
    want = rules(crash[arch])
    missing = [n for n in wanted if n in want and n not in have]
    if not missing:
        continue
    with open(pol_p, "a") as f:
        f.write("\n# Android 17 crash_dump additions (a23 media_seccomp_crashdump)\n")
        for n in missing:
            f.write(want[n] + "\n")
    print("%s (%s): added %s" % (name, arch, " ".join(missing)))
PYEOF
LOG "- Vendor HAL seccomp policies allow the Android 17 crash_dump syscalls"
