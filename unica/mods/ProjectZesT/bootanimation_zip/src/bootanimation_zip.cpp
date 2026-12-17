// ProjectZesT Native One UI 9 / Android 17 AOSP bootanimation.zip player
// Built with Android NDK (zero AOSP libc++/libgui header ABI dependency).
// Dynamically loads Samsung One UI 9 libgui.so / libutils.so with oversized
// opaque storage buffers and renders via NDK AImageDecoder + EGL + GLESv2.

#include <EGL/egl.h>
#include <GLES2/gl2.h>
#include <android/imagedecoder.h>
#include <android/log.h>
#include <android/native_window.h>
#include <dlfcn.h>
#include <errno.h>
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/system_properties.h>
#include <time.h>
#include <unistd.h>
#include <zlib.h>

#include <algorithm>
#include <string>
#include <vector>

#define LOG_TAG "ZesTBootAnimBin"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)
#define LOGE(...) __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, __VA_ARGS__)

// Non-trivial wrapper matching android::sp<T> ARM64 indirect return ABI (x8).
struct SpHolder {
    void* ptr = nullptr;
    SpHolder() = default;
    explicit SpHolder(void* p) : ptr(p) {}
    ~SpHolder() {}
};

// Minimal ZIP reader (supports STORE=0 and DEFLATE=8).
struct ZipEntry {
    std::string name;
    uint16_t method = 0;
    uint32_t compSize = 0;
    uint32_t uncompSize = 0;
    uint32_t localHeaderOffset = 0;
};

class SimpleZip {
public:
    ~SimpleZip() { close(); }

    bool open(const char* path) {
        fd_ = ::open(path, O_RDONLY);
        if (fd_ < 0) return false;
        struct stat st {};
        if (fstat(fd_, &st) != 0 || st.st_size < 22) {
            close();
            return false;
        }
        size_ = static_cast<size_t>(st.st_size);
        data_ = static_cast<const uint8_t*>(mmap(nullptr, size_, PROT_READ, MAP_PRIVATE, fd_, 0));
        if (data_ == MAP_FAILED) {
            data_ = nullptr;
            close();
            return false;
        }
        return parseCentralDir();
    }

    void close() {
        if (data_) {
            munmap(const_cast<uint8_t*>(data_), size_);
            data_ = nullptr;
        }
        if (fd_ >= 0) {
            ::close(fd_);
            fd_ = -1;
        }
        size_ = 0;
        entries_.clear();
    }

    const std::vector<ZipEntry>& entries() const { return entries_; }

    bool extract(const ZipEntry& e, std::vector<uint8_t>& out) const {
        if (!data_ || e.localHeaderOffset + 30 > size_) return false;
        const uint8_t* lh = data_ + e.localHeaderOffset;
        if (rd32(lh) != 0x04034b50u) return false;
        uint16_t nameLen = rd16(lh + 26);
        uint16_t extraLen = rd16(lh + 28);
        size_t dataOff = static_cast<size_t>(e.localHeaderOffset) + 30 + nameLen + extraLen;
        if (dataOff + e.compSize > size_) return false;

        out.resize(e.uncompSize);
        if (e.method == 0) {
            if (e.compSize != e.uncompSize) return false;
            if (e.uncompSize > 0) memcpy(out.data(), data_ + dataOff, e.uncompSize);
            return true;
        }
        if (e.method == 8) {
            z_stream zs {};
            if (inflateInit2(&zs, -MAX_WBITS) != Z_OK) return false;
            zs.next_in = const_cast<Bytef*>(data_ + dataOff);
            zs.avail_in = e.compSize;
            zs.next_out = out.data();
            zs.avail_out = e.uncompSize;
            int ret = inflate(&zs, Z_FINISH);
            inflateEnd(&zs);
            return ret == Z_STREAM_END || (ret == Z_OK && zs.avail_out == 0);
        }
        return false;
    }

private:
    static uint16_t rd16(const uint8_t* p) {
        return static_cast<uint16_t>(p[0] | (p[1] << 8));
    }
    static uint32_t rd32(const uint8_t* p) {
        return static_cast<uint32_t>(p[0] | (p[1] << 8) | (p[2] << 16) | (p[3] << 24));
    }

    bool parseCentralDir() {
        size_t maxBack = std::min<size_t>(size_, 65557);
        size_t eocdPos = SIZE_MAX;
        for (size_t i = size_ - 22;; --i) {
            if (rd32(data_ + i) == 0x06054b50u) {
                eocdPos = i;
                break;
            }
            if (i == 0 || size_ - i >= maxBack) break;
        }
        if (eocdPos == SIZE_MAX) return false;

        uint16_t totalEntries = rd16(data_ + eocdPos + 10);
        uint32_t cdSize = rd32(data_ + eocdPos + 12);
        uint32_t cdOffset = rd32(data_ + eocdPos + 16);
        if (static_cast<size_t>(cdOffset) + cdSize > size_) return false;

        size_t pos = cdOffset;
        entries_.reserve(totalEntries);
        for (uint16_t idx = 0; idx < totalEntries && pos + 46 <= size_; ++idx) {
            const uint8_t* cd = data_ + pos;
            if (rd32(cd) != 0x02014b50u) break;
            uint16_t method = rd16(cd + 10);
            uint32_t compSize = rd32(cd + 20);
            uint32_t uncompSize = rd32(cd + 24);
            uint16_t nameLen = rd16(cd + 28);
            uint16_t extraLen = rd16(cd + 30);
            uint16_t commentLen = rd16(cd + 32);
            uint32_t localOff = rd32(cd + 42);
            if (pos + 46 + nameLen > size_) break;

            ZipEntry e;
            e.name.assign(reinterpret_cast<const char*>(cd + 46), nameLen);
            e.method = method;
            e.compSize = compSize;
            e.uncompSize = uncompSize;
            e.localHeaderOffset = localOff;
            entries_.push_back(std::move(e));
            pos += 46 + nameLen + extraLen + commentLen;
        }
        return !entries_.empty();
    }

    int fd_ = -1;
    const uint8_t* data_ = nullptr;
    size_t size_ = 0;
    std::vector<ZipEntry> entries_;
};

struct TrimRect {
    int w = 0, h = 0, x = 0, y = 0;
    bool valid = false;
};

struct AnimPart {
    char type = 'p'; // 'p' = interruptible, 'c' = play to completion
    int count = 1;   // 0 = infinite loop
    int pause = 0;   // frames to pause after part
    std::string folder;
    float bgR = 0.f, bgG = 0.f, bgB = 0.f;
    std::vector<const ZipEntry*> frames;
    std::vector<TrimRect> trims;
};

struct AnimDesc {
    int width = 1080;
    int height = 1920;
    int fps = 30;
    std::vector<AnimPart> parts;
};

static bool hasImageExt(const std::string& name) {
    if (name.size() < 4) return false;
    auto endsWith = [&](const char* ext) {
        size_t el = strlen(ext);
        if (name.size() < el) return false;
        return strcasecmp(name.c_str() + name.size() - el, ext) == 0;
    };
    return endsWith(".png") || endsWith(".jpg") || endsWith(".jpeg") || endsWith(".webp");
}

static bool parseDescTxt(const SimpleZip& zip, AnimDesc& out) {
    const ZipEntry* descEntry = nullptr;
    for (const auto& e : zip.entries()) {
        if (e.name == "desc.txt") {
            descEntry = &e;
            break;
        }
    }
    if (!descEntry) return false;

    std::vector<uint8_t> raw;
    if (!zip.extract(*descEntry, raw)) return false;
    std::string text(reinterpret_cast<const char*>(raw.data()), raw.size());

    size_t lineStart = 0;
    bool gotHeader = false;
    while (lineStart < text.size()) {
        size_t lineEnd = text.find('\n', lineStart);
        if (lineEnd == std::string::npos) lineEnd = text.size();
        std::string line = text.substr(lineStart, lineEnd - lineStart);
        lineStart = lineEnd + 1;
        while (!line.empty() && (line.back() == '\r' || line.back() == ' ' || line.back() == '\t')) {
            line.pop_back();
        }
        if (line.empty() || line[0] == '#') continue;

        if (!gotHeader) {
            int w = 0, h = 0, fps = 30;
            if (sscanf(line.c_str(), "%d %d %d", &w, &h, &fps) >= 3 && w > 0 && h > 0 && fps > 0) {
                out.width = w;
                out.height = h;
                out.fps = std::max(1, std::min(120, fps));
                gotHeader = true;
            }
            continue;
        }

        char type = 0;
        int count = 0, pause = 0;
        char path[256] = {};
        char bgHex[32] = {};
        int n = sscanf(line.c_str(), " %c %d %d %255s %31s", &type, &count, &pause, path, bgHex);
        if (n >= 4 && (type == 'p' || type == 'c' || type == 'f')) {
            AnimPart part;
            part.type = (type == 'c') ? 'c' : 'p';
            part.count = count;
            part.pause = std::max(0, pause);
            part.folder = path;
            if (n >= 5 && bgHex[0] == '#' && strlen(bgHex) >= 7) {
                unsigned int rgb = 0;
                if (sscanf(bgHex + 1, "%x", &rgb) == 1) {
                    part.bgR = ((rgb >> 16) & 0xff) / 255.0f;
                    part.bgG = ((rgb >> 8) & 0xff) / 255.0f;
                    part.bgB = (rgb & 0xff) / 255.0f;
                }
            }
            std::string prefix = part.folder + "/";
            for (const auto& e : zip.entries()) {
                if (e.name.size() > prefix.size() &&
                    e.name.compare(0, prefix.size(), prefix) == 0 &&
                    e.name.find('/', prefix.size()) == std::string::npos &&
                    hasImageExt(e.name)) {
                    part.frames.push_back(&e);
                }
            }
            std::sort(part.frames.begin(), part.frames.end(),
                      [](const ZipEntry* a, const ZipEntry* b) { return a->name < b->name; });
            // Parse optional AOSP trim.txt (strictly 1-to-1 with frames, including 0x0+0+0 blank frames)
            std::string trimName = prefix + "trim.txt";
            for (const auto& e : zip.entries()) {
                if (strcasecmp(e.name.c_str(), trimName.c_str()) == 0) {
                    std::vector<uint8_t> tRaw;
                    if (zip.extract(e, tRaw)) {
                        std::string tStr(reinterpret_cast<const char*>(tRaw.data()), tRaw.size());
                        size_t ts = 0;
                        while (ts < tStr.size()) {
                            size_t te = tStr.find('\n', ts);
                            if (te == std::string::npos) te = tStr.size();
                            std::string tl = tStr.substr(ts, te - ts);
                            ts = te + 1;
                            while (!tl.empty() && (tl.back() == '\r' || tl.back() == ' ' || tl.back() == '\t')) {
                                tl.pop_back();
                            }
                            if (tl.empty()) continue;
                            TrimRect tr;
                            if (sscanf(tl.c_str(), "%dx%d+%d+%d", &tr.w, &tr.h, &tr.x, &tr.y) == 4) {
                                tr.valid = true; // w==0 || h==0 means blank frame (clear only)
                                part.trims.push_back(tr);
                            }
                        }
                    }
                    break;
                }
            }
            if (!part.frames.empty()) {
                out.parts.push_back(std::move(part));
            }
        }
    }
    return gotHeader && !out.parts.empty();
}

static bool shouldExitBootanim(bool testMode, int64_t startNs) {
    if (testMode) {
        struct timespec ts {};
        clock_gettime(CLOCK_MONOTONIC, &ts);
        int64_t nowNs = static_cast<int64_t>(ts.tv_sec) * 1000000000LL + ts.tv_nsec;
        return (nowNs - startNs) >= 5000000000LL;
    }
    char val[PROP_VALUE_MAX] = {};
    if (__system_property_get("service.bootanim.exit", val) > 0 && atoi(val) > 0) {
        return true;
    }
    val[0] = '\0';
    if (__system_property_get("sys.boot_completed", val) > 0 && atoi(val) > 0) {
        return true;
    }
    return false;
}

static void readDisplaySize(uint32_t& outW, uint32_t& outH) {
    outW = 1080;
    outH = 2408;
    FILE* f = fopen("/sys/class/graphics/fb0/virtual_size", "r");
    if (f) {
        unsigned int w = 0, h = 0;
        if (fscanf(f, "%u,%u", &w, &h) == 2 && w >= 240 && h >= 240 && w <= 8192 && h <= 8192) {
            outW = w;
            outH = h;
        }
        fclose(f);
    }
}

// SurfaceFlinger wrapper using dlopen("libgui.so") + oversized opaque buffers.
struct GuiSurface {
    void* libgui = nullptr;
    void* libutils = nullptr;
    alignas(16) uint8_t* sccBuf = nullptr;
    SpHolder scSp;
    SpHolder surfSp;
    ANativeWindow* window = nullptr;

    bool init(uint32_t w, uint32_t h) {
        libutils = dlopen("libutils.so", RTLD_NOW | RTLD_GLOBAL);
        libgui = dlopen("libgui.so", RTLD_NOW | RTLD_GLOBAL);
        if (!libgui || !libutils) {
            LOGE("dlopen failed: libgui=%p libutils=%p err=%s", libgui, libutils, dlerror());
            return false;
        }

        using SccCtorFn = void (*)(void*);
        using IncStrongFn = void (*)(const void*, const void*);
        using Str8CtorFn = void (*)(void*, const char*);
        using Str8DtorFn = void (*)(void*);
        using MetaCtorFn = void (*)(void*);
        using CreateSurfaceFn = SpHolder (*)(void*, const void*, uint32_t, uint32_t, int32_t,
                                             uint32_t, const SpHolder*, const void*, uint32_t*);
        using GetSurfaceFn = SpHolder (*)(void*);
        using TxCtorFn = void (*)(void*);
        using TxSetLayerFn = void* (*)(void*, const SpHolder*, int32_t);
        using TxShowFn = void* (*)(void*, const SpHolder*);
        using TxApplyFn = int32_t (*)(void*, bool, bool);

        auto sccCtor = reinterpret_cast<SccCtorFn>(dlsym(libgui, "_ZN7android21SurfaceComposerClientC1Ev"));
        auto incStrong = reinterpret_cast<IncStrongFn>(dlsym(libutils, "_ZNK7android7RefBase9incStrongEPKv"));
        auto str8Ctor = reinterpret_cast<Str8CtorFn>(dlsym(libutils, "_ZN7android7String8C1EPKc"));
        auto str8Dtor = reinterpret_cast<Str8DtorFn>(dlsym(libutils, "_ZN7android7String8D1Ev"));
        auto metaCtor = reinterpret_cast<MetaCtorFn>(dlsym(libgui, "_ZN7android3gui13LayerMetadataC1Ev"));
        auto createSurface = reinterpret_cast<CreateSurfaceFn>(dlsym(
                libgui,
                "_ZN7android21SurfaceComposerClient13createSurfaceERKNS_7String8EjjiiRKNS_2spINS_7IBinderEEERKNS_3gui13LayerMetadataEPj"));
        auto getSurface = reinterpret_cast<GetSurfaceFn>(dlsym(libgui, "_ZN7android14SurfaceControl10getSurfaceEv"));
        auto txCtor = reinterpret_cast<TxCtorFn>(dlsym(libgui, "_ZN7android21SurfaceComposerClient11TransactionC1Ev"));
        auto txSetLayer = reinterpret_cast<TxSetLayerFn>(dlsym(
                libgui, "_ZN7android21SurfaceComposerClient11Transaction8setLayerERKNS_2spINS_14SurfaceControlEEEi"));
        auto txShow = reinterpret_cast<TxShowFn>(dlsym(
                libgui, "_ZN7android21SurfaceComposerClient11Transaction4showERKNS_2spINS_14SurfaceControlEEE"));
        auto txApply = reinterpret_cast<TxApplyFn>(dlsym(
                libgui, "_ZN7android21SurfaceComposerClient11Transaction5applyEbb"));

        if (!sccCtor || !incStrong || !str8Ctor || !metaCtor || !createSurface || !getSurface ||
            !txCtor || !txSetLayer || !txShow || !txApply) {
            LOGE("Missing libgui/libutils symbol(s)");
            return false;
        }

        // Heap-allocated oversized zeroed buffers prevent any C++ struct-size mismatch.
        sccBuf = static_cast<uint8_t*>(calloc(1, 8192));
        sccCtor(sccBuf);
        incStrong(sccBuf, sccBuf);

        alignas(16) uint8_t nameBuf[256] = {};
        alignas(16) uint8_t metaBuf[4096] = {};
        str8Ctor(nameBuf, "BootAnimation");
        metaCtor(metaBuf);

        SpHolder nullParent(nullptr);
        // PIXEL_FORMAT_RGBA_8888 = 1
        scSp = createSurface(sccBuf, nameBuf, w, h, 1, 0, &nullParent, metaBuf, nullptr);
        if (str8Dtor) str8Dtor(nameBuf);

        if (!scSp.ptr) {
            LOGE("SurfaceComposerClient::createSurface returned null");
            return false;
        }

        auto* txBuf = static_cast<uint8_t*>(calloc(1, 16384));
        txCtor(txBuf);
        txSetLayer(txBuf, &scSp, 0x40000000);
        txShow(txBuf, &scSp);
        txApply(txBuf, true, false);
        // Intentionally leak txBuf until process exit (safe for oneshot bootanim; avoids dtor ABI risk).

        surfSp = getSurface(scSp.ptr);
        if (!surfSp.ptr) {
            LOGE("SurfaceControl::getSurface returned null");
            return false;
        }

        // Locate ANativeWindow base inside android::Surface by magic (0x5f776e64 = '_wnd').
        const uint8_t* raw = static_cast<const uint8_t*>(surfSp.ptr);
        window = reinterpret_cast<ANativeWindow*>(const_cast<uint8_t*>(raw + 16));
        for (size_t off = 0; off <= 128; off += 4) {
            uint32_t magic = 0;
            memcpy(&magic, raw + off, sizeof(magic));
            if (magic == 0x5f776e64u) {
                window = reinterpret_cast<ANativeWindow*>(const_cast<uint8_t*>(raw + off));
                LOGI("Found ANativeWindow at Surface+%zu (magic=0x%08x)", off, magic);
                break;
            }
        }
        return window != nullptr;
    }
};

static GLuint compileShader(GLenum type, const char* src) {
    GLuint s = glCreateShader(type);
    glShaderSource(s, 1, &src, nullptr);
    glCompileShader(s);
    GLint ok = 0;
    glGetShaderiv(s, GL_COMPILE_STATUS, &ok);
    if (!ok) {
        glDeleteShader(s);
        return 0;
    }
    return s;
}

static bool decodeImageRGBA(const uint8_t* data, size_t len, std::vector<uint8_t>& pixels,
                            int32_t& outW, int32_t& outH) {
    AImageDecoder* dec = nullptr;
    if (AImageDecoder_createFromBuffer(data, len, &dec) != ANDROID_IMAGE_DECODER_SUCCESS || !dec) {
        return false;
    }
    const AImageDecoderHeaderInfo* info = AImageDecoder_getHeaderInfo(dec);
    outW = AImageDecoderHeaderInfo_getWidth(info);
    outH = AImageDecoderHeaderInfo_getHeight(info);
    AImageDecoder_setAndroidBitmapFormat(dec, ANDROID_BITMAP_FORMAT_RGBA_8888);
    size_t stride = AImageDecoder_getMinimumStride(dec);
    pixels.resize(stride * static_cast<size_t>(outH));
    int rc = AImageDecoder_decodeImage(dec, pixels.data(), stride, pixels.size());
    AImageDecoder_delete(dec);
    return rc == ANDROID_IMAGE_DECODER_SUCCESS;
}

static const char* findBootZip(int argc, char** argv) {
    for (int i = 1; i < argc; ++i) {
        if (argv[i][0] != '-' && access(argv[i], R_OK) == 0) return argv[i];
    }
    static const char* kPaths[] = {
        "/data/misc/bootanim/rezoss.zip",
        "/system/media/bootanimation.zip",
        "/product/media/bootanimation.zip",
        "/oem/media/bootanimation.zip",
    };
    for (const char* p : kPaths) {
        if (access(p, R_OK) == 0) return p;
    }
    return nullptr;
}

int main(int argc, char** argv) {
    bool testMode = false;
    for (int i = 1; i < argc; ++i) {
        if (strcmp(argv[i], "--test") == 0) testMode = true;
    }

    const char* zipPath = findBootZip(argc, argv);
    // During early boot, /data/misc/bootanim/rezoss.zip may appear slightly after init starts us.
    for (int retry = 0; !zipPath && retry < 50; ++retry) {
        if (shouldExitBootanim(testMode, 0)) break;
        usleep(100000); // 100ms
        zipPath = findBootZip(argc, argv);
    }
    if (!zipPath) {
        LOGE("No bootanimation.zip found after waiting");
        return 1;
    }
    LOGI("Opening bootanimation zip: %s", zipPath);

    SimpleZip zip;
    if (!zip.open(zipPath)) {
        LOGE("Failed to open zip: %s", zipPath);
        return 1;
    }
    AnimDesc desc;
    if (!parseDescTxt(zip, desc)) {
        LOGE("Failed to parse desc.txt in %s", zipPath);
        return 1;
    }
    LOGI("Loaded desc.txt: %dx%d @ %dfps, %zu part(s)", desc.width, desc.height, desc.fps, desc.parts.size());

    uint32_t dispW = 1080, dispH = 2408;
    readDisplaySize(dispW, dispH);

    GuiSurface gui;
    if (!gui.init(dispW, dispH)) {
        LOGE("Failed to initialize SurfaceFlinger window");
        return 1;
    }

    EGLDisplay eglDpy = eglGetDisplay(EGL_DEFAULT_DISPLAY);
    if (eglDpy == EGL_NO_DISPLAY || !eglInitialize(eglDpy, nullptr, nullptr)) {
        LOGE("eglInitialize failed");
        return 1;
    }
    const EGLint cfgAttrs[] = {
        EGL_SURFACE_TYPE, EGL_WINDOW_BIT,
        EGL_RENDERABLE_TYPE, EGL_OPENGL_ES2_BIT,
        EGL_RED_SIZE, 8, EGL_GREEN_SIZE, 8, EGL_BLUE_SIZE, 8, EGL_ALPHA_SIZE, 8,
        EGL_NONE
    };
    EGLConfig cfg = nullptr;
    EGLint numCfg = 0;
    if (!eglChooseConfig(eglDpy, cfgAttrs, &cfg, 1, &numCfg) || numCfg < 1) {
        LOGE("eglChooseConfig failed");
        return 1;
    }
    EGLSurface eglSurf = eglCreateWindowSurface(eglDpy, cfg, gui.window, nullptr);
    if (eglSurf == EGL_NO_SURFACE) {
        LOGE("eglCreateWindowSurface failed: 0x%x", eglGetError());
        return 1;
    }
    const EGLint ctxAttrs[] = { EGL_CONTEXT_CLIENT_VERSION, 2, EGL_NONE };
    EGLContext eglCtx = eglCreateContext(eglDpy, cfg, EGL_NO_CONTEXT, ctxAttrs);
    if (eglCtx == EGL_NO_CONTEXT || !eglMakeCurrent(eglDpy, eglSurf, eglSurf, eglCtx)) {
        LOGE("eglMakeCurrent failed");
        return 1;
    }

    EGLint surfW = static_cast<EGLint>(dispW), surfH = static_cast<EGLint>(dispH);
    eglQuerySurface(eglDpy, eglSurf, EGL_WIDTH, &surfW);
    eglQuerySurface(eglDpy, eglSurf, EGL_HEIGHT, &surfH);
    LOGI("EGL surface ready: %dx%d", surfW, surfH);

    const char* vsSrc =
        "attribute vec2 aPos;\n"
        "attribute vec2 aUv;\n"
        "varying vec2 vUv;\n"
        "void main() {\n"
        "  gl_Position = vec4(aPos, 0.0, 1.0);\n"
        "  vUv = aUv;\n"
        "}\n";
    const char* fsSrc =
        "precision mediump float;\n"
        "varying vec2 vUv;\n"
        "uniform sampler2D uTex;\n"
        "void main() {\n"
        "  gl_FragColor = texture2D(uTex, vUv);\n"
        "}\n";
    GLuint vs = compileShader(GL_VERTEX_SHADER, vsSrc);
    GLuint fs = compileShader(GL_FRAGMENT_SHADER, fsSrc);
    GLuint prog = glCreateProgram();
    glAttachShader(prog, vs);
    glAttachShader(prog, fs);
    glLinkProgram(prog);
    glUseProgram(prog);

    GLint aPos = glGetAttribLocation(prog, "aPos");
    GLint aUv = glGetAttribLocation(prog, "aUv");
    glEnableVertexAttribArray(aPos);
    glEnableVertexAttribArray(aUv);

    // Match real AOSP BootAnimation sizing + trim.txt sub-rect positioning:
    // Fit desc.width x desc.height inside surfW x surfH (never zoom past 1.0x), centered.
    float scaleX = static_cast<float>(surfW) / static_cast<float>(desc.width);
    float scaleY = static_cast<float>(surfH) / static_cast<float>(desc.height);
    float scale = std::min(1.0f, std::min(scaleX, scaleY));
    float descDrawW = desc.width * scale;
    float descDrawH = desc.height * scale;
    float originX = (static_cast<float>(surfW) - descDrawW) * 0.5f;
    float originY = (static_cast<float>(surfH) - descDrawH) * 0.5f;

    auto makeQuadVerts = [&](float pxL, float pxT, float pxR, float pxB, GLfloat outV[16]) {
        float x0 = (pxL / static_cast<float>(surfW)) * 2.0f - 1.0f;
        float x1 = (pxR / static_cast<float>(surfW)) * 2.0f - 1.0f;
        float yTop = 1.0f - (pxT / static_cast<float>(surfH)) * 2.0f;
        float yBot = 1.0f - (pxB / static_cast<float>(surfH)) * 2.0f;
        outV[0] = x0; outV[1] = yBot; outV[2] = 0.0f; outV[3] = 1.0f;
        outV[4] = x1; outV[5] = yBot; outV[6] = 1.0f; outV[7] = 1.0f;
        outV[8] = x0; outV[9] = yTop; outV[10] = 0.0f; outV[11] = 0.0f;
        outV[12] = x1; outV[13] = yTop; outV[14] = 1.0f; outV[15] = 0.0f;
    };
    GLfloat verts[16];
    makeQuadVerts(originX, originY, originX + descDrawW, originY + descDrawH, verts);

    GLuint tex = 0;
    glGenTextures(1, &tex);
    glBindTexture(GL_TEXTURE_2D, tex);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
    glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
    glEnable(GL_BLEND);
    glBlendFunc(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);

    glViewport(0, 0, surfW, surfH);
    const int64_t frameNs = 1000000000LL / desc.fps;
    struct timespec startTs {};
    clock_gettime(CLOCK_MONOTONIC, &startTs);
    int64_t startNs = static_cast<int64_t>(startTs.tv_sec) * 1000000000LL + startTs.tv_nsec;

    std::vector<uint8_t> rawFrame;
    std::vector<uint8_t> rgbaFrame;
    int32_t texW = 0, texH = 0;

    for (const auto& part : desc.parts) {
        if (part.type == 'p' && shouldExitBootanim(testMode, startNs)) break;
        for (int loop = 0; part.count == 0 || loop < part.count; ++loop) {
            if (part.type == 'p' && shouldExitBootanim(testMode, startNs)) break;
            for (size_t fi = 0; fi < part.frames.size(); ++fi) {
                const ZipEntry* entry = part.frames[fi];
                if (part.type == 'p' && shouldExitBootanim(testMode, startNs)) break;

                struct timespec t0 {};
                clock_gettime(CLOCK_MONOTONIC, &t0);
                int64_t fStart = static_cast<int64_t>(t0.tv_sec) * 1000000000LL + t0.tv_nsec;

                int32_t imgW = 0, imgH = 0;
                if (zip.extract(*entry, rawFrame) &&
                    decodeImageRGBA(rawFrame.data(), rawFrame.size(), rgbaFrame, imgW, imgH)) {
                    glClearColor(part.bgR, part.bgG, part.bgB, 1.0f);
                    glClear(GL_COLOR_BUFFER_BIT);
                    glBindTexture(GL_TEXTURE_2D, tex);
                    if (imgW != texW || imgH != texH) {
                        glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, imgW, imgH, 0, GL_RGBA, GL_UNSIGNED_BYTE,
                                     rgbaFrame.data());
                        texW = imgW;
                        texH = imgH;
                    } else {
                        glTexSubImage2D(GL_TEXTURE_2D, 0, 0, 0, imgW, imgH, GL_RGBA, GL_UNSIGNED_BYTE,
                                        rgbaFrame.data());
                    }
                    bool drawFrame = true;
                    if (fi < part.trims.size() && part.trims[fi].valid) {
                        const TrimRect& tr = part.trims[fi];
                        if (tr.w <= 0 || tr.h <= 0) {
                            drawFrame = false;
                        } else {
                            float l = originX + tr.x * scale;
                            float t = originY + tr.y * scale;
                            makeQuadVerts(l, t, l + tr.w * scale, t + tr.h * scale, verts);
                        }
                    } else {
                        // Preserve PNG's native aspect ratio & never over-zoom small images inside desc box
                        float imgScale = std::min(1.0f, std::min(descDrawW / static_cast<float>(imgW),
                                                                 descDrawH / static_cast<float>(imgH)));
                        float fw = imgW * imgScale;
                        float fh = imgH * imgScale;
                        float fl = (static_cast<float>(surfW) - fw) * 0.5f;
                        float ft = (static_cast<float>(surfH) - fh) * 0.5f;
                        makeQuadVerts(fl, ft, fl + fw, ft + fh, verts);
                    }
                    if (drawFrame) {
                        glVertexAttribPointer(aPos, 2, GL_FLOAT, GL_FALSE, 4 * sizeof(GLfloat), verts);
                        glVertexAttribPointer(aUv, 2, GL_FLOAT, GL_FALSE, 4 * sizeof(GLfloat), verts + 2);
                        glDrawArrays(GL_TRIANGLE_STRIP, 0, 4);
                    }
                    eglSwapBuffers(eglDpy, eglSurf);
                }

                struct timespec t1 {};
                clock_gettime(CLOCK_MONOTONIC, &t1);
                int64_t elapsed = (static_cast<int64_t>(t1.tv_sec) * 1000000000LL + t1.tv_nsec) - fStart;
                if (elapsed < frameNs) {
                    struct timespec slp {};
                    slp.tv_sec = (frameNs - elapsed) / 1000000000LL;
                    slp.tv_nsec = (frameNs - elapsed) % 1000000000LL;
                    nanosleep(&slp, nullptr);
                }
            }
            if (part.pause > 0) {
                for (int p = 0; p < part.pause; ++p) {
                    if (part.type == 'p' && shouldExitBootanim(testMode, startNs)) break;
                    struct timespec slp {};
                    slp.tv_sec = frameNs / 1000000000LL;
                    slp.tv_nsec = frameNs % 1000000000LL;
                    nanosleep(&slp, nullptr);
                }
            }
        }
    }

    eglMakeCurrent(eglDpy, EGL_NO_SURFACE, EGL_NO_SURFACE, EGL_NO_CONTEXT);
    eglDestroyContext(eglDpy, eglCtx);
    eglDestroySurface(eglDpy, eglSurf);
    eglTerminate(eglDpy);
    LOGI("bootanimation_zip exited cleanly");
    return 0;
}
