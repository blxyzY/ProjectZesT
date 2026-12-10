# DressRoom: StubObjectCaptureImpl that never reports a subject -> wallpaper changes skip the CPU ArcSoft engine.
# Runs after home_depth_clock (which replaces DressRoom.apk with the Galaxy Store build), hence the zz_ prefix.
DRESSROOM="system/priv-app/DressRoom/DressRoom.apk"
DECODE_APK "system" "$DRESSROOM" || ABORT "Failed to decode $DRESSROOM"
LOG "- DressRoom: Stub object capture (no subject, no ArcSoft)"
python3 - "$APKTOOL_DIR/system/${DRESSROOM//system\//}" << 'PYEOF' || ABORT "Failed to patch DressRoom object capture"
import glob, re, sys
root = sys.argv[1]
PKG = "com/samsung/android/app/sdk/deepsky/objectcapture"
ARC = "L%s/impl/ArcSoftObjectCaptureImpl;" % PKG
STUB = "L%s/impl/StubObjectCaptureImpl;" % PKG

def one(path):
    hits = glob.glob(root + "/smali*/" + path)
    assert len(hits) == 1, "%s: %d" % (path, len(hits))
    return hits[0]

def method(s, name_re, what):
    ms = list(re.finditer(r"^\.method [^\n]*?%s\n.*?^\.end method\n" % name_re, s, re.M | re.S))
    assert len(ms) == 1, "%s: %d methods" % (what, len(ms))
    return ms[0].group(0)

def nlocals(body):
    m = re.search(r"^    \.locals (\d+)$", body, re.M)
    assert m, "no .locals"
    return int(m.group(1))

stub_f = one(PKG + "/impl/StubObjectCaptureImpl.smali")
stub_s = open(stub_f).read()
assert ".method public constructor <init>(Landroid/content/Context;)V" in stub_s, "StubObjectCaptureImpl.<init>(Context)"

# 1. ObjectCaptureProvider.getInstance: the ArcSoft fallback -> StubObjectCaptureImpl (the SRIB branch is left alone)
f = one(PKG + "/ObjectCaptureProvider.smali")
s = open(f).read()
body = method(s, r"getInstance\(Landroid/content/Context;\)L[^;]+;", "ObjectCaptureProvider.getInstance")
if ARC not in body:
    assert "new-instance" in body and STUB in body, "getInstance: neither ArcSoft nor Stub impl"
    print("  - ObjectCaptureProvider.getInstance already uses Stub")
else:
    ni = re.findall(r"^    new-instance \w+, %s$" % re.escape(ARC), body, re.M)
    ini = re.findall(r"^    invoke-direct \{\w+, \w+\}, %s-><init>\(Landroid/content/Context;\)V$" % re.escape(ARC), body, re.M)
    assert len(ni) == 1 and len(ini) == 1 and body.count(ARC) == 2, "getInstance: ArcSoft construction changed"
    s = s.replace(body, body.replace(ARC, STUB), 1)
    open(f, "w").write(s)
    print("  - ObjectCaptureProvider.getInstance: ArcSoftObjectCaptureImpl -> StubObjectCaptureImpl")

# 2. StubObjectCaptureImpl.capture(Bitmap): skip the centre-circle crop, so the result is always "no object"
body = method(stub_s, r"capture\(Landroid/graphics/Bitmap;\)L[^;]+;", "StubObjectCaptureImpl.capture(Bitmap)")
pat = re.compile(r"    invoke-direct \{[^}]*\}, %s->createCropBitmap\([^)]*\)Landroid/graphics/Bitmap;\n\s*move-result-object (\w+)\n"
                 % re.escape(STUB))
hits = pat.findall(body)
if not hits:
    assert "->createCropBitmap(" not in body, "capture(): createCropBitmap call changed"
    print("  - StubObjectCaptureImpl.capture already returns no object")
else:
    assert len(hits) == 1, "capture(): createCropBitmap calls: %d" % len(hits)
    reg = hits[0]
    num = int(reg[1:]) + (nlocals(body) if reg[0] == "p" else 0)
    op = "const/4" if num < 16 else "const/16"
    new = pat.sub("    %s %s, 0x0\n" % (op, reg), body, count=1)
    assert re.search(r"if-nez %s, :\w+" % reg, new), "capture(): null check on the crop result"
    stub_s = stub_s.replace(body, new, 1)
    open(stub_f, "w").write(stub_s)
    print("  - StubObjectCaptureImpl.capture: crop -> null (no object)")
PYEOF
unset DRESSROOM
