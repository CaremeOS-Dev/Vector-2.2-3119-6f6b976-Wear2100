#include <dex_builder.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/system_properties.h>
#include <unistd.h>

#include <algorithm>
#include <atomic>
#include <cerrno>
#include <cstddef>
#include <cstdlib>
#include <cstring>
#include <string>

#include "common/config.h"
#include "elf/elf_image.h"
#include "elf/symbol_cache.h"
#include "framework/android_types.h"
#include "jni/jni_bridge.h"
#include "jni/jni_hooks.h"
#include "jni/resources_hook.h"

namespace vector::native::jni {

// --- Type Aliases for Native Android Framework Functions ---

// Signature for android::ResXMLParser::getAttributeNameID(size_t)
using TYPE_GET_ATTR_NAME_ID = int32_t (*)(void *, size_t);
// Signature for android::ResXMLParser::getAttributeNameResID(size_t)
using TYPE_GET_ATTR_NAME_RES_ID = uint32_t (*)(void *, size_t);
// Signature for android::ResXMLParser::getStrings()
using TYPE_GET_STRINGS = const android::ResStringPool *(*)(void *);
// Signature for android::ResXMLParser::restart()
using TYPE_RESTART = void (*)(void *);
// Signature for android::ResXMLParser::next()
using TYPE_NEXT = int32_t (*)(void *);

// --- JNI Globals & Cached IDs ---
static jclass classXResources;
static jmethodID methodXResourcesTranslateAttrId;
static jmethodID methodXResourcesTranslateResId;

// --- Native Function Pointers ---
// To store the memory addresses of the private Android framework functions.
static TYPE_NEXT ResXMLParser_next = nullptr;
static TYPE_RESTART ResXMLParser_restart = nullptr;
static TYPE_GET_ATTR_NAME_ID ResXMLParser_getAttributeNameID = nullptr;
static TYPE_GET_ATTR_NAME_RES_ID ResXMLParser_getAttributeNameResID = nullptr;
static TYPE_GET_STRINGS ResXMLParser_getStrings = nullptr;

/**
 * @brief Constructs the class name for the XResources class at runtime.
 */
static std::string GetXResourcesClassName() {
    // Use a static local variable to ensure this lookup and string manipulation
    // only happens once.
    static std::string name = []() {
        auto &obfs_map = ConfigBridge::GetInstance()->obfuscation_map();
        if (obfs_map.empty()) {
            LOGW("GetXResourcesClassName: obfuscation_map is empty.");
        }
        // The key is the original, unobfuscated class name prefix.
        // The value is the new, obfuscated prefix.
        auto it = obfs_map.find("android.content.res.XRes");
        if (it == obfs_map.end()) {
            LOGE("Could not find obfuscated name for XResources.");
            return std::string();
        }
        std::string jni_name = it->second + "ources";
        LOGD("Resolved XResources class name to: {}", jni_name.c_str());
        return jni_name;
    }();
    return name;
}

/**
 * @brief Finds and caches the addresses of private functions in libandroidfw.so.
 *
 * It uses the ElfImage utility to parse the Android framework's shared library in memory,
 * find functions by their C++ mangled names, and
 * store their addresses in our global function pointers.
 *
 * @return True if all required symbols were found, false otherwise.
 */
static bool PrepareSymbols() {
    ElfImage fw(kFrameworkLibraryName);
    if (!fw.IsValid()) {
        LOGE("Failed to open Android framework library.");
        return false;
    };

    // The mangled names are specific to the compiler and architecture.
    // This is a very fragile part of the hook.

    // Find android::ResXMLParser::next()
    if (!(ResXMLParser_next = fw.getSymbAddress<TYPE_NEXT>("_ZN7android12ResXMLParser4nextEv"))) {
        LOGE("Failed to find symbol: ResXMLParser::next");
        return false;
    }
    // Find android::ResXMLParser::restart()
    if (!(ResXMLParser_restart =
              fw.getSymbAddress<TYPE_RESTART>("_ZN7android12ResXMLParser7restartEv"))) {
        LOGE("Failed to find symbol: ResXMLParser::restart");
        return false;
    };
    // Find android::ResXMLParser::getAttributeNameID(unsigned int/long)
    if (!(ResXMLParser_getAttributeNameID = fw.getSymbAddress<TYPE_GET_ATTR_NAME_ID>(
              LP_SELECT("_ZNK7android12ResXMLParser18getAttributeNameIDEj",
                        "_ZNK7android12ResXMLParser18getAttributeNameIDEm")))) {
        LOGE("Failed to find symbol: ResXMLParser::getAttributeNameID");
        return false;
    }
    // The next two are only needed for the attribute name half of the rewrite, so a library that
    // does not export them costs that half rather than the whole resource hook.
    // Find android::ResXMLParser::getAttributeNameResID(unsigned int/long)
    if (!(ResXMLParser_getAttributeNameResID = fw.getSymbAddress<TYPE_GET_ATTR_NAME_RES_ID>(
              LP_SELECT("_ZNK7android12ResXMLParser21getAttributeNameResIDEj",
                        "_ZNK7android12ResXMLParser21getAttributeNameResIDEm")))) {
        LOGW("Failed to find symbol: ResXMLParser::getAttributeNameResID");
    }
    // Find android::ResXMLParser::getStrings()
    if (!(ResXMLParser_getStrings =
              fw.getSymbAddress<TYPE_GET_STRINGS>("_ZNK7android12ResXMLParser10getStringsEv"))) {
        LOGW("Failed to find symbol: ResXMLParser::getStrings");
    }
    // Initialize another part of the resource framework that we depend on.
    return android::ResStringPool::setup(lsplant::InitInfo{
        .art_symbol_resolver = [&](auto s) { return fw.template getSymbAddress<>(s); }});
}

/**
 * @brief JNI entry point to initialize the entire native resources hook.
 */
VECTOR_DEF_NATIVE_METHOD(jboolean, ResourcesHook, initXResourcesNative) {
    const auto x_resources_class_name = GetXResourcesClassName();
    if (x_resources_class_name.empty()) {
        return JNI_FALSE;
    }

    if (auto classXResources_ =
            Context::GetInstance()->FindClassFromCurrentLoader(env, x_resources_class_name)) {
        classXResources = JNI_NewGlobalRef(env, classXResources_);
    } else {
        LOGE("Error while loading XResources class '{}'", x_resources_class_name.c_str());
        return JNI_FALSE;
    }

    // Dynamically build the method signature using the (possibly obfuscated) class name.
    std::string x_resources_jni_name = "L" + x_resources_class_name + ";";
    std::replace(x_resources_jni_name.begin(), x_resources_jni_name.end(), '.', '/');

    // Wrapped, like the lookup below: a missing method throws NoSuchMethodError, and the raw form
    // returned JNI_FALSE to Java with that exception still pending, so the caller saw a throw where
    // it had asked for a boolean.
    methodXResourcesTranslateResId = lsplant::JNI_GetStaticMethodID(
        env, classXResources, "translateResId",
        fmt::format("(I{}Landroid/content/res/Resources;)I", x_resources_jni_name));
    if (!methodXResourcesTranslateResId) {
        LOGE("Failed to find method: XResources.translateResId");
        return JNI_FALSE;
    }

    methodXResourcesTranslateAttrId = lsplant::JNI_GetStaticMethodID(
        env, classXResources, "translateAttrId",
        fmt::format("(Ljava/lang/String;{})I", x_resources_jni_name));
    if (!methodXResourcesTranslateAttrId) {
        LOGE("Failed to find method: XResources.translateAttrId");
        return JNI_FALSE;
    }

    if (!PrepareSymbols()) {
        LOGE("Failed to prepare native symbols for resource hooking.");
        return JNI_FALSE;
    }
    return JNI_TRUE;
}

/**
 * @brief Removes the 'final' modifier from a Java class at runtime.
 * This allows the framework to create subclasses of what are normally final classes.
 */
VECTOR_DEF_NATIVE_METHOD(jboolean, ResourcesHook, makeInheritable, jclass target_class) {
    if (lsplant::MakeClassInheritable(env, target_class)) {
        return JNI_TRUE;
    }
    return JNI_FALSE;
}

/**
 * @brief Returns the device API level, or 0 when the property cannot be read.
 *
 * Needed because the two ways of defining a class from a dex held in memory do not overlap: the
 * ByteBuffer constructor is API 26, the path constructor is all that Nougat has.
 */
static int RuntimeSdk() {
    static const int sdk = [] {
        char value[PROP_VALUE_MAX] = {};
        return __system_property_get("ro.build.version.sdk", value) > 0 ? atoi(value) : 0;
    }();
    return sdk;
}

#ifndef MFD_CLOEXEC
#define MFD_CLOEXEC 0x0001U
#endif

/**
 * @brief Puts @p size bytes of @p data behind a descriptor that can be reopened by path.
 *
 * On API 26 the dex goes straight into a ByteBuffer and no file is involved. On 7.1 the only
 * loader is DexClassLoader, which wants a path, and `/proc/self/fd/N` is a path that reopens
 * whatever is behind N. So the dex has to have a descriptor that survives being reopened, which
 * rules out ashmem: opening `/proc/self/fd/N` for an ashmem region asks the driver for a new
 * region rather than returning the existing one.
 *
 * memfd is preferred and is what the daemon uses to hand the framework dex over. It is not
 * guaranteed here: Android N's seccomp policy rejects memfd_create for zygote children, and
 * system_server is one. O_TMPFILE is the fallback - the file exists only as an inode, is writable
 * by uid 1000 in /data/system, and is gone the moment the descriptor closes, so a crash mid-write
 * cannot leave a stray dex behind.
 *
 * @return A descriptor positioned at 0, or -1.
 */
static int DexImageFd(const void *data, size_t size, std::string *named_path) {
    int fd = -1;

#ifdef __NR_memfd_create
    fd = static_cast<int>(syscall(__NR_memfd_create, "vector-xresources", MFD_CLOEXEC));
    if (fd >= 0 && ftruncate(fd, static_cast<off_t>(size)) != 0) {
        close(fd);
        fd = -1;
    }
#endif

    // Neither memfd nor O_TMPFILE is guaranteed here. Android N's seccomp policy rejects
    // memfd_create for zygote children, and system_server is one; O_TMPFILE needs a filesystem
    // that implements it. A named file is the last resort, and its name has to end in ".dex":
    // DexPathList reads the suffix to decide whether a path is a dex or a zip, and hands anything
    // else to ZipFile, which rejects a raw dex.
    if (fd < 0) {
        for (const char *dir : {"/data/system", "/data/local/tmp"}) {
            fd = open(dir, O_TMPFILE | O_RDWR | O_CLOEXEC, 0600);
            if (fd >= 0) break;
        }
    }
    if (fd < 0) {
        for (const char *dir : {"/data/system", "/data/local/tmp"}) {
            std::string candidate = std::string(dir) + "/.vector-xresources-" +
                                    std::to_string(getpid()) + ".dex";
            fd = open(candidate.c_str(), O_CREAT | O_EXCL | O_RDWR | O_CLOEXEC, 0600);
            if (fd >= 0) {
                *named_path = candidate;
                break;
            }
        }
    }
    if (fd < 0) {
        LOGE("Cannot create a scratch dex: every strategy failed (errno={}).", errno);
        return -1;
    }

    const auto *cursor = static_cast<const char *>(data);
    size_t left = size;
    off_t offset = 0;
    while (left > 0) {
        ssize_t written = pwrite(fd, cursor, left, offset);
        if (written <= 0) {
            if (written < 0 && errno == EINTR) continue;
            LOGE("Writing the scratch dex failed at {}/{} bytes.", offset, size);
            close(fd);
            if (!named_path->empty()) unlink(named_path->c_str());
            named_path->clear();
            return -1;
        }
        cursor += written;
        left -= static_cast<size_t>(written);
        offset += written;
    }
    return fd;
}

/**
 * @brief Builds the dummy-class loader on releases without InMemoryDexClassLoader.
 *
 * Same generated dex, different container: the bytes go behind a descriptor and a loader reads
 * `/proc/self/fd/N` with no optimized directory, so ART maps the dex in place and writes no oat
 * file. That is the only option here - system_server cannot write to the oat directory of a
 * package it does not own, and dex2oat at this point would be a fork in the middle of forking.
 *
 * BaseDexClassLoader rather than DexClassLoader, for the same reason the framework loader in
 * `zygisk/module.cpp` uses it: up to API 25 `DexClassLoader(String, String, …)` is
 *
 *     super(dexPath, new File(optimizedDirectory), librarySearchPath, parent);
 *
 * so the null optimized directory that means "map it, do not compile it" is a null *String* that
 * `java.io.File` refuses with a NullPointerException before ART is ever reached. That was the v7
 * failure, and it left `initXResources` without a loader. BaseDexClassLoader takes the `File`
 * itself, and a null one is exactly the "no optimized directory" case. PathClassLoader is the
 * fallback: it hard-codes the same null.
 */
static jobject BuildDummySuperClassLoaderLegacy(JNIEnv *env, jobject parent,
                                                const void *image, size_t image_size) {
    std::string named_path;
    int fd = DexImageFd(image, image_size, &named_path);
    if (fd < 0) return nullptr;

    char fd_path[64];
    snprintf(fd_path, sizeof(fd_path), "/proc/self/fd/%d", fd);
    const char *path = named_path.empty() ? fd_path : named_path.c_str();

    jobject loader = nullptr;
    auto dex_path = lsplant::ScopedLocalRef<jstring>(env, env->NewStringUTF(path));
    if (dex_path) {
        // (String dexPath, File optimizedDirectory, String librarySearchPath, ClassLoader parent)
        if (auto base_loader = lsplant::JNI_FindClass(env, "dalvik/system/BaseDexClassLoader")) {
            auto constructor = lsplant::JNI_GetMethodID(
                env, base_loader, "<init>",
                "(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/ClassLoader;)V");
            if (constructor) {
                auto instance = lsplant::ScopedLocalRef<jobject>(
                    env, env->NewObject(base_loader.get(), constructor, dex_path.get(), nullptr,
                                        nullptr, parent));
                if (!env->ExceptionCheck() && instance) {
                    loader = instance.release();
                    LOGV("Dummy resource classes loaded through BaseDexClassLoader over {}.",
                         path);
                } else {
                    LOGE("BaseDexClassLoader rejected the scratch dex at {}.", path);
                    if (env->ExceptionCheck()) env->ExceptionDescribe();
                    env->ExceptionClear();
                }
            } else {
                LOGE("Failed to find the BaseDexClassLoader constructor.");
                env->ExceptionClear();
            }
        } else {
            LOGE("Failed to find dalvik/system/BaseDexClassLoader.");
            env->ExceptionClear();
        }

        // PathClassLoader(String dexPath, ClassLoader parent) is the same null optimized
        // directory, spelled by the platform, and has existed since API 1.
        if (!loader) {
            if (auto path_loader = lsplant::JNI_FindClass(env, "dalvik/system/PathClassLoader")) {
                auto constructor = lsplant::JNI_GetMethodID(
                    env, path_loader, "<init>",
                    "(Ljava/lang/String;Ljava/lang/ClassLoader;)V");
                if (constructor) {
                    auto instance = lsplant::ScopedLocalRef<jobject>(
                        env, env->NewObject(path_loader.get(), constructor, dex_path.get(),
                                            parent));
                    if (!env->ExceptionCheck() && instance) {
                        loader = instance.release();
                        LOGV("Dummy resource classes loaded through PathClassLoader over {}.",
                             path);
                    } else {
                        LOGE("PathClassLoader rejected the scratch dex at {}.", path);
                        if (env->ExceptionCheck()) env->ExceptionDescribe();
                        env->ExceptionClear();
                    }
                } else {
                    env->ExceptionClear();
                }
            } else {
                env->ExceptionClear();
            }
        }
    }

    // Callers must never see a pending exception: this runs on the zygote's fork path, and the
    // next JNI call after it would be the one to throw, far from the cause.
    if (env->ExceptionCheck()) {
        env->ExceptionDescribe();
        env->ExceptionClear();
    }

    // The loader opened the dex while it was being built and keeps its own descriptor, so both the
    // scratch file and the descriptor behind it can go now. Unlinking rather than deleting at the
    // end of the process is deliberate: this runs once per boot in system_server, and a file left
    // behind by a crash in between would otherwise sit in /data/system forever.
    if (!named_path.empty()) unlink(named_path.c_str());
    close(fd);
    return loader;
}

/**
 * @brief Builds a new ClassLoader in memory containing dynamically generated classes.
 *
 * This function creates a DEX file on-the-fly.
 * The DEX file contains dummy classes that inherit from key Android resource classes.
 * This allows the framework to inject its own logic by later creating classes that
 * inherit from these dummies.
 *
 * @return A new class loader holding the dummy classes, or nullptr on failure. Never returns with
 *         an exception pending: the caller decides what a missing resource hook means, and a
 *         pending exception left behind by a JNI helper is thrown at the next JNI call, which is
 *         in the middle of the zygote's fork path.
 */
jobject BuildDummySuperClassLoader(JNIEnv *env, jobject parent, const char *res_super,
                                   const char *ta_super) {
    using namespace startop::dex;

    // Cache the class and constructor for InMemoryDexClassLoader. On 7.1 that class does not
    // exist, and looking it up unconditionally is what aborted system_server: FindClass raises
    // ClassNotFoundException, the null class then goes into GetMethodID, and the process dies
    // before the resource hook has a chance to be skipped.
    static jclass in_memory_classloader = nullptr;
    static jmethodID initMid = nullptr;
    static bool in_memory_checked = false;

    if (RuntimeSdk() >= 26 && !in_memory_checked) {
        in_memory_checked = true;
        auto found = lsplant::JNI_FindClass(env, "dalvik/system/InMemoryDexClassLoader");
        if (found) {
            in_memory_classloader = lsplant::JNI_NewGlobalRef(env, found);
            if (in_memory_classloader) {
                initMid = lsplant::JNI_GetMethodID(
                    env, in_memory_classloader, "<init>",
                    "(Ljava/nio/ByteBuffer;Ljava/lang/ClassLoader;)V");
            }
        }
        if (!in_memory_classloader || !initMid) {
            LOGE("InMemoryDexClassLoader is unusable on API {}; the resource hook is skipped.",
                 RuntimeSdk());
            return nullptr;
        }
    }

    DexBuilder dex_file;

    // Create a class named "xposed.dummy.XResourcesSuperClass".
    ClassBuilder xresource_builder{dex_file.MakeClass("xposed/dummy/XResourcesSuperClass")};
    // Set its superclass to the one specified by the caller.
    xresource_builder.setSuperClass(TypeDescriptor::FromClassname(res_super));

    // Create a class named "xposed.dummy.XTypedArraySuperClass".
    ClassBuilder xtypearray_builder{dex_file.MakeClass("xposed/dummy/XTypedArraySuperClass")};
    // Set its superclass.
    xtypearray_builder.setSuperClass(TypeDescriptor::FromClassname(ta_super));

    // Finalize the DEX file into a memory buffer.
    slicer::MemView image{dex_file.CreateImage()};

    if (RuntimeSdk() < 26) {
        return BuildDummySuperClassLoaderLegacy(env, parent, image.ptr(), image.size());
    }

    // Wrap the memory buffer in a Java ByteBuffer.
    auto dex_buffer = lsplant::JNI_NewDirectByteBuffer(env, const_cast<void *>(image.ptr()),
                                                       image.size());
    if (!dex_buffer) return nullptr;

    // Create and return a new InMemoryDexClassLoader instance. Released from its scope because it
    // is handed straight back to the caller.
    return lsplant::JNI_NewObject(env, in_memory_classloader, initMid, dex_buffer, parent)
        .release();
}

VECTOR_DEF_NATIVE_METHOD(jobject, ResourcesHook, buildDummyClassLoader, jobject parent,
                         jstring resource_super_class, jstring typed_array_super_class) {
    return BuildDummySuperClassLoader(env, parent,
                                      lsplant::JUTFString(env, resource_super_class).get(),
                                      lsplant::JUTFString(env, typed_array_super_class).get());
}

/**
 * @brief Reports whether the pages spanning [addr, addr + len) are mapped.
 *
 * msync on an unmapped range fails with ENOMEM, which turns a read that would raise SIGSEGV into an
 * answer. The search below walks off the end of a struct whose size it does not know, so it needs
 * one.
 *
 * hook_bridge.cpp has the same helper, also with internal linkage. Folding the two into a shared
 * header is a follow-up; both are being edited in this round.
 */
static bool IsMapped(uintptr_t addr, size_t len) {
    static const size_t page = static_cast<size_t>(sysconf(_SC_PAGESIZE));
    if (page == 0) return false;
    const uintptr_t start = addr & ~(page - 1);
    const size_t span = ((addr + len) - start + page - 1) & ~(page - 1);
    return msync(reinterpret_cast<void *>(start), span, MS_ASYNC) == 0;
}

// The attribute name map is the member behind the string pool, so the distance to it is
// sizeof(ResStringPool), and that grows with almost every release: 0x80 on Android 10 and 0x130 on
// Android 17 for LP64. The bracket has to be per ABI, because every member of that class is a word
// and its lock is a single int on ILP32, which puts the same layout at 0x30 there - below the LP64
// floor, so a shared floor would start the search past what it is looking for. The ceilings are set
// so that the last slot the scan reads is still inside the ResXMLTree allocation on the newest
// release measured: msync answers for a page, not for a malloc chunk, and a process with heap
// tagging on faults on the word after the object rather than returning garbage.
static constexpr size_t kMinMapOffset = LP_SELECT(0x20, 0x40);
static constexpr size_t kMaxMapOffset = LP_SELECT(0xa0, 0x140);
// The map holds one id per string in the document's own pool, so a count this large is not a
// candidate but a coincidence.
static constexpr size_t kMaxMapEntries = 0x4000;
// Where the search landed: zero until it has run, kMapUnusable once it has given up. Inflation is
// not single threaded - RemoteViews and AsyncLayoutInflater both do it off the main thread - so the
// one variable that gates a raw write into framework memory is not left to luck.
static constexpr size_t kMapUnusable = ~static_cast<size_t>(0);
static std::atomic<size_t> attr_map_offset{0};
// getAttributeNameResID() runs the raw id through the dynamic reference table, so a module built as
// a shared library answers differently from the map it is reading and fails the match below. One
// such document is not proof that the offset cannot be found, so give up only after a few.
static constexpr int kMaxMapSearches = 3;
static std::atomic<int> attr_map_searches{0};

/**
 * @brief Reports whether a candidate array is the map the parser is reading its attributes from.
 *
 * Every attribute the parser answers with a non-zero id has to come back out of the array at the
 * index the parser names for it, which for a tag with several attributes leaves no room for a
 * coincidence.
 */
static bool MapsCurrentAttributes(void *parser, const uint32_t *map, size_t count,
                                  size_t attrCount) {
    bool matched = false;
    for (size_t idx = 0; idx < attrCount; idx++) {
        auto resID = ResXMLParser_getAttributeNameResID(parser, idx);
        if (resID == 0) continue;
        auto nameID = ResXMLParser_getAttributeNameID(parser, idx);
        if (nameID < 0 || static_cast<size_t>(nameID) >= count) return false;
        if (map[nameID] != resID) return false;
        matched = true;
    }
    return matched;
}

/**
 * @brief Returns the distance from the string pool to the attribute name map, or zero.
 */
static size_t FindAttributeNameMap(void *parser, uintptr_t pool, size_t attrCount) {
    for (size_t off = kMinMapOffset; off <= kMaxMapOffset; off += sizeof(void *)) {
        if (!IsMapped(pool + off, sizeof(void *) + sizeof(size_t))) break;
        auto candidate = *reinterpret_cast<uint32_t *const *>(pool + off);
        auto count = *reinterpret_cast<const size_t *>(pool + off + sizeof(void *));
        if (candidate == nullptr || count == 0 || count > kMaxMapEntries) continue;
        if (reinterpret_cast<uintptr_t>(candidate) % alignof(uint32_t) != 0) continue;
        if (!IsMapped(reinterpret_cast<uintptr_t>(candidate), count * sizeof(uint32_t))) continue;
        if (!MapsCurrentAttributes(parser, candidate, count, attrCount)) continue;
        return off;
    }
    return 0;
}

/**
 * @brief Returns the writable slot holding an attribute's mapped resource id, or nullptr.
 *
 * That map is what turns an attribute's string index into the resource id the inflater looks it up
 * by, so rewriting it is the only way a replacement layout can carry attributes of its own.
 * getAttributeNameResID() reads it but nothing exported writes it, so its address has to be found.
 * Hard-coding the offset is what killed this rewrite in Android 10: the map is the member behind
 * ResStringPool, and that class has since gained a vtable, a decode lock and a lookup cache. So
 * look for the slot instead - once per process, the layout being the same for every document - and
 * leave the attribute names alone if nothing matches, which is what happened on every release after
 * Pie anyway.
 *
 * @param searchedHere Whether this document has already paid for a search, so a failing one costs
 *                     the bracket once rather than once per attribute.
 */
static uint32_t *AttributeNameSlot(void *parser, const android::ResStringPool *strings,
                                   size_t attrCount, int32_t nameID, uint32_t resID,
                                   bool &searchedHere) {
    const auto pool = reinterpret_cast<uintptr_t>(strings);
    auto offset = attr_map_offset.load(std::memory_order_relaxed);
    if (offset == kMapUnusable) return nullptr;
    if (offset == 0) {
        if (searchedHere) return nullptr;
        searchedHere = true;
        offset = FindAttributeNameMap(parser, pool, attrCount);
        if (offset == 0) {
            if (attr_map_searches.fetch_add(1, std::memory_order_relaxed) + 1 < kMaxMapSearches)
                return nullptr;
            // And give up only if nothing has found it meanwhile: a document that another thread
            // matched is the answer, whatever this one failed to match.
            size_t unset = 0;
            if (!attr_map_offset.compare_exchange_strong(unset, kMapUnusable,
                                                         std::memory_order_relaxed))
                return nullptr;
            LOGW("Could not locate the attribute name map, leaving attribute names untranslated.");
            return nullptr;
        }
        attr_map_offset.store(offset, std::memory_order_relaxed);
    }

    // The offset was matched against one document; every other one gets the cheap half of the same
    // check, so a slot that has stopped being the map is skipped instead of written through. The
    // count sits in the word behind the pointer, which answers exactly what a page probe could only
    // approximate, and without a syscall per attribute.
    auto map = *reinterpret_cast<uint32_t *const *>(pool + offset);
    auto count = *reinterpret_cast<const size_t *>(pool + offset + sizeof(void *));
    if (map == nullptr || count > kMaxMapEntries) return nullptr;
    if (static_cast<size_t>(nameID) >= count) return nullptr;
    auto slot = map + static_cast<size_t>(nameID);
    return *slot == resID ? slot : nullptr;
}

/**
 * @brief The core resource rewriting function.
 *
 * This method iterates through a binary XML file as it's being parsed by the Android framework.
 * For each attribute and value, it calls back to Java to see
 * if the resource ID should be replaced with a different one.
 *
 * @param parserPtr A raw pointer to the native android::ResXMLParser object.
 * @param origRes The original XResources object.
 * @param repRes The replacement Resources object.
 */
VECTOR_DEF_NATIVE_METHOD(void, ResourcesHook, rewriteXmlReferencesNative, jlong parserPtr,
                         jobject origRes, jobject repRes) {
    // Cast the long from Java back to a native C++ pointer.
    // This is dangerous and assumes the Java code provides a valid pointer.
    auto parser = (android::ResXMLParser *)parserPtr;

    if (parser == nullptr) return;

    // Everything behind the parser is reached through the framework's own accessors: the tree used
    // to be read at fixed offsets, which stopped describing it in Android 10 and silently skipped
    // the whole attribute name half of this rewrite from then on. Without those accessors only the
    // values below are translated, which is all that happened on any release after Pie anyway.
    auto strings =
        ResXMLParser_getStrings != nullptr && ResXMLParser_getAttributeNameResID != nullptr
            ? ResXMLParser_getStrings(parser)
            : nullptr;
    android::ResXMLTree_attrExt *tag;
    size_t attrCount;
    bool searchedHere = false;

    // This loop iterates through all tokens in the binary XML file.
    do {
        // Call the native android::ResXMLParser::next() function via our pointer.
        switch (ResXMLParser_next(parser)) {
        case android::ResXMLParser::START_TAG:
            tag = (android::ResXMLTree_attrExt *)parser->mCurExt;
            attrCount = tag->attributeCount;
            // Loop through all attributes of the current XML tag.
            for (size_t idx = 0; idx < attrCount; idx++) {
                auto attr =
                    (android::ResXMLTree_attribute *)(((const uint8_t *)tag) + tag->attributeStart +
                                                      tag->attributeSize * idx);

                // Translate the attribute name's resource ID ---
                // e.g., for 'android:textColor', translate the ID for 'textColor'.
                int32_t attrNameID = ResXMLParser_getAttributeNameID(parser, idx);
                uint32_t oldAttrResID =
                    strings != nullptr ? ResXMLParser_getAttributeNameResID(parser, idx) : 0;

                // Only replace IDs that belong to the app's package (0x7f...), and only where the
                // map can be written back: a slot that was found by searching is trusted for
                // exactly as long as it keeps answering the same as the parser does.
                uint32_t *nameSlot = attrNameID >= 0 && oldAttrResID >= 0x7f000000
                                         ? AttributeNameSlot(parser, strings, attrCount, attrNameID,
                                                             oldAttrResID, searchedHere)
                                         : nullptr;
                if (nameSlot != nullptr) {
                    auto attrName = strings->stringAt(attrNameID);
                    // An index the pool cannot decode comes back empty, and NewString(nullptr, 0)
                    // is a JNI misuse that aborts the process under CheckJNI.
                    if (attrName.data_ != nullptr) {
                        jstring attrNameStr =
                            env->NewString((const jchar *)attrName.data_, attrName.length_);
                        if (env->ExceptionCheck()) goto leave;  // Critical check

                        // Call back to Java: XResources.translateAttrId(String name, ...)
                        jint attrResID = env->CallStaticIntMethod(
                            classXResources, methodXResourcesTranslateAttrId, attrNameStr, origRes);
                        env->DeleteLocalRef(attrNameStr);
                        if (env->ExceptionCheck()) goto leave;

                        // Directly modify the resource ID table in the parser's memory.
                        *nameSlot = attrResID;
                    }
                }

                // Translate the attribute's value if it's a reference ---
                // e.g., for 'android:textColor="@color/my_text"', translate the ID for
                // '@color/my_text'.
                if (attr->typedValue.dataType != android::Res_value::TYPE_REFERENCE) continue;

                jint oldValue = attr->typedValue.data;
                if (oldValue < 0x7f000000) continue;

                // Call back to Java: XResources.translateResId(int id, ...)
                jint newValue = env->CallStaticIntMethod(
                    classXResources, methodXResourcesTranslateResId, oldValue, origRes, repRes);
                if (env->ExceptionCheck()) goto leave;

                // If the ID was changed, update the value directly in the parser's
                // memory.
                if (newValue != oldValue) attr->typedValue.data = newValue;
            }
            continue;
        case android::ResXMLParser::END_DOCUMENT:
        case android::ResXMLParser::BAD_DOCUMENT:
            goto leave;  // Exit the loop.
        default:
            continue;  // Process next XML token.
        }
    } while (true);

// A single exit point for the function.
leave:
    // Reset the parser to its initial state so it can be read again.
    ResXMLParser_restart(parser);
}

// JNI method registration table.
static JNINativeMethod gMethods[] = {
    VECTOR_NATIVE_METHOD(ResourcesHook, initXResourcesNative, "()Z"),
    VECTOR_NATIVE_METHOD(ResourcesHook, makeInheritable, "(Ljava/lang/Class;)Z"),
    VECTOR_NATIVE_METHOD(ResourcesHook, buildDummyClassLoader,
                         "(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/"
                         "String;)Ljava/lang/ClassLoader;"),
    VECTOR_NATIVE_METHOD(ResourcesHook, rewriteXmlReferencesNative,
                         "(JLjava/lang/Object;Landroid/content/res/Resources;)V")};

void RegisterResourcesHook(JNIEnv *env) { REGISTER_VECTOR_NATIVE_METHODS(ResourcesHook); }
}  // namespace vector::native::jni
