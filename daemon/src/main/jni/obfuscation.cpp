#include "obfuscation.h"

#include <fcntl.h>
#include <jni.h>
#include <slicer/dex_utf8.h>
#include <slicer/reader.h>
#include <slicer/writer.h>
#include <sys/mman.h>
#include <unistd.h>

#include <algorithm>
#include <map>
#include <mutex>
#include <random>
#include <string>
#include <string_view>
#include <utils/jni_helper.hpp>

#include "sharedmem_compat.h"

namespace {

std::once_flag init_flag;

std::map<std::string, std::string> signatures = {
    {"Lde/robv/android/xposed/", ""},         {"Landroid/app/AndroidApp", ""},
    {"Landroid/content/res/XRes", ""},        {"Landroid/content/res/XModule", ""},
    {"Lio/github/libxposed/api/Xposed", ""},  {"Lorg/matrix/vector/core/", ""},
    {"Lorg/matrix/vector/nativebridge/", ""}, {"Lorg/matrix/vector/service/", ""},
};

}  // anonymous namespace

// Converts Dex signatures to Java format.
// Trailing slashes are translated to dots, which correctly aligns with
// Java's string matching expectations for package prefixes.
static std::string to_java(const std::string &signature) {
    std::string java(signature, 1);
    std::replace(java.begin(), java.end(), '/', '.');
    return java;
}

static void ensureInitialized(JNIEnv *env) {
    // Thread-safe one-time initialization
    std::call_once(init_flag, [&]() {
        LOGD("ObfuscationManager.init");

        auto regen = [](std::string_view original_signature) {
            static constexpr auto chrs = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";

            thread_local static std::mt19937 rg{std::random_device{}()};
            thread_local static std::uniform_int_distribution<std::string::size_type> pick(
                0, strlen(chrs) - 1);
            thread_local static std::uniform_int_distribution<std::string::size_type> choose_slash(
                0, 10);

            std::string out;
            size_t length = original_signature.size();
            out.reserve(length);
            out += "L";

            for (size_t i = 1; i < length - 1; i++) {
                if (choose_slash(rg) > 8 &&  // 20% chance for a slash
                    out.back() != '/' &&     // Avoid consecutive slashes
                    i != 1 &&                // No slash immediately after 'L'
                    i != length - 2) {       // No slash right before the end
                    out += "/";
                } else {
                    out += chrs[pick(rg)];
                }
            }

            // Respect the original termination character type to prevent
            if (original_signature.back() == '/') {
                out += "/";
            } else {
                out += chrs[pick(rg)];
            }

            if (out.length() != original_signature.length()) {
                LOGE("Length mismatch! Org: %zu vs New: %zu. '%s' -> '%s'",
                     original_signature.length(), out.length(),
                     std::string(original_signature).c_str(), out.c_str());
            }

            return out;
        };

        for (auto &i : signatures) {
            i.second = regen(i.first);
            LOGV("%s => %s", i.first.c_str(), i.second.c_str());
        }

        LOGD("ObfuscationManager init successfully");
    });
}

// Through the lsplant wrappers rather than raw JNI: each one clears a pending exception and logs
// the Java stack behind it, which is what a failed lookup here would otherwise cost. Returning a
// null jclass while leaving NoClassDefFoundError pending -- as the raw form did -- hands the next
// JNI call undefined behaviour. They also return scoped references, so the local refs this loop
// used to leak per entry are released on the spot.
static jobject stringMapToJavaHashMap(JNIEnv *env, const std::map<std::string, std::string> &map) {
    auto map_class = lsplant::JNI_FindClass(env, "java/util/HashMap");
    if (!map_class) return nullptr;

    auto init = lsplant::JNI_GetMethodID(env, map_class, "<init>", "()V");
    auto put = lsplant::JNI_GetMethodID(env, map_class, "put",
                                        "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;");
    if (!init || !put) return nullptr;

    auto hash_map = lsplant::JNI_NewObject(env, map_class, init);
    if (!hash_map) return nullptr;

    for (const auto &[key, value] : map) {
        auto key_java = lsplant::JNI_NewStringUTF(env, key);
        auto value_java = lsplant::JNI_NewStringUTF(env, value);
        lsplant::JNI_CallObjectMethod(env, hash_map, put, key_java, value_java);
    }

    return lsplant::JNI_NewGlobalRef(env, hash_map);
}

extern "C" JNIEXPORT jobject JNICALL
Java_org_matrix_vector_daemon_utils_ObfuscationManager_getSignatures(
    JNIEnv *env, [[maybe_unused]] jclass clazz) {
    ensureInitialized(env);

    static jobject signatures_jni = nullptr;
    static std::once_flag jni_map_flag;

    // Thread-safe, one-time JNI HashMap translation
    std::call_once(jni_map_flag, [&]() {
        std::map<std::string, std::string> signatures_java;
        for (const auto &i : signatures) {
            signatures_java[to_java(i.first)] = to_java(i.second);
        }
        signatures_jni = stringMapToJavaHashMap(env, signatures_java);
    });

    return signatures_jni;
}

static int obfuscateDexBuffer(const void *dex_data, size_t size, size_t *out_size) {
    dex::Reader reader{reinterpret_cast<const dex::u1 *>(dex_data), size};
    reader.CreateFullIr();
    auto ir = reader.GetIr();

    LOGD("Mutating strings in-place");
    // Mutate strings in-place.
    for (auto &i : ir->strings) {
        const char *s = i->c_str();
        for (const auto &signature : signatures) {
            char *p = const_cast<char *>(strstr(s, signature.first.c_str()));
            if (p) memcpy(p, signature.second.c_str(), signature.first.length());
        }
    }

    dex::Writer writer(ir);
    size_t new_size;
    DexAllocator allocator;

    // CreateImage calls allocator.Allocate()
    auto *image = writer.CreateImage(&allocator, &new_size);
    LOGD("writer.CreateImage returned: %p", image);

    if (out_size != nullptr) *out_size = new_size;
    return allocator.GetFd();
}

extern "C" JNIEXPORT jlongArray JNICALL
Java_org_matrix_vector_daemon_utils_ObfuscationManager_obfuscateDex(JNIEnv *env,
                                                                    [[maybe_unused]] jclass clazz,
                                                                    jint fd, jlong size_long) {
    ensureInitialized(env);

    auto size = static_cast<size_t>(size_long);
    if (fd < 0 || size == 0) {
        LOGE("obfuscateDex: bad input fd=%d size=%zu", fd, size);
        return nullptr;
    }
    LOGV("obfuscateDex: fd=%d, size=%zu", fd, size);

    // CRITICAL: We MUST use MAP_SHARED here, not MAP_PRIVATE.
    // 1. The buffer is backed by memfd or ashmem. Mapping these as MAP_PRIVATE creates a
    //    Copy-On-Write (COW) layer. In many Android kernel configurations, this COW layer does not
    //    correctly fault-in the initial contents from the shared source, resulting in the JNI side
    //    seeing unpopulated zero-pages. This causes slicer to fail immediately.
    // 2. Using MAP_SHARED ensures we have direct access to the same physical pages populated by
    //    the Java layer.
    // 3. ZERO-COPY MUTATION: Slicer's Intermediate Representation (IR) points directly into this
    //    mapped memory for string data. By mutating the buffer in-place, we update the IR's state
    //    without any additional heap allocations. This is safe here because the Daemon owns the
    //    lifecycle of this temporary buffer and the Java caller will discard the un-obfuscated
    //    original anyway.
    void *mem = mmap(nullptr, size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    if (mem == MAP_FAILED) {
        LOGE("Failed to map input dex");
        return nullptr;
    }

    bool needs_obfuscation = false;
    for (const auto &sig : signatures) {
        if (memmem(mem, size, sig.first.c_str(), sig.first.length()) != nullptr) {
            needs_obfuscation = true;
            break;
        }
    }

    auto answer = [env](int result_fd, size_t result_size) -> jlongArray {
        jlongArray arr = env->NewLongArray(2);
        if (arr == nullptr) return nullptr;
        jlong values[2] = {static_cast<jlong>(result_fd), static_cast<jlong>(result_size)};
        env->SetLongArrayRegion(arr, 0, 2, values);
        return arr;
    };

    if (!needs_obfuscation) {
        LOGV("No target signatures found in fd=%d, skipping slicer.", fd);
        munmap(mem, size);
        // Hand the caller a duplicate it owns outright, so the Java side can adoptFd it without
        // stealing the descriptor out from under the caller's ParcelFileDescriptor.
        int dup = fcntl(fd, F_DUPFD_CLOEXEC, 0);
        if (dup < 0) {
            PLOGE("dup of dex fd");
            return nullptr;
        }
        return answer(dup, size);
    }

    // Process the DEX and obtain a new file descriptor for the output
    size_t new_size = 0;
    int new_fd = obfuscateDexBuffer(mem, size, &new_size);

    // Safely unmap the input buffer mapping. The fd itself stays owned by the caller.
    munmap(mem, size);

    if (new_fd < 0) {
        LOGE("Obfuscation failed to create new dex buffer");
        return nullptr;
    }
    return answer(new_fd, new_size);
}

extern "C" JNIEXPORT jint JNICALL
Java_org_matrix_vector_daemon_utils_ObfuscationManager_createSharedMemory(JNIEnv *env,
                                                                         [[maybe_unused]] jclass clazz,
                                                                         jstring name, jlong size_long) {
    const char *name_chars = name != nullptr ? env->GetStringUTFChars(name, nullptr) : nullptr;
    const char *region_name = name_chars != nullptr ? name_chars : "vector_dex";
    int fd = vector_sharedmem_create(region_name, static_cast<size_t>(size_long));
    if (name_chars != nullptr) env->ReleaseStringUTFChars(name, name_chars);
    if (fd < 0) PLOGE("createSharedMemory(%s, %lld)", region_name, static_cast<long long>(size_long));
    return fd;
}
