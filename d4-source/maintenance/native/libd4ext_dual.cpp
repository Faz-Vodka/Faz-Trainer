#include <jni.h>
#include <android/log.h>
#include <android/input.h>
#include <android/keycodes.h>
#include <link.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <dirent.h>
#include <fcntl.h>
#include <unistd.h>
#include <malloc.h>
#include <pthread.h>
#include <dlfcn.h>

#include <atomic>
#include <cerrno>
#include <chrono>
#include <climits>
#include <cmath>
#include <cstdarg>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>
#include <deque>
#include <mutex>
#include <condition_variable>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <algorithm>
#include <strings.h>

#define VK_NO_PROTOTYPES
#include <vulkan/vulkan_core.h>

#include "d4ext_natives_dual.h"
#include "d4ext_vk11_spirv.h"
#include "d4ext_persist_core.h"

#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, "D4Ext", __VA_ARGS__)
#define LOGE(...) __android_log_print(ANDROID_LOG_ERROR, "D4Ext", __VA_ARGS__)

namespace {

enum class GameDataVersion : uint8_t {
    UNKNOWN      = 0,
    BUILD_1_61_1 = 1, // Bitmask: 0x01
    BUILD_1_73_0 = 2  // Bitmask: 0x02
};

struct RuntimeProfile {
    GameDataVersion version;
    const char*     tag;
    const uintptr_t* natOffsets;
    uintptr_t f_OFF_CAM_BASE_STOP_SHAKING;
    uintptr_t f_OFF_CAM_CINEMATIC_DIRECTOR;
    uintptr_t f_OFF_CAM_GAMEPLAY_DIRECTOR;
    uintptr_t f_OFF_CAM_OVERRIDE_FP_CTX;
    uintptr_t f_OFF_CAM_OVERRIDE_TP_CTX;
    uintptr_t f_OFF_CAM_OVERRIDE_TP_MODE;
    uintptr_t f_OFF_CAM_SCRIPTED_DIRECTOR;
    uintptr_t f_OFF_CAM_STOP_EXPLOSION_SHAKES;
    uintptr_t f_OFF_CPED_POOL;
    uintptr_t f_OFF_CPED_RESET_CAPSULE;
    uintptr_t f_OFF_CPHYSICAL_SET_MASS;
    uintptr_t f_OFF_CUTSCENE_MANAGER;
    uintptr_t f_OFF_CUTSMGR_GET_SCENE_ORIENT;
    uintptr_t f_OFF_CVEHICLE_POOL;
    uintptr_t f_OFF_FIDEVLOCAL_FINDFILEBEGIN;
    uintptr_t f_OFF_FIDEVLOCAL_GETATTRIBUTES;
    uintptr_t f_OFF_FIDEVLOCAL_GETFILESIZE;
    uintptr_t f_OFF_FIDEVLOCAL_GETFILETIME;
    uintptr_t f_OFF_FIDEVLOCAL_OPEN;
    uintptr_t f_OFF_FWCONFIGMANAGER_INSTANCE;
    uintptr_t f_OFF_FWSCRIPTGUID_CREATE;
    uintptr_t f_OFF_GET_ARCHETYPE_FROM_HASH;
    uintptr_t f_OFF_GLOBAL_CUR_THREAD;
    uintptr_t f_OFF_GOT_ACCESS;
    uintptr_t f_OFF_GOT_FOPEN;
    uintptr_t f_OFF_GOT_FREOPEN;
    uintptr_t f_OFF_GOT_INPUT_GET_EVENT;
    uintptr_t f_OFF_GOT_LSTAT;
    uintptr_t f_OFF_GOT_MOTION_GET_AXIS;
    uintptr_t f_OFF_GOT_MOTION_GET_X;
    uintptr_t f_OFF_GOT_MOTION_GET_Y;
    uintptr_t f_OFF_GOT_MOTION_HIST_X;
    uintptr_t f_OFF_GOT_MOTION_HIST_Y;
    uintptr_t f_OFF_GOT_OPEN;
    uintptr_t f_OFF_GOT_OPENDIR;
    uintptr_t f_OFF_GOT_OPEN_2;
    uintptr_t f_OFF_GOT_STAT;
    uintptr_t f_OFF_GOT_VK_CREATE_DEVICE;
    uintptr_t f_OFF_GOT_VK_CREATE_INSTANCE;
    uintptr_t f_OFF_GOT_VK_CREATE_SHADER_MODULE;
    uintptr_t f_OFF_GOT_VK_CREATE_SWAPCHAIN;
    uintptr_t f_OFF_GOT_VK_ENUM_DEV_EXTS;
    uintptr_t f_OFF_GOT_VK_GET_DEV_PROC_ADDR;
    uintptr_t f_OFF_GOT_VK_GET_PHYS_FEATS2;
    uintptr_t f_OFF_GOT_VK_GET_PHYS_PROPS;
    uintptr_t f_OFF_GOT_VK_GET_PHYS_PROPS2;
    uintptr_t f_OFF_GOT_VK_GET_PHYS_SURF_PRESENT_MODES;
    uintptr_t f_OFF_PARAM_ANDROID_NOVSYNC_VAL;
    uintptr_t f_OFF_GTATHREAD_VTABLE4;
    uintptr_t f_OFF_MIRROR_REFLECT_MSAA;
    uintptr_t f_OFF_MONITOR_CONFIG;
    uintptr_t f_OFF_NET_GAME_IN_PROGRESS;
    uintptr_t f_OFF_ORIG_CGAMECONFIG_D0;
    uintptr_t f_OFF_ORIG_PTFX_REGISTER_LIGHT;
    uintptr_t f_OFF_ORIG_PTXU_COLOUR_UPDATE;
    uintptr_t f_OFF_ORIG_RADIO_PREUPDATE;
    uintptr_t f_OFF_ORIG_SHADERFACTORY_PLACE;
    uintptr_t f_OFF_PLAYER_RADIO_STATION;
    uintptr_t f_OFF_PTFX_SCRIPT_BUCKETS;
    uintptr_t f_OFF_PTFX_SCRIPT_NUM_BUCKETS;
    uintptr_t f_OFF_RADIO_TRACK_SHUTDOWN;
    uintptr_t f_OFF_SCRIPT_GUID_POOL;
    uintptr_t f_OFF_SCR_GLOBALS;
    uintptr_t f_OFF_SCR_GLOBAL_SIZES;
    uintptr_t f_OFF_SCR_INSN_SIZES;
    uintptr_t f_OFF_SCR_PROG_HASH;
    uintptr_t f_OFF_SIG_INSN0;
    uintptr_t f_OFF_SIG_INSN1;
    uintptr_t f_OFF_STORE_DRAWABLE_POOL;
    uintptr_t f_OFF_STORE_DWD_POOL;
    uintptr_t f_OFF_STORE_FRAG_POOL;
    uintptr_t f_OFF_STR_ALLOCATOR;
    uintptr_t f_OFF_STR_DELETE_LRU;
    uintptr_t f_OFF_STR_GET_MEM_AVAIL;
    uintptr_t f_OFF_STR_GET_MEM_USED;
    uintptr_t f_OFF_STR_INFO;
    uintptr_t f_OFF_TEX_QUALITY;
    uintptr_t f_OFF_TLSDESC_CUR_THREAD;
    uintptr_t f_OFF_VK_FREE_KEEP;
    uintptr_t f_OFF_VTABLE_CGAMECONFIG_D0;
    uintptr_t f_OFF_VTABLE_LIGHTS_BUILD_DRAW;
    uintptr_t f_OFF_VTABLE_PTFX_REGISTER_LIGHT;
    uintptr_t f_OFF_VTABLE_PTXU_COLOUR_UPDATE;
    uintptr_t f_OFF_VTABLE_RADIO_PREUPDATE;
    uintptr_t f_OFF_VTABLE_SHADERFACTORY_PLACE;
    uintptr_t f_OFF_WEAPON_INFO_MGR_GET;
    uintptr_t f_OFF_WEATHER_CURR;
    uintptr_t f_OFF_WEATHER_NEXT;
    uintptr_t f_OFF_WEATHER_TYPES;
    uintptr_t f_OFF_FIDEVICE_MAX_EXTRA_MOUNTS;
    uintptr_t f_OFF_FIDEVICE_EXTRA_MOUNTS_CAP;
    uintptr_t f_OFF_GOT_WIN_GET_WIDTH;
    uintptr_t f_OFF_GOT_WIN_GET_HEIGHT;
    uintptr_t f_OFF_TOUCH_WIN_W;
    uintptr_t f_OFF_TOUCH_WIN_H;
    uintptr_t f_OFF_MAX_WANTED_LEVEL;
};

static constexpr RuntimeProfile kProfile161 = {
    GameDataVersion::BUILD_1_61_1,
    "1.61.1",
    d4off::kNatOff161,
    0x746ce0ULL, // OFF_CAM_BASE_STOP_SHAKING
    0x32bcf20ULL, // OFF_CAM_CINEMATIC_DIRECTOR
    0x32bcf38ULL, // OFF_CAM_GAMEPLAY_DIRECTOR
    0x31d0e14ULL, // OFF_CAM_OVERRIDE_FP_CTX
    0x31d0e18ULL, // OFF_CAM_OVERRIDE_TP_CTX
    0x31d0e1cULL, // OFF_CAM_OVERRIDE_TP_MODE
    0x32bcf40ULL, // OFF_CAM_SCRIPTED_DIRECTOR
    0x773658ULL, // OFF_CAM_STOP_EXPLOSION_SHAKES
    0x36a3e68ULL, // OFF_CPED_POOL
    0x1423528ULL, // OFF_CPED_RESET_CAPSULE
    0x14bd3d0ULL, // OFF_CPHYSICAL_SET_MASS
    0x32bcb70ULL, // OFF_CUTSCENE_MANAGER
    0x2add960ULL, // OFF_CUTSMGR_GET_SCENE_ORIENT
    0x3b93b08ULL, // OFF_CVEHICLE_POOL
    0x31852a8ULL, // OFF_FIDEVLOCAL_FINDFILEBEGIN
    0x31852d8ULL, // OFF_FIDEVLOCAL_GETATTRIBUTES
    0x3185290ULL, // OFF_FIDEVLOCAL_GETFILESIZE
    0x3185298ULL, // OFF_FIDEVLOCAL_GETFILETIME
    0x31851e8ULL, // OFF_FIDEVLOCAL_OPEN
    0x3fdb628ULL, // OFF_FWCONFIGMANAGER_INSTANCE
    0x2960318ULL, // OFF_FWSCRIPTGUID_CREATE
    0x287dae0ULL, // OFF_GET_ARCHETYPE_FROM_HASH
    0x46c3868ULL, // OFF_GLOBAL_CUR_THREAD
    0x31cc0b0ULL, // OFF_GOT_ACCESS
    0x31cbdd8ULL, // OFF_GOT_FOPEN
    0x31cbdb8ULL, // OFF_GOT_FREOPEN
    0x31cbef8ULL, // OFF_GOT_INPUT_GET_EVENT
    0x31cc248ULL, // OFF_GOT_LSTAT
    0x31cbf60ULL, // OFF_GOT_MOTION_GET_AXIS
    0x31cbf38ULL, // OFF_GOT_MOTION_GET_X
    0x31cbf40ULL, // OFF_GOT_MOTION_GET_Y
    0x31cbf50ULL, // OFF_GOT_MOTION_HIST_X
    0x31cbf58ULL, // OFF_GOT_MOTION_HIST_Y
    0x31cc218ULL, // OFF_GOT_OPEN
    0x31cc1a0ULL, // OFF_GOT_OPENDIR
    0x31cc210ULL, // OFF_GOT_OPEN_2
    0x31cbda8ULL, // OFF_GOT_STAT
    0x31cc548ULL, // OFF_GOT_VK_CREATE_DEVICE
    0x31cc510ULL, // OFF_GOT_VK_CREATE_INSTANCE
    0x31cc668ULL, // OFF_GOT_VK_CREATE_SHADER_MODULE
    0x31cc5f0ULL, // OFF_GOT_VK_CREATE_SWAPCHAIN
    0x31cc538ULL, // OFF_GOT_VK_ENUM_DEV_EXTS
    0x31cc558ULL, // OFF_GOT_VK_GET_DEV_PROC_ADDR
    0x31cc540ULL, // OFF_GOT_VK_GET_PHYS_FEATS2
    0x31cc488ULL, // OFF_GOT_VK_GET_PHYS_PROPS
    0x31cc748ULL, // OFF_GOT_VK_GET_PHYS_PROPS2
    0x31cc5e8ULL, // OFF_GOT_VK_GET_PHYS_SURF_PRESENT_MODES
    0x4065c08ULL, // OFF_PARAM_ANDROID_NOVSYNC_VAL
    0x30d8880ULL, // OFF_GTATHREAD_VTABLE4
    0x394b905ULL, // OFF_MIRROR_REFLECT_MSAA
    0x4065c78ULL, // OFF_MONITOR_CONFIG
    0x3de78b0ULL, // OFF_NET_GAME_IN_PROGRESS
    0x102be54ULL, // OFF_ORIG_CGAMECONFIG_D0
    0x2292754ULL, // OFF_ORIG_PTFX_REGISTER_LIGHT
    0x2b5367cULL, // OFF_ORIG_PTXU_COLOUR_UPDATE
    0xace600ULL, // OFF_ORIG_RADIO_PREUPDATE
    0x2a02a08ULL, // OFF_ORIG_SHADERFACTORY_PLACE
    0x33938c8ULL, // OFF_PLAYER_RADIO_STATION
    0x4049608ULL, // OFF_PTFX_SCRIPT_BUCKETS
    0x4049610ULL, // OFF_PTFX_SCRIPT_NUM_BUCKETS
    0xade6c4ULL, // OFF_RADIO_TRACK_SHUTDOWN
    0x3fdb170ULL, // OFF_SCRIPT_GUID_POOL
    0x46c2a10ULL, // OFF_SCR_GLOBALS
    0x46c2c10ULL, // OFF_SCR_GLOBAL_SIZES
    0x1ce88cULL, // OFF_SCR_INSN_SIZES
    0x46c2390ULL, // OFF_SCR_PROG_HASH
    0x15f86e0ULL, // OFF_SIG_INSN0
    0x15f86ecULL, // OFF_SIG_INSN1
    0x3fda2c8ULL, // OFF_STORE_DRAWABLE_POOL
    0x3fda230ULL, // OFF_STORE_DWD_POOL
    0x3fda360ULL, // OFF_STORE_FRAG_POOL
    0x3fe09d0ULL, // OFF_STR_ALLOCATOR
    0x298d380ULL, // OFF_STR_DELETE_LRU
    0x29a894cULL, // OFF_STR_GET_MEM_AVAIL
    0x298d274ULL, // OFF_STR_GET_MEM_USED
    0x4042488ULL, // OFF_STR_INFO
    0x3286fd8ULL, // OFF_TEX_QUALITY
    0x31cb888ULL, // OFF_TLSDESC_CUR_THREAD
    0x4532104ULL, // OFF_VK_FREE_KEEP
    0x30b2800ULL, // OFF_VTABLE_CGAMECONFIG_D0
    0x30c1c98ULL, // OFF_VTABLE_LIGHTS_BUILD_DRAW
    0x3151d08ULL, // OFF_VTABLE_PTFX_REGISTER_LIGHT
    0x319b1a0ULL, // OFF_VTABLE_PTXU_COLOUR_UPDATE
    0x3093248ULL, // OFF_VTABLE_RADIO_PREUPDATE
    0x31941a0ULL, // OFF_VTABLE_SHADERFACTORY_PLACE
    0x23260a0ULL, // OFF_WEAPON_INFO_MGR_GET
    0x3648d2cULL, // OFF_WEATHER_CURR
    0x3648d30ULL, // OFF_WEATHER_NEXT
    0x3647ec0ULL, // OFF_WEATHER_TYPES
    0x32819a4ULL, // OFF_FIDEVICE_MAX_EXTRA_MOUNTS (rage::fiDevice::sm_MaxExtraMounts, default=256)
    0x3e6cadaULL, // OFF_FIDEVICE_EXTRA_MOUNTS_CAP (s_ExtraMounts.m_Capacity u16)
    0x31cbed8ULL, // OFF_GOT_WIN_GET_WIDTH (ANativeWindow_getWidth@GOT)
    0x31cbee0ULL, // OFF_GOT_WIN_GET_HEIGHT (ANativeWindow_getHeight@GOT)
    0x3f63918ULL, // OFF_TOUCH_WIN_W (g_windowWidth)
    0x3f6391cULL, // OFF_TOUCH_WIN_H (g_windowHeight)
    0x31fe12cULL, // OFF_MAX_WANTED_LEVEL (CWanted::ms_MaximumWantedLevel)
};

static constexpr RuntimeProfile kProfile173 = {
    GameDataVersion::BUILD_1_73_0,
    "1.73.0",
    d4off::kNatOff173,
    0x74c990ULL, // OFF_CAM_BASE_STOP_SHAKING
    0x32dbb20ULL, // OFF_CAM_CINEMATIC_DIRECTOR
    0x32dbb38ULL, // OFF_CAM_GAMEPLAY_DIRECTOR
    0x31ef534ULL, // OFF_CAM_OVERRIDE_FP_CTX
    0x31ef538ULL, // OFF_CAM_OVERRIDE_TP_CTX
    0x31ef53cULL, // OFF_CAM_OVERRIDE_TP_MODE
    0x32dbb40ULL, // OFF_CAM_SCRIPTED_DIRECTOR
    0x779308ULL, // OFF_CAM_STOP_EXPLOSION_SHAKES
    0x36c3148ULL, // OFF_CPED_POOL
    0x142a704ULL, // OFF_CPED_RESET_CAPSULE
    0x14c45bcULL, // OFF_CPHYSICAL_SET_MASS
    0x32db770ULL, // OFF_CUTSCENE_MANAGER
    0x2afa9b8ULL, // OFF_CUTSMGR_GET_SCENE_ORIENT
    0x3bb6258ULL, // OFF_CVEHICLE_POOL
    0x31a36d0ULL, // OFF_FIDEVLOCAL_FINDFILEBEGIN
    0x31a3700ULL, // OFF_FIDEVLOCAL_GETATTRIBUTES
    0x31a36b8ULL, // OFF_FIDEVLOCAL_GETFILESIZE
    0x31a36c0ULL, // OFF_FIDEVLOCAL_GETFILETIME
    0x31a3610ULL, // OFF_FIDEVLOCAL_OPEN
    0x400cce8ULL, // OFF_FWCONFIGMANAGER_INSTANCE
    0x297d2a4ULL, // OFF_FWSCRIPTGUID_CREATE
    0x289aa6cULL, // OFF_GET_ARCHETYPE_FROM_HASH
    0x46f4f28ULL, // OFF_GLOBAL_CUR_THREAD
    0x31ea7d8ULL, // OFF_GOT_ACCESS
    0x31ea500ULL, // OFF_GOT_FOPEN
    0x31ea4e0ULL, // OFF_GOT_FREOPEN
    0x31ea620ULL, // OFF_GOT_INPUT_GET_EVENT
    0x31ea970ULL, // OFF_GOT_LSTAT
    0x31ea688ULL, // OFF_GOT_MOTION_GET_AXIS
    0x31ea660ULL, // OFF_GOT_MOTION_GET_X
    0x31ea668ULL, // OFF_GOT_MOTION_GET_Y
    0x31ea678ULL, // OFF_GOT_MOTION_HIST_X
    0x31ea680ULL, // OFF_GOT_MOTION_HIST_Y
    0x31ea940ULL, // OFF_GOT_OPEN
    0x31ea8c8ULL, // OFF_GOT_OPENDIR
    0x31ea938ULL, // OFF_GOT_OPEN_2
    0x31ea4d0ULL, // OFF_GOT_STAT
    0x31eac70ULL, // OFF_GOT_VK_CREATE_DEVICE
    0x31eac38ULL, // OFF_GOT_VK_CREATE_INSTANCE
    0x31ead90ULL, // OFF_GOT_VK_CREATE_SHADER_MODULE
    0x31ead18ULL, // OFF_GOT_VK_CREATE_SWAPCHAIN
    0x31eac60ULL, // OFF_GOT_VK_ENUM_DEV_EXTS
    0x31eac80ULL, // OFF_GOT_VK_GET_DEV_PROC_ADDR
    0x31eac68ULL, // OFF_GOT_VK_GET_PHYS_FEATS2
    0x31eabb0ULL, // OFF_GOT_VK_GET_PHYS_PROPS
    0x31eae70ULL, // OFF_GOT_VK_GET_PHYS_PROPS2
    0x31ead10ULL, // OFF_GOT_VK_GET_PHYS_SURF_PRESENT_MODES
    0x40972d0ULL, // OFF_PARAM_ANDROID_NOVSYNC_VAL
    0x30f6ca8ULL, // OFF_GTATHREAD_VTABLE4
    0x396ac05ULL, // OFF_MIRROR_REFLECT_MSAA
    0x4097340ULL, // OFF_MONITOR_CONFIG
    0ULL, // OFF_NET_GAME_IN_PROGRESS
    0x1033060ULL, // OFF_ORIG_CGAMECONFIG_D0
    0x22af18cULL, // OFF_ORIG_PTFX_REGISTER_LIGHT
    0x2b706d4ULL, // OFF_ORIG_PTXU_COLOUR_UPDATE
    0xad42e0ULL, // OFF_ORIG_RADIO_PREUPDATE
    0x2a1fa58ULL, // OFF_ORIG_SHADERFACTORY_PLACE
    0x33b24c8ULL, // OFF_PLAYER_RADIO_STATION
    0x407acc8ULL, // OFF_PTFX_SCRIPT_BUCKETS
    0x407acd0ULL, // OFF_PTFX_SCRIPT_NUM_BUCKETS
    0xae43a4ULL, // OFF_RADIO_TRACK_SHUTDOWN
    0x400c830ULL, // OFF_SCRIPT_GUID_POOL
    0x46f40d0ULL, // OFF_SCR_GLOBALS
    0x46f42d0ULL, // OFF_SCR_GLOBAL_SIZES
    0x1ceefcULL, // OFF_SCR_INSN_SIZES
    0x46f3a50ULL, // OFF_SCR_PROG_HASH
    0x1603eacULL, // OFF_SIG_INSN0
    0x1603eb8ULL, // OFF_SIG_INSN1
    0x400b988ULL, // OFF_STORE_DRAWABLE_POOL
    0x400b8f0ULL, // OFF_STORE_DWD_POOL
    0x400ba20ULL, // OFF_STORE_FRAG_POOL
    0x4012090ULL, // OFF_STR_ALLOCATOR
    0x29aa310ULL, // OFF_STR_DELETE_LRU
    0x29c599cULL, // OFF_STR_GET_MEM_AVAIL
    0x29aa204ULL, // OFF_STR_GET_MEM_USED
    0x4073b48ULL, // OFF_STR_INFO
    0x32a5bd8ULL, // OFF_TEX_QUALITY
    0x31e9fb0ULL, // OFF_TLSDESC_CUR_THREAD
    0x45637c4ULL, // OFF_VK_FREE_KEEP
    0x30d0ba8ULL, // OFF_VTABLE_CGAMECONFIG_D0
    0ULL, // OFF_VTABLE_LIGHTS_BUILD_DRAW
    0x3170130ULL, // OFF_VTABLE_PTFX_REGISTER_LIGHT
    0x31b95c8ULL, // OFF_VTABLE_PTXU_COLOUR_UPDATE
    0x30b15e8ULL, // OFF_VTABLE_RADIO_PREUPDATE
    0x31b25c8ULL, // OFF_VTABLE_SHADERFACTORY_PLACE
    0x2342ad8ULL, // OFF_WEAPON_INFO_MGR_GET
    0ULL, // OFF_WEATHER_CURR
    0ULL, // OFF_WEATHER_NEXT
    0ULL, // OFF_WEATHER_TYPES
    0x32a05acULL, // OFF_FIDEVICE_MAX_EXTRA_MOUNTS (rage::fiDevice::sm_MaxExtraMounts, default=256)
    0x3e983daULL, // OFF_FIDEVICE_EXTRA_MOUNTS_CAP (s_ExtraMounts.m_Capacity u16)
    0x31ea600ULL, // OFF_GOT_WIN_GET_WIDTH (ANativeWindow_getWidth@GOT)
    0x31ea608ULL, // OFF_GOT_WIN_GET_HEIGHT (ANativeWindow_getHeight@GOT)
    0x3f8f218ULL, // OFF_TOUCH_WIN_W (g_windowWidth)
    0x3f8f21cULL, // OFF_TOUCH_WIN_H (g_windowHeight)
    0x321c93cULL, // OFF_MAX_WANTED_LEVEL (CWanted::ms_MaximumWantedLevel)
};

// Resolved ONCE at init in ensureGtavBaseLocked() — zero runtime overhead
static std::atomic<const RuntimeProfile*> g_activeProfile{&kProfile173};
static GameDataVersion g_detectedDataVersion = GameDataVersion::UNKNOWN;
static uintptr_t g_natAddr[d4off::NAT_COUNT] = {};

static inline const RuntimeProfile* activeProf() noexcept {
    return g_activeProfile.load(std::memory_order_relaxed);
}
static inline bool isBuild161() noexcept { return g_detectedDataVersion == GameDataVersion::BUILD_1_61_1; }
static inline bool isBuild173() noexcept { return g_detectedDataVersion == GameDataVersion::BUILD_1_73_0; }

static constexpr uint32_t SIG_VAL0 = 0xf9400009U;
static constexpr uint32_t SIG_VAL1 = 0xd65f03c0U;

#define OFF_CAM_BASE_STOP_SHAKING (activeProf()->f_OFF_CAM_BASE_STOP_SHAKING)
#define OFF_CAM_CINEMATIC_DIRECTOR (activeProf()->f_OFF_CAM_CINEMATIC_DIRECTOR)
#define OFF_CAM_GAMEPLAY_DIRECTOR (activeProf()->f_OFF_CAM_GAMEPLAY_DIRECTOR)
#define OFF_CAM_OVERRIDE_FP_CTX (activeProf()->f_OFF_CAM_OVERRIDE_FP_CTX)
#define OFF_CAM_OVERRIDE_TP_CTX (activeProf()->f_OFF_CAM_OVERRIDE_TP_CTX)
#define OFF_CAM_OVERRIDE_TP_MODE (activeProf()->f_OFF_CAM_OVERRIDE_TP_MODE)
#define OFF_CAM_SCRIPTED_DIRECTOR (activeProf()->f_OFF_CAM_SCRIPTED_DIRECTOR)
#define OFF_CAM_STOP_EXPLOSION_SHAKES (activeProf()->f_OFF_CAM_STOP_EXPLOSION_SHAKES)
#define OFF_CPED_POOL (activeProf()->f_OFF_CPED_POOL)
#define OFF_CPED_RESET_CAPSULE (activeProf()->f_OFF_CPED_RESET_CAPSULE)
#define OFF_CPHYSICAL_SET_MASS (activeProf()->f_OFF_CPHYSICAL_SET_MASS)
#define OFF_CUTSCENE_MANAGER (activeProf()->f_OFF_CUTSCENE_MANAGER)
#define OFF_CUTSMGR_GET_SCENE_ORIENT (activeProf()->f_OFF_CUTSMGR_GET_SCENE_ORIENT)
#define OFF_CVEHICLE_POOL (activeProf()->f_OFF_CVEHICLE_POOL)
#define OFF_FIDEVLOCAL_FINDFILEBEGIN (activeProf()->f_OFF_FIDEVLOCAL_FINDFILEBEGIN)
#define OFF_FIDEVLOCAL_GETATTRIBUTES (activeProf()->f_OFF_FIDEVLOCAL_GETATTRIBUTES)
#define OFF_FIDEVLOCAL_GETFILESIZE (activeProf()->f_OFF_FIDEVLOCAL_GETFILESIZE)
#define OFF_FIDEVLOCAL_GETFILETIME (activeProf()->f_OFF_FIDEVLOCAL_GETFILETIME)
#define OFF_FIDEVLOCAL_OPEN (activeProf()->f_OFF_FIDEVLOCAL_OPEN)
#define OFF_FWCONFIGMANAGER_INSTANCE (activeProf()->f_OFF_FWCONFIGMANAGER_INSTANCE)
#define OFF_FWSCRIPTGUID_CREATE (activeProf()->f_OFF_FWSCRIPTGUID_CREATE)
#define OFF_GET_ARCHETYPE_FROM_HASH (activeProf()->f_OFF_GET_ARCHETYPE_FROM_HASH)
#define OFF_GLOBAL_CUR_THREAD (activeProf()->f_OFF_GLOBAL_CUR_THREAD)
#define OFF_GOT_ACCESS (activeProf()->f_OFF_GOT_ACCESS)
#define OFF_GOT_FOPEN (activeProf()->f_OFF_GOT_FOPEN)
#define OFF_GOT_FREOPEN (activeProf()->f_OFF_GOT_FREOPEN)
#define OFF_GOT_INPUT_GET_EVENT (activeProf()->f_OFF_GOT_INPUT_GET_EVENT)
#define OFF_GOT_LSTAT (activeProf()->f_OFF_GOT_LSTAT)
#define OFF_GOT_MOTION_GET_AXIS (activeProf()->f_OFF_GOT_MOTION_GET_AXIS)
#define OFF_GOT_MOTION_GET_X (activeProf()->f_OFF_GOT_MOTION_GET_X)
#define OFF_GOT_MOTION_GET_Y (activeProf()->f_OFF_GOT_MOTION_GET_Y)
#define OFF_GOT_MOTION_HIST_X (activeProf()->f_OFF_GOT_MOTION_HIST_X)
#define OFF_GOT_MOTION_HIST_Y (activeProf()->f_OFF_GOT_MOTION_HIST_Y)
#define OFF_GOT_OPEN (activeProf()->f_OFF_GOT_OPEN)
#define OFF_GOT_OPENDIR (activeProf()->f_OFF_GOT_OPENDIR)
#define OFF_GOT_OPEN_2 (activeProf()->f_OFF_GOT_OPEN_2)
#define OFF_GOT_STAT (activeProf()->f_OFF_GOT_STAT)
#define OFF_GOT_VK_CREATE_DEVICE (activeProf()->f_OFF_GOT_VK_CREATE_DEVICE)
#define OFF_GOT_VK_CREATE_INSTANCE (activeProf()->f_OFF_GOT_VK_CREATE_INSTANCE)
#define OFF_GOT_VK_CREATE_SHADER_MODULE (activeProf()->f_OFF_GOT_VK_CREATE_SHADER_MODULE)
#define OFF_GOT_VK_CREATE_SWAPCHAIN (activeProf()->f_OFF_GOT_VK_CREATE_SWAPCHAIN)
#define OFF_GOT_VK_ENUM_DEV_EXTS (activeProf()->f_OFF_GOT_VK_ENUM_DEV_EXTS)
#define OFF_GOT_VK_GET_DEV_PROC_ADDR (activeProf()->f_OFF_GOT_VK_GET_DEV_PROC_ADDR)
#define OFF_GOT_VK_GET_PHYS_FEATS2 (activeProf()->f_OFF_GOT_VK_GET_PHYS_FEATS2)
#define OFF_GOT_VK_GET_PHYS_PROPS (activeProf()->f_OFF_GOT_VK_GET_PHYS_PROPS)
#define OFF_GOT_VK_GET_PHYS_PROPS2 (activeProf()->f_OFF_GOT_VK_GET_PHYS_PROPS2)
#define OFF_GOT_VK_GET_PHYS_SURF_PRESENT_MODES (activeProf()->f_OFF_GOT_VK_GET_PHYS_SURF_PRESENT_MODES)
#define OFF_PARAM_ANDROID_NOVSYNC_VAL (activeProf()->f_OFF_PARAM_ANDROID_NOVSYNC_VAL)
#define OFF_GTATHREAD_VTABLE4 (activeProf()->f_OFF_GTATHREAD_VTABLE4)
#define OFF_MIRROR_REFLECT_MSAA (activeProf()->f_OFF_MIRROR_REFLECT_MSAA)
#define OFF_MONITOR_CONFIG (activeProf()->f_OFF_MONITOR_CONFIG)
#define OFF_NET_GAME_IN_PROGRESS (activeProf()->f_OFF_NET_GAME_IN_PROGRESS)
#define OFF_ORIG_CGAMECONFIG_D0 (activeProf()->f_OFF_ORIG_CGAMECONFIG_D0)
#define OFF_ORIG_PTFX_REGISTER_LIGHT (activeProf()->f_OFF_ORIG_PTFX_REGISTER_LIGHT)
#define OFF_ORIG_PTXU_COLOUR_UPDATE (activeProf()->f_OFF_ORIG_PTXU_COLOUR_UPDATE)
#define OFF_ORIG_RADIO_PREUPDATE (activeProf()->f_OFF_ORIG_RADIO_PREUPDATE)
#define OFF_ORIG_SHADERFACTORY_PLACE (activeProf()->f_OFF_ORIG_SHADERFACTORY_PLACE)
#define OFF_PLAYER_RADIO_STATION (activeProf()->f_OFF_PLAYER_RADIO_STATION)
#define OFF_PTFX_SCRIPT_BUCKETS (activeProf()->f_OFF_PTFX_SCRIPT_BUCKETS)
#define OFF_PTFX_SCRIPT_NUM_BUCKETS (activeProf()->f_OFF_PTFX_SCRIPT_NUM_BUCKETS)
#define OFF_RADIO_TRACK_SHUTDOWN (activeProf()->f_OFF_RADIO_TRACK_SHUTDOWN)
#define OFF_SCRIPT_GUID_POOL (activeProf()->f_OFF_SCRIPT_GUID_POOL)
#define OFF_SCR_GLOBALS (activeProf()->f_OFF_SCR_GLOBALS)
#define OFF_SCR_GLOBAL_SIZES (activeProf()->f_OFF_SCR_GLOBAL_SIZES)
#define OFF_SCR_INSN_SIZES (activeProf()->f_OFF_SCR_INSN_SIZES)
#define OFF_SCR_PROG_HASH (activeProf()->f_OFF_SCR_PROG_HASH)
#define OFF_SIG_INSN0 (activeProf()->f_OFF_SIG_INSN0)
#define OFF_SIG_INSN1 (activeProf()->f_OFF_SIG_INSN1)
#define OFF_STORE_DRAWABLE_POOL (activeProf()->f_OFF_STORE_DRAWABLE_POOL)
#define OFF_STORE_DWD_POOL (activeProf()->f_OFF_STORE_DWD_POOL)
#define OFF_STORE_FRAG_POOL (activeProf()->f_OFF_STORE_FRAG_POOL)
#define OFF_STR_ALLOCATOR (activeProf()->f_OFF_STR_ALLOCATOR)
#define OFF_STR_DELETE_LRU (activeProf()->f_OFF_STR_DELETE_LRU)
#define OFF_STR_GET_MEM_AVAIL (activeProf()->f_OFF_STR_GET_MEM_AVAIL)
#define OFF_STR_GET_MEM_USED (activeProf()->f_OFF_STR_GET_MEM_USED)
#define OFF_STR_INFO (activeProf()->f_OFF_STR_INFO)
#define OFF_TEX_QUALITY (activeProf()->f_OFF_TEX_QUALITY)
#define OFF_TLSDESC_CUR_THREAD (activeProf()->f_OFF_TLSDESC_CUR_THREAD)
#define OFF_VK_FREE_KEEP (activeProf()->f_OFF_VK_FREE_KEEP)
#define OFF_VTABLE_CGAMECONFIG_D0 (activeProf()->f_OFF_VTABLE_CGAMECONFIG_D0)
#define OFF_VTABLE_LIGHTS_BUILD_DRAW (activeProf()->f_OFF_VTABLE_LIGHTS_BUILD_DRAW)
#define OFF_VTABLE_PTFX_REGISTER_LIGHT (activeProf()->f_OFF_VTABLE_PTFX_REGISTER_LIGHT)
#define OFF_VTABLE_PTXU_COLOUR_UPDATE (activeProf()->f_OFF_VTABLE_PTXU_COLOUR_UPDATE)
#define OFF_VTABLE_RADIO_PREUPDATE (activeProf()->f_OFF_VTABLE_RADIO_PREUPDATE)
#define OFF_VTABLE_SHADERFACTORY_PLACE (activeProf()->f_OFF_VTABLE_SHADERFACTORY_PLACE)
#define OFF_WEAPON_INFO_MGR_GET (activeProf()->f_OFF_WEAPON_INFO_MGR_GET)
#define OFF_WEATHER_CURR (activeProf()->f_OFF_WEATHER_CURR)
#define OFF_WEATHER_NEXT (activeProf()->f_OFF_WEATHER_NEXT)
#define OFF_WEATHER_TYPES (activeProf()->f_OFF_WEATHER_TYPES)
#define OFF_FIDEVICE_MAX_EXTRA_MOUNTS (activeProf()->f_OFF_FIDEVICE_MAX_EXTRA_MOUNTS)
#define OFF_FIDEVICE_EXTRA_MOUNTS_CAP (activeProf()->f_OFF_FIDEVICE_EXTRA_MOUNTS_CAP)
#define OFF_GOT_WIN_GET_WIDTH (activeProf()->f_OFF_GOT_WIN_GET_WIDTH)
#define OFF_GOT_WIN_GET_HEIGHT (activeProf()->f_OFF_GOT_WIN_GET_HEIGHT)
#define OFF_TOUCH_WIN_W (activeProf()->f_OFF_TOUCH_WIN_W)
#define OFF_TOUCH_WIN_H (activeProf()->f_OFF_TOUCH_WIN_H)
#define OFF_MAX_WANTED_LEVEL (activeProf()->f_OFF_MAX_WANTED_LEVEL)

struct ScrVec3 {
    float x; uint32_t p0;
    float y; uint32_t p1;
    float z; uint32_t p2;
    ScrVec3() : x(0), p0(0), y(0), p1(0), z(0), p2(0) {}
    ScrVec3(float a, float b, float c) : x(a), p0(0), y(b), p1(0), z(c), p2(0) {}
};

struct Vec4f { float x, y, z, w; };

struct ScrCallContext {
    uint64_t* result;
    int32_t   argCount;
    int32_t   _pad0;
    uint64_t* args;
    int32_t   bufferCount;
    int32_t   _pad1;
    ScrVec3*  origVectors[4];
    Vec4f     tempVectors[4];
};

using NativeHandlerFn    = void (*)(ScrCallContext*);
using GtaThreadUpdateFn  = uint32_t (*)(void*);
using MotionGetXYFn      = float (*)(const void*, size_t);
using MotionGetHistXYFn  = float (*)(const void*, size_t, size_t);
using MotionGetAxisFn    = float (*)(const void*, int32_t, size_t);
using InputGetSourceFn   = int32_t (*)(const void*);
using InputGetTypeFn     = int32_t (*)(const void*);
using InputGetEventFn    = int32_t (*)(void*, void**);
using InputFinishEventFn = void (*)(void*, void*, int);
using KeyGetIntFn        = int32_t (*)(const void*);
using MotionGetActionFn  = int32_t (*)(const void*);
using WinGetDimFn        = int32_t (*)(void*);

// File-I/O GOT + rage::fiDeviceLocal vtable function types
using OpenFn             = int (*)(const char*, int, ...);
using Open2Fn            = int (*)(const char*, int);
using FopenFn            = FILE* (*)(const char*, const char*);
using FreopenFn          = FILE* (*)(const char*, const char*, FILE*);
using StatFn             = int (*)(const char*, struct stat*);
using AccessFn           = int (*)(const char*, int);
using OpendirFn          = DIR* (*)(const char*);
using FiDevOpenFn        = void* (*)(const void*, const char*, bool);
using FiDevGetFileSizeFn = uint64_t (*)(const void*, const char*);
using FiDevGetFileTimeFn = uint64_t (*)(const void*, const char*);
using FiDevFindBeginFn   = void* (*)(const void*, const char*, void*);
using FiDevGetAttrFn     = uint32_t (*)(const void*, const char*);
using StrGetMemAvailFn   = size_t (*)(void*);
using StrGetMemUsedFn    = size_t (*)(void*, int);
using StrDeleteLruFn     = bool (*)(void*, uint32_t, void*, bool);

static std::atomic<uintptr_t> g_gtavBase{0};
static std::atomic<bool> g_hooked{false};
static std::atomic<bool> g_touchHooked{false};
static std::atomic<bool> g_touchWinHooked{false};
static std::atomic<bool> g_gamepadHooked{false};
static std::atomic<bool> g_modsHooked{false};
static std::atomic<float> g_touchOffX{0.0f};
static std::atomic<float> g_touchOffY{0.0f};
static std::atomic<int32_t> g_touchWinW{0};
static std::atomic<int32_t> g_touchWinH{0};
static GtaThreadUpdateFn g_origUpdate = nullptr;
static MotionGetXYFn g_origMotionGetX = nullptr;
static MotionGetXYFn g_origMotionGetY = nullptr;
static MotionGetHistXYFn g_origMotionHistX = nullptr;
static MotionGetHistXYFn g_origMotionHistY = nullptr;
static WinGetDimFn g_origWinGetWidth = nullptr;
static WinGetDimFn g_origWinGetHeight = nullptr;
static InputGetEventFn g_origInputGetEvent = nullptr;
static MotionGetAxisFn g_origMotionGetAxis = nullptr;
static InputGetSourceFn g_fnInputGetSource = nullptr;
static InputGetTypeFn g_fnInputGetType = nullptr;
static InputFinishEventFn g_fnFinishEvent = nullptr;
static KeyGetIntFn g_fnKeyGetAction = nullptr;
static KeyGetIntFn g_fnKeyGetKeyCode = nullptr;
static KeyGetIntFn g_fnKeyGetRepeat = nullptr;
static MotionGetActionFn g_fnMotionGetAction = nullptr;
static pthread_mutex_t g_initMutex = PTHREAD_MUTEX_INITIALIZER;

// Cached JNI handles for zero-overhead native -> Java gamepad event delivery
static JavaVM* g_jvm = nullptr;
static jclass g_bridgeClass = nullptr;
static jmethodID g_midOnGamepadEvent = nullptr;

// ============================================================================
// Early Synchronous OpenIV mods/ Redirector
// Dual-layer: rage::fiDeviceLocal vtable (immune to libopeniv.so GOT overwrite)
//           + libgtav.so libc GOT hooks (with pre-indexed O(log N) zero-alloc
//             zero-syscall lookup across custom gameDir/mods + OpenIV mods/)
// ============================================================================

static OpenFn             g_origOpen           = nullptr;
static Open2Fn            g_origOpen2          = nullptr;
static FopenFn            g_origFopen          = nullptr;
static FreopenFn          g_origFreopen        = nullptr;
static StatFn             g_origStat           = nullptr;
static StatFn             g_origLstat          = nullptr;
static AccessFn           g_origAccess         = nullptr;
static OpendirFn          g_origOpendir        = nullptr;
static FiDevOpenFn        g_origFiDevOpen      = nullptr;
static FiDevGetFileSizeFn g_origFiDevFileSize  = nullptr;
static FiDevGetFileTimeFn g_origFiDevFileTime  = nullptr;
static FiDevFindBeginFn   g_origFiDevFindBegin = nullptr;
static FiDevGetAttrFn     g_origFiDevGetAttr   = nullptr;

static constexpr size_t MAX_MODS_DIRS       = 4 + 32; // OpenIV and per-package read-only overlays
static constexpr size_t MOD_INDEX_MAX_FILES = 16384;

static char   g_gameDir[512]              = {0};
static size_t g_gameDirLen                = 0;
static char   g_gameDirAlt[512]           = {0};
static size_t g_gameDirAltLen             = 0;
static char   g_gameDirReal[512]          = {0};
static size_t g_gameDirRealLen            = 0;
static char   g_modsDirs[MAX_MODS_DIRS][512] = {{0}};
static size_t g_modsDirCount              = 0;
static bool   g_modsDirComplete[MAX_MODS_DIRS] = {true, true, true, true};
static char   g_modsLogPrimary[512]       = {0};
static char   g_modsLogSecondary[512]     = {0};
static bool   g_modIndexComplete          = true;
static bool   g_hasBaseX64Dlc             = false;
static char   g_baseX64DlcDir[640]        = {0};
static size_t g_baseX64DlcDirLen          = 0;

// Compact 24-byte read-only index entry backed by a single flat NUL-terminated string arena
// (deduplicates shared absPath strings across all aliases -> ~70% less RAM & far better cache density).
struct ModIndexEntry {
    uint64_t hash;
    uint32_t relOff;
    uint32_t absOff;
    uint16_t relLen;
    uint16_t absLen;
};
// Populated once before any hook is installed, strictly read-only thereafter (0 locks on hot path)
static std::string                g_modArena;
static std::vector<ModIndexEntry> g_modFiles;
static std::vector<ModIndexEntry> g_modDirs;

static std::mutex g_modsLogMu;
static std::unordered_set<std::string> g_loggedRedirects;
static std::atomic<bool> g_modsLogFull{false};

static inline uint64_t fnv1a64(const char* s, size_t len) {
    uint64_t h = 14695981039346656037ULL;
    for (size_t i = 0; i < len; ++i) {
        h ^= static_cast<unsigned char>(s[i]);
        h *= 1099511628211ULL;
    }
    return h;
}

static inline bool rawFileExists(const char* p) {
    if (!p || !p[0]) return false;
    return syscall(SYS_faccessat, AT_FDCWD, p, F_OK, 0) == 0;
}

static inline bool rawDirExists(const char* p) {
    if (!p || !p[0]) return false;
    struct stat st {};
    return syscall(SYS_newfstatat, AT_FDCWD, p, &st, 0) == 0 && S_ISDIR(st.st_mode);
}

static constexpr off_t MODS_LOG_LIMIT_BYTES = 65536; // 64 KB — reset on next game launch

static const char* getAppPackageName() {
    static char s_pkg[128] = {0};
    if (s_pkg[0]) return s_pkg;
    int fd = static_cast<int>(syscall(SYS_openat, AT_FDCWD, "/proc/self/cmdline", O_RDONLY | O_CLOEXEC, 0));
    if (fd >= 0) {
        char buf[160] = {0};
        ssize_t n = read(fd, buf, sizeof(buf) - 1);
        close(fd);
        if (n > 0) {
            buf[n] = '\0';
            char* colon = std::strchr(buf, ':');
            if (colon) *colon = '\0';
            if (buf[0] && std::strchr(buf, '.') != nullptr) {
                std::snprintf(s_pkg, sizeof(s_pkg), "%s", buf);
                return s_pkg;
            }
        }
    }
    std::snprintf(s_pkg, sizeof(s_pkg), "com.d4trainer.gtav");
    return s_pkg;
}

static bool isOpenIvDisabled(const char* internalFilesDir, const char* extFilesDir) {
    const char* pkg = getAppPackageName();
    char extDirDefault[256];
    std::snprintf(extDirDefault, sizeof(extDirDefault), "/storage/emulated/0/Android/data/%s/files", pkg);
    char extDefault[300];
    std::snprintf(extDefault, sizeof(extDefault), "%s/openiv.disabled", extDirDefault);
    bool extDisabled = rawFileExists(extDefault);
    if (!extDisabled && extFilesDir && extFilesDir[0]) {
        char p[512];
        std::snprintf(p, sizeof(p), "%s/openiv.disabled", extFilesDir);
        if (rawFileExists(p)) extDisabled = true;
    }
    if (extDisabled) return true;

    char intDefault[256];
    std::snprintf(intDefault, sizeof(intDefault), "/data/user/0/%s/files/openiv.disabled", pkg);
    char intCustom[512];
    intCustom[0] = '\0';
    if (internalFilesDir && internalFilesDir[0]) {
        std::snprintf(intCustom, sizeof(intCustom), "%s/openiv.disabled", internalFilesDir);
    }

    // Only reconcile (unlink) internal openiv.disabled when external storage is actually mounted/available.
    // If external storage is unavailable/unmounted, preserve and honor any internal openiv.disabled marker!
    bool hasExtDir = (extFilesDir != nullptr)
        ? (extFilesDir[0] != '\0' && rawDirExists(extFilesDir))
        : rawDirExists(extDirDefault);
    if (!hasExtDir) {
        return rawFileExists(intDefault) || (intCustom[0] && rawFileExists(intCustom));
    }

    // Reconcile stale internal openiv.disabled when external storage is mounted and external marker is absent
    if (rawFileExists(intDefault)) {
        syscall(SYS_unlinkat, AT_FDCWD, intDefault, 0);
    }
    if (intCustom[0] && rawFileExists(intCustom)) {
        syscall(SYS_unlinkat, AT_FDCWD, intCustom, 0);
    }
    return false;
}

static void resetModsLogIfOverLimit(const char* logPath, bool ensureWorldReadable) {
    if (!logPath || !logPath[0]) return;
    struct stat st {};
    if (syscall(SYS_newfstatat, AT_FDCWD, logPath, &st, 0) == 0 && st.st_size >= MODS_LOG_LIMIT_BYTES) {
        int fd = static_cast<int>(syscall(SYS_openat, AT_FDCWD, logPath, O_WRONLY | O_CREAT | O_TRUNC, 0666));
        if (fd >= 0) {
            static const char kResetMsg[] = "[D4Ext-OpenIV] mods.log limit (64 KB) reached — reset on new launch\n";
            ssize_t ignored = write(fd, kResetMsg, sizeof(kResetMsg) - 1);
            (void)ignored;
            close(fd);
            if (ensureWorldReadable) {
                chmod(logPath, 0666);
            }
        }
    }
}

static void writeLineToLogPath(const char* logPath, const char* line, size_t len, bool ensureWorldReadable) {
    if (!logPath || !logPath[0] || !line || len == 0) return;
    int fd = static_cast<int>(syscall(SYS_openat, AT_FDCWD, logPath, O_WRONLY | O_CREAT | O_APPEND, 0666));
    if (fd >= 0) {
        ssize_t ignored = write(fd, line, len);
        (void)ignored;
        close(fd);
        if (ensureWorldReadable) {
            chmod(logPath, 0666);
        }
    }
}

// Lock-free "already logged" table: open-addressed array of atomic 64-bit path hashes (0 = empty).
// Inserts happen only under g_modsLogMu (max 256 entries); lookups are lock-free and allocation-free.
static constexpr size_t kModsSeenSlots = 1024;
static std::atomic<uint64_t> g_modsSeen[kModsSeenSlots];

static inline uint64_t modsPathHash(const char* s) {
    uint64_t h = 1469598103934665603ULL;
    if (s) {
        for (; *s; ++s) { h ^= static_cast<uint8_t>(*s); h *= 1099511628211ULL; }
    }
    return h ? h : 1ULL;
}

static void appendModsLog(const char* rel, const char* dst) {
    if (g_modsLogFull.load(std::memory_order_relaxed)) return;
    if (!g_modsLogPrimary[0] && !g_modsLogSecondary[0]) return;
    const uint64_t hsh = modsPathHash(rel);
    for (size_t i = 0, idx = static_cast<size_t>(hsh) & (kModsSeenSlots - 1); i < kModsSeenSlots;
         ++i, idx = (idx + 1) & (kModsSeenSlots - 1)) {
        uint64_t v = g_modsSeen[idx].load(std::memory_order_acquire);
        if (v == hsh) return;   // already logged: lock-free, zero-alloc exit
        if (v == 0) break;
    }
    std::lock_guard<std::mutex> lk(g_modsLogMu);
    if (g_loggedRedirects.size() >= 256) {
        g_modsLogFull.store(true, std::memory_order_relaxed);
        return;
    }
    std::string key(rel ? rel : "");
    if (!g_loggedRedirects.insert(key).second) return;
    for (size_t i = 0, idx = static_cast<size_t>(hsh) & (kModsSeenSlots - 1); i < kModsSeenSlots;
         ++i, idx = (idx + 1) & (kModsSeenSlots - 1)) {
        if (g_modsSeen[idx].load(std::memory_order_relaxed) == 0) {
            g_modsSeen[idx].store(hsh, std::memory_order_release);
            break;
        }
    }
    if (g_loggedRedirects.size() >= 256) {
        g_modsLogFull.store(true, std::memory_order_relaxed);
        // Reclaim temporary dedup set memory immediately; lock-free g_modsSeen handles dedup forever
        std::unordered_set<std::string>().swap(g_loggedRedirects);
    }

    char line[768];
    int n = std::snprintf(line, sizeof(line), "[D4Ext-OpenIV] REDIRECT: %s -> %s\n", rel, dst);
    if (n > 0) {
        if (n >= static_cast<int>(sizeof(line))) n = sizeof(line) - 1;
        writeLineToLogPath(g_modsLogPrimary, line, static_cast<size_t>(n), false);
        writeLineToLogPath(g_modsLogSecondary, line, static_cast<size_t>(n), false);
    }
}

static std::string toLowerCopy(const std::string& s) {
    std::string out = s;
    for (char& ch : out) {
        unsigned char c = static_cast<unsigned char>(ch);
        if (c >= 'A' && c <= 'Z') ch = static_cast<char>(c + ('a' - 'A'));
    }
    return out;
}

struct ModBuildVal {
    std::string absPath;
    time_t      mtime;
    size_t      dirIdx;
    bool        isAlias;
};

static void registerModKey(std::unordered_map<std::string, ModBuildVal>& tbl,
                           const std::string& keyLower,
                           const std::string& absPath,
                           time_t mtime,
                           size_t dirIdx,
                           bool isAlias) {
    if (keyLower.empty()) return;
    auto it = tbl.find(keyLower);
    if (it == tbl.end()) {
        tbl.emplace(keyLower, ModBuildVal{absPath, mtime, dirIdx, isAlias});
        return;
    }
    // Lower dirIdx (higher-priority active mods/ dir) always wins first;
    // within the same dirIdx, direct path beats alias, then newer mtime breaks ties.
    if (dirIdx < it->second.dirIdx) {
        it->second = ModBuildVal{absPath, mtime, dirIdx, isAlias};
    } else if (dirIdx == it->second.dirIdx) {
        if (it->second.isAlias && !isAlias) {
            it->second = ModBuildVal{absPath, mtime, dirIdx, false};
        } else if (it->second.isAlias == isAlias && mtime > it->second.mtime) {
            it->second = ModBuildVal{absPath, mtime, dirIdx, isAlias};
        }
    }
}

static void registerModPathAndAliasesCore(std::unordered_map<std::string, ModBuildVal>& tbl,
                                          const std::string& relLower,
                                          const std::string& absPath,
                                          time_t mtime,
                                          size_t dirIdx,
                                          bool forceAlias) {
    registerModKey(tbl, relLower, absPath, mtime, dirIdx, forceAlias);

    // Bidirectional Android <-> PC path aliasing so PC OpenIV mods work seamlessly on Android GTA V
    auto addAlias = [&](const std::string& alias) {
        if (alias != relLower) {
            registerModKey(tbl, alias, absPath, mtime, dirIdx, true);
        }
    };

    if (relLower == "update.rpf") {
        addAlias("update/update.rpf");
    } else if (relLower == "update2.rpf") {
        addAlias("update/update2.rpf");
    } else if (relLower == "update/update.rpf") {
        addAlias("update.rpf");
    } else if (relLower == "update/update2.rpf") {
        addAlias("update2.rpf");
    } else if (relLower.compare(0, 20, "update/x64/dlcpacks/") == 0) {
        std::string rest = relLower.substr(20);
        addAlias("update/android/dlcpacks/" + rest);
        addAlias("android/dlcpacks/" + rest);
        addAlias("x64/dlcpacks/" + rest);
        addAlias("dlcpacks/" + rest);
    } else if (relLower.compare(0, 24, "update/android/dlcpacks/") == 0) {
        std::string rest = relLower.substr(24);
        addAlias("update/x64/dlcpacks/" + rest);
        addAlias("x64/dlcpacks/" + rest);
        addAlias("android/dlcpacks/" + rest);
        addAlias("dlcpacks/" + rest);
    } else if (relLower.compare(0, 13, "x64/dlcpacks/") == 0) {
        std::string rest = relLower.substr(13);
        addAlias("update/android/dlcpacks/" + rest);
        addAlias("update/x64/dlcpacks/" + rest);
        addAlias("android/dlcpacks/" + rest);
        addAlias("dlcpacks/" + rest);
    } else if (relLower.compare(0, 17, "android/dlcpacks/") == 0) {
        std::string rest = relLower.substr(17);
        addAlias("update/android/dlcpacks/" + rest);
        addAlias("update/x64/dlcpacks/" + rest);
        addAlias("x64/dlcpacks/" + rest);
        addAlias("dlcpacks/" + rest);
    } else if (relLower.compare(0, 9, "dlcpacks/") == 0) {
        std::string rest = relLower.substr(9);
        addAlias("update/android/dlcpacks/" + rest);
        addAlias("update/x64/dlcpacks/" + rest);
        addAlias("android/dlcpacks/" + rest);
        addAlias("x64/dlcpacks/" + rest);
    } else if (relLower == "update/x64/dlcpacks") {
        addAlias("update/android/dlcpacks");
        addAlias("android/dlcpacks");
        addAlias("x64/dlcpacks");
        addAlias("dlcpacks");
    } else if (relLower == "update/android/dlcpacks") {
        addAlias("update/x64/dlcpacks");
        addAlias("x64/dlcpacks");
        addAlias("android/dlcpacks");
        addAlias("dlcpacks");
    } else if (relLower.compare(0, 11, "update/x64/") == 0) {
        addAlias("update/android/" + relLower.substr(11));
    } else if (relLower.compare(0, 15, "update/android/") == 0) {
        addAlias("update/x64/" + relLower.substr(15));
    } else if (relLower.compare(0, 4, "x64/") == 0) {
        addAlias("android/" + relLower.substr(4));
    } else if (relLower.compare(0, 8, "android/") == 0) {
        addAlias("x64/" + relLower.substr(8));
    } else if (relLower.size() == 8 && relLower.compare(0, 3, "x64") == 0 &&
               relLower[3] >= 'a' && relLower[3] <= 'z' && relLower.compare(4, 4, ".rpf") == 0) {
        std::string a = "android";
        a.push_back(relLower[3]);
        a += ".rpf";
        addAlias(a);
    } else if (relLower.size() == 12 && relLower.compare(0, 7, "android") == 0 &&
               relLower[7] >= 'a' && relLower[7] <= 'z' && relLower.compare(8, 4, ".rpf") == 0) {
        std::string a = "x64";
        a.push_back(relLower[7]);
        a += ".rpf";
        addAlias(a);
    } else {
        // Also alias 1-level mods/<pack>/dlc.rpf -> update/android/dlcpacks/<pack>/dlc.rpf
        // (matches WeaponAddOnScanner / CarAddOnScanner 1-level mods/ scan root).
        size_t sl = relLower.find('/');
        if (sl != std::string::npos && sl > 0 && relLower.find('/', sl + 1) == std::string::npos &&
            relLower.compare(sl + 1, std::string::npos, "dlc.rpf") == 0) {
            std::string pack = relLower.substr(0, sl);
            if (pack != "update" && pack != "x64" && pack != "android" && pack != "common" &&
                pack != "data" && pack != "dlcpacks" && pack != "mods" && pack != "game") {
                addAlias("update/android/dlcpacks/" + relLower);
                addAlias("update/x64/dlcpacks/" + relLower);
                addAlias("android/dlcpacks/" + relLower);
                addAlias("x64/dlcpacks/" + relLower);
                addAlias("dlcpacks/" + relLower);
            }
        }
    }
}

static void registerModPathAndAliases(std::unordered_map<std::string, ModBuildVal>& tbl,
                                      const std::string& relLower,
                                      const std::string& absPath,
                                      time_t mtime,
                                      size_t dirIdx) {
    registerModPathAndAliasesCore(tbl, relLower, absPath, mtime, dirIdx, false);
    // Handle common user extraction mistake: mods/game/... or mods/mods/...
    if (relLower.size() > 5 && relLower.compare(0, 5, "game/") == 0) {
        registerModPathAndAliasesCore(tbl, relLower.substr(5), absPath, mtime, dirIdx, true);
    } else if (relLower.size() > 5 && relLower.compare(0, 5, "mods/") == 0) {
        registerModPathAndAliasesCore(tbl, relLower.substr(5), absPath, mtime, dirIdx, true);
    }
}

static bool endsWithIgnoreCase(const char* s, const char* suffix) {
    if (!s || !suffix) return false;
    size_t sl = std::strlen(s);
    size_t sufl = std::strlen(suffix);
    if (sl < sufl) return false;
    return strcasecmp(s + sl - sufl, suffix) == 0;
}

static inline bool rawFileReadable(const char* p) {
    if (!p || !p[0]) return false;
    int fd = static_cast<int>(syscall(SYS_openat, AT_FDCWD, p, O_RDONLY | O_CLOEXEC, 0));
    if (fd >= 0) {
        close(fd);
        return true;
    }
    return false;
}

static inline uint32_t readLeU32(const uint8_t* p) {
    return static_cast<uint32_t>(p[0])
         | (static_cast<uint32_t>(p[1]) << 8)
         | (static_cast<uint32_t>(p[2]) << 16)
         | (static_cast<uint32_t>(p[3]) << 24);
}

static const char* stripModRelPrefix(const char* relLower) noexcept {
    if (!relLower) return nullptr;
    while (true) {
        if (std::strncmp(relLower, "game/", 5) == 0) {
            relLower += 5;
        } else if (std::strncmp(relLower, "mods/", 5) == 0) {
            relLower += 5;
        } else {
            break;
        }
    }
    return relLower;
}

static bool readStockRpf7EntryCount(const char* relLower, uint32_t& outEntries) {
    outEntries = 0;
    relLower = stripModRelPrefix(relLower);
    if (!g_gameDir[0] || !relLower) return false;
    const char* cand1 = nullptr;
    const char* cand2 = nullptr;
    if (std::strcmp(relLower, "update/update.rpf") == 0 || std::strcmp(relLower, "update.rpf") == 0) {
        cand1 = "update/update.rpf";
        cand2 = "update.rpf";
    } else if (std::strcmp(relLower, "update/update2.rpf") == 0 || std::strcmp(relLower, "update2.rpf") == 0) {
        cand1 = "update/update2.rpf";
        cand2 = "update2.rpf";
    } else {
        return false;
    }
    const char* cands[2] = { cand1, cand2 };
    for (int i = 0; i < 2; ++i) {
        char p[640];
        int n = std::snprintf(p, sizeof(p), "%s/%s", g_gameDir, cands[i]);
        if (n <= 0 || static_cast<size_t>(n) >= sizeof(p)) continue;
        int fd = static_cast<int>(syscall(SYS_openat, AT_FDCWD, p, O_RDONLY | O_CLOEXEC, 0));
        if (fd < 0) continue;
        uint8_t hdr[16];
        ssize_t r = pread(fd, hdr, sizeof(hdr), 0);
        close(fd);
        if (r == 16 && readLeU32(hdr) == 0x52504637U) {
            outEntries = readLeU32(hdr + 4);
            return outEntries > 0;
        }
    }
    return false;
}

enum class RpfValidateStatus : uint8_t {
    Ok         = 0,
    Unreadable = 1,
    Invalid    = 2,
};

// Bounded plaintext RPF7 name-table probe mirroring GameVersionDetector.probeUnencryptedUpdateRpfNames:
// checks for genuine 1.73.0-exclusive post-1.61 Rockstar DLC markers (hits >= 2) using a 16 KB stack buffer
// (<64 KB, 0 heap allocs, max 512 KB scanned) so heavy 1.61.1 modded update.rpfs (NVE/RVO/QuantV) are
// never falsely rejected solely for having >= 0x5e2 entries.
__attribute__((noinline))
static bool probePlainRpf7Has173Markers(int fd, uint64_t namesOff, uint32_t namesLen, uint32_t& outHitCount) {
    outHitCount = 0;
    if (namesLen == 0) return false;
    constexpr size_t   kChunk        = 16384; // 16 KB read chunk (<64 KB buffer, 0 heap allocs)
    constexpr size_t   kOverlap      = 16;    // longest marker is "patch2025_02" (12 bytes)
    constexpr uint64_t kMaxScanBytes = 512ULL * 1024ULL;
    const uint64_t totalScan = (static_cast<uint64_t>(namesLen) < kMaxScanBytes)
                                   ? static_cast<uint64_t>(namesLen)
                                   : kMaxScanBytes;

    static constexpr const char* k173Pairs[6][2] = {
        { "mp2023_01", "patch2023_01" },
        { "mp2023_02", "patch2023_02" },
        { "mp2024_01", "patch2024_01" },
        { "mp2024_02", "patch2024_02" },
        { "mp2025_01", "patch2025_01" },
        { "mp2025_02", "patch2025_02" },
    };

    char buf[kOverlap + kChunk + 1];
    size_t carry = 0;
    uint64_t pos = 0;
    uint32_t hitMask = 0;

    while (pos < totalScan) {
        size_t want = static_cast<size_t>(std::min<uint64_t>(kChunk, totalScan - pos));
        ssize_t got = pread(fd, buf + carry, want, static_cast<off_t>(namesOff + pos));
        if (got <= 0) break;
        size_t gotU = static_cast<size_t>(got);
        for (size_t i = 0; i < gotU; ++i) {
            unsigned char c = static_cast<unsigned char>(buf[carry + i]);
            if (c == 0) {
                buf[carry + i] = '\n'; // keep NUL-separated names searchable without stopping strstr
            } else if (c >= 'A' && c <= 'Z') {
                buf[carry + i] = static_cast<char>(c + ('a' - 'A'));
            }
        }
        size_t span = carry + gotU;
        buf[span] = '\0';

        for (uint32_t k = 0; k < 6; ++k) {
            if (hitMask & (1U << k)) continue;
            if (std::strstr(buf, k173Pairs[k][0]) != nullptr ||
                std::strstr(buf, k173Pairs[k][1]) != nullptr) {
                hitMask |= (1U << k);
                ++outHitCount;
                if (outHitCount >= 2) {
                    return true;
                }
            }
        }

        pos += gotU;
        if (span > kOverlap) {
            std::memmove(buf, buf + (span - kOverlap), kOverlap);
            carry = kOverlap;
        } else {
            carry = span;
        }
    }
    return outHitCount >= 2;
}

// Fast boot-time RPF7 readability + integrity + version compatibility check for mod archives.
// Fuses rawFileReadable into the single openat syscall so each .rpf is opened only once.
// Prevents truncated/corrupt/wrong-version .rpf files in mods/ from causing fatal
// pgStreamer 'Short read on %s' SIGSEGV crashes during game loading.
static RpfValidateStatus validateModRpf7File(const char* absPath,
                                             const char* relLower,
                                             uint64_t fileSize,
                                             std::string& reasonOut) {
    if (!absPath || !absPath[0]) {
        reasonOut = "unreadable";
        return RpfValidateStatus::Unreadable;
    }
    int fd = static_cast<int>(syscall(SYS_openat, AT_FDCWD, absPath, O_RDONLY | O_CLOEXEC, 0));
    if (fd < 0) {
        reasonOut = "unreadable";
        return RpfValidateStatus::Unreadable;
    }
    if (fileSize < 512ULL) {
        close(fd);
        reasonOut = (fileSize == 0ULL) ? "0-byte" : "truncated (<512B)";
        return RpfValidateStatus::Invalid;
    }
    uint8_t hdr[16];
    ssize_t hr = pread(fd, hdr, sizeof(hdr), 0);
    if (hr != 16) {
        close(fd);
        reasonOut = "short header";
        return RpfValidateStatus::Invalid;
    }
    uint32_t magic      = readLeU32(hdr + 0);
    uint32_t entryCount = readLeU32(hdr + 4);
    uint32_t namesLen   = readLeU32(hdr + 8);
    uint32_t enc        = readLeU32(hdr + 12);
    if (magic != 0x52504637U) {
        close(fd);
        reasonOut = "bad RPF7 magic";
        return RpfValidateStatus::Invalid;
    }
    if (entryCount == 0 || entryCount > 300000U || namesLen > 32U * 1024U * 1024U) {
        close(fd);
        reasonOut = "invalid RPF7 counts";
        return RpfValidateStatus::Invalid;
    }
    uint64_t tableBytes = static_cast<uint64_t>(entryCount) * 16ULL;
    uint64_t headerEnd  = 16ULL + tableBytes + static_cast<uint64_t>(namesLen);
    if (headerEnd > fileSize) {
        close(fd);
        reasonOut = "truncated RPF7 header/table";
        return RpfValidateStatus::Invalid;
    }

    // IMPORTANT: 0x0FFFFFF9 is ENC_AES (AES-256-ECB encrypted TOC) — never parse encrypted bytes as plaintext!
    bool isPlainTable = (enc == 0x4E45504FU || enc == 0x00000000U || enc == 0x0FFFFFFFU);

    // Reject cross-version core update archives (e.g. 1.61.1 mods/update.rpf on 1.73.0 engine or vice versa)
    const char* canonRel = stripModRelPrefix(relLower);
    if (canonRel) {
        bool isUpd  = (std::strcmp(canonRel, "update/update.rpf") == 0 || std::strcmp(canonRel, "update.rpf") == 0);
        bool isUpd2 = (std::strcmp(canonRel, "update/update2.rpf") == 0 || std::strcmp(canonRel, "update2.rpf") == 0);
        if (isUpd || isUpd2) {
            uint32_t threshold = isUpd ? 0x5e2U : 0x479U;
            if (isBuild173() && entryCount < threshold) {
                uint32_t stockEnt = 0;
                bool hasStock = readStockRpf7EntryCount(canonRel, stockEnt);
                if (!hasStock || stockEnt >= threshold) {
                    close(fd);
                    char msg[96];
                    std::snprintf(msg, sizeof(msg), "1.61.1 archive on 1.73.0 (entries=%u<%u)", entryCount, threshold);
                    reasonOut = msg;
                    return RpfValidateStatus::Invalid;
                }
            }
            if (isBuild161() && entryCount >= threshold) {
                if (isUpd) {
                    // Never reject a modded 1.61.1 update.rpf (NVE/RVO/QuantV) solely on high entryCount:
                    // only reject if the plaintext RPF7 name table contains genuine 1.73.0-exclusive DLC markers.
                    uint32_t markerHits = 0;
                    if (isPlainTable && probePlainRpf7Has173Markers(fd, 16ULL + tableBytes, namesLen, markerHits)) {
                        close(fd);
                        char msg[112];
                        std::snprintf(msg, sizeof(msg),
                                      "1.73.0 archive on 1.61.1 (entries=%u, 173markers=%u)",
                                      entryCount, markerHits);
                        reasonOut = msg;
                        return RpfValidateStatus::Invalid;
                    }
                } else {
                    uint32_t stockEnt = 0;
                    bool hasStock = readStockRpf7EntryCount(canonRel, stockEnt);
                    if (hasStock && stockEnt < threshold) {
                        close(fd);
                        char msg[96];
                        std::snprintf(msg, sizeof(msg), "1.73.0 archive on 1.61.1 (entries=%u>=%u)", entryCount, threshold);
                        reasonOut = msg;
                        return RpfValidateStatus::Invalid;
                    }
                }
            }
        }
    }

    // For unencrypted RPF7 headers (OPEN / NONE — covers 100% of OpenIV & ModsRpf7 patched archives),
    // verify every entry's byte span lies strictly within fileSize so pgStreamer can never hit short-read EOF!
    if (isPlainTable) {
        constexpr size_t kChunkEntries = 2048; // 32 KB stack buffer, 0 heap allocs
        uint8_t buf[kChunkEntries * 16];
        uint32_t idx = 0;
        while (idx < entryCount) {
            uint32_t batch = entryCount - idx;
            if (batch > kChunkEntries) batch = kChunkEntries;
            size_t want = static_cast<size_t>(batch) * 16U;
            off_t off = static_cast<off_t>(16ULL + static_cast<uint64_t>(idx) * 16ULL);
            ssize_t got = pread(fd, buf, want, off);
            if (got != static_cast<ssize_t>(want)) {
                close(fd);
                reasonOut = "short read on RPF7 entry table";
                return RpfValidateStatus::Invalid;
            }
            for (uint32_t j = 0; j < batch; ++j) {
                const uint8_t* e = buf + static_cast<size_t>(j) * 16U;
                uint32_t w0 = readLeU32(e + 0);
                uint32_t w1 = readLeU32(e + 4);
                uint32_t w2 = readLeU32(e + 8);
                uint32_t w3 = readLeU32(e + 12);
                if (w1 == 0x7FFFFF00U) {
                    // Directory entry: child index + count must fit within entryCount
                    if (static_cast<uint64_t>(w2) + static_cast<uint64_t>(w3) > static_cast<uint64_t>(entryCount)) {
                        close(fd);
                        reasonOut = "corrupt RPF7 directory range";
                        return RpfValidateStatus::Invalid;
                    }
                    continue;
                }
                uint32_t size24 = ((w0 >> 16) & 0xFFFFU) | ((w1 & 0xFFU) << 16);
                uint64_t offBytes = static_cast<uint64_t>((w1 >> 8) & 0x7FFFFFU) * 512ULL;
                bool isRes = (w1 & 0x80000000U) != 0U;
                uint64_t onDiskSize = 0ULL;
                if (isRes) {
                    if (size24 == 0x00FFFFFFU) {
                        if (offBytes + 16ULL > fileSize) {
                            close(fd);
                            reasonOut = "truncated extended RSC7 entry";
                            return RpfValidateStatus::Invalid;
                        }
                        uint8_t eh[16];
                        if (pread(fd, eh, 16, static_cast<off_t>(offBytes)) != 16) {
                            close(fd);
                            reasonOut = "short read on extended RSC7";
                            return RpfValidateStatus::Invalid;
                        }
                        // Guard against raw "RSC7" magic header on >=16 MB uncompressed resources
                        // (reading 'C'=0x43 from eh[2] as MSB would yield a bogus >1 GB span).
                        if (!(eh[0] == 'R' && eh[1] == 'S' && eh[2] == 'C' && eh[3] == '7')) {
                            onDiskSize = static_cast<uint64_t>(eh[7])
                                       | (static_cast<uint64_t>(eh[14]) << 8)
                                       | (static_cast<uint64_t>(eh[5]) << 16)
                                       | (static_cast<uint64_t>(eh[2]) << 24);
                        } else {
                            onDiskSize = 16ULL;
                        }
                    } else {
                        onDiskSize = static_cast<uint64_t>(size24);
                    }
                } else {
                    onDiskSize = (size24 != 0U) ? static_cast<uint64_t>(size24) : static_cast<uint64_t>(w2);
                }
                if (onDiskSize > 0ULL && (offBytes > fileSize || onDiskSize > (fileSize - offBytes))) {
                    close(fd);
                    char msg[128];
                    std::snprintf(msg, sizeof(msg),
                                  "truncated RPF7 entry #%u (off=0x%llx+len=0x%llx > file=0x%llx)",
                                  idx + j,
                                  static_cast<unsigned long long>(offBytes),
                                  static_cast<unsigned long long>(onDiskSize),
                                  static_cast<unsigned long long>(fileSize));
                    reasonOut = msg;
                    return RpfValidateStatus::Invalid;
                }
            }
            idx += batch;
        }
    }
    close(fd);
    return RpfValidateStatus::Ok;
}

static bool isZeroByteCriticalAsset(const char* name) {
    return endsWithIgnoreCase(name, ".rpf") || endsWithIgnoreCase(name, ".awc") ||
           endsWithIgnoreCase(name, ".gxt2") || endsWithIgnoreCase(name, ".yft") ||
           endsWithIgnoreCase(name, ".ydr") || endsWithIgnoreCase(name, ".ytd") ||
           endsWithIgnoreCase(name, ".ydd") || endsWithIgnoreCase(name, ".ybn") ||
           endsWithIgnoreCase(name, ".ymap") || endsWithIgnoreCase(name, ".ytyp") ||
           endsWithIgnoreCase(name, ".ymt") || endsWithIgnoreCase(name, ".ycd") ||
           endsWithIgnoreCase(name, ".ypt");
}

static void scanModsDirRecursive(const std::string& absDir,
                                 const std::string& relPrefix,
                                 int depth,
                                 size_t dirIdx,
                                 size_t& fileCount,
                                 size_t& unreadableCount,
                                 std::string& unreadableSample,
                                 size_t& corruptCount,
                                 std::string& corruptSample,
                                 std::unordered_map<std::string, ModBuildVal>& fileMap,
                                 std::unordered_map<std::string, ModBuildVal>& dirMap) {
    if (depth > 16) return;
    DIR* dp = opendir(absDir.c_str());
    if (!dp) {
        // Directory exists but opendir failed (e.g. traverse-only EACCES on Android FUSE):
        // mark only this mods dir incomplete so tryModCandidateSlow skips fully indexed roots!
        g_modIndexComplete = false;
        if (dirIdx < MAX_MODS_DIRS) g_modsDirComplete[dirIdx] = false;
        return;
    }
    struct dirent* de = nullptr;
    while ((de = readdir(dp)) != nullptr) {
        const char* name = de->d_name;
        if (!name || name[0] == '\0' || name[0] == '.') continue;
        if (endsWithIgnoreCase(name, ".d4tmp") || endsWithIgnoreCase(name, ".orig")) continue;

        std::string childAbs = absDir + "/" + name;
        std::string childRel = relPrefix.empty() ? std::string(name) : (relPrefix + "/" + name);
        struct stat st {};
        // Direct stat syscall (follows symlinks and is 100% immune to LD_PRELOAD lstat hooks)
        if (syscall(SYS_newfstatat, AT_FDCWD, childAbs.c_str(), &st, 0) != 0) continue;

        if (S_ISDIR(st.st_mode)) {
            std::string relLower = toLowerCopy(childRel);
            registerModPathAndAliases(dirMap, relLower, childAbs, st.st_mtime, dirIdx);
            scanModsDirRecursive(childAbs, childRel, depth + 1, dirIdx, fileCount, unreadableCount, unreadableSample, corruptCount, corruptSample, fileMap, dirMap);
        } else if (S_ISREG(st.st_mode)) {
            if (fileCount >= MOD_INDEX_MAX_FILES) {
                g_modIndexComplete = false;
                if (dirIdx < MAX_MODS_DIRS) g_modsDirComplete[dirIdx] = false;
                continue;
            }
            std::string relLower;
            if (endsWithIgnoreCase(name, ".rpf")) {
                // Single fused openat: validateModRpf7File checks readability + RPF7 integrity in one open
                relLower = toLowerCopy(childRel);
                std::string badReason;
                const uint64_t fsz = (st.st_size > 0) ? static_cast<uint64_t>(st.st_size) : 0ULL;
                RpfValidateStatus stRpf = validateModRpf7File(childAbs.c_str(), relLower.c_str(), fsz, badReason);
                if (stRpf == RpfValidateStatus::Unreadable) {
                    // CRITICAL: Never index an unreadable (EACCES) mod file! Redirecting RPF opens to
                    // an EACCES file would prevent GTA V from mounting update2.rpf/update.rpf and crash.
                    ++unreadableCount;
                    if (unreadableSample.empty()) unreadableSample = childAbs;
                    continue;
                }
                if (stRpf != RpfValidateStatus::Ok) {
                    ++corruptCount;
                    if (corruptSample.empty()) corruptSample = childRel + " (" + badReason + ")";
                    LOGE("OpenIV SKIPPED invalid/truncated mod RPF: %s -> %s", childAbs.c_str(), badReason.c_str());
                    continue;
                }
            } else {
                if (!rawFileReadable(childAbs.c_str())) {
                    // CRITICAL: Never index an unreadable (EACCES) mod file!
                    ++unreadableCount;
                    if (unreadableSample.empty()) unreadableSample = childAbs;
                    continue;
                }
                if (st.st_size <= 0 && isZeroByteCriticalAsset(name)) {
                    ++corruptCount;
                    if (corruptSample.empty()) corruptSample = childRel + " (0-byte)";
                    LOGE("OpenIV SKIPPED 0-byte mod asset: %s", childAbs.c_str());
                    continue;
                }
                relLower = toLowerCopy(childRel);
            }
            ++fileCount;
            registerModPathAndAliases(fileMap, relLower, childAbs, st.st_mtime, dirIdx);
        }
    }
    closedir(dp);
}

struct ArenaSpan {
    uint32_t off;
    uint16_t len;
};

static void finalizeModIndexVec(std::unordered_map<std::string, ModBuildVal>& src,
                                std::vector<ModIndexEntry>& dst,
                                std::unordered_map<std::string, ArenaSpan>& absPool) {
    dst.clear();
    dst.reserve(src.size());
    for (const auto& kv : src) {
        if (kv.first.size() > 65535u || kv.second.absPath.size() > 65535u) continue;
        if (g_modArena.size() + kv.first.size() + kv.second.absPath.size() + 2u > 0x7FFFFFFFu) continue;
        uint32_t relOff = static_cast<uint32_t>(g_modArena.size());
        uint16_t relLen = static_cast<uint16_t>(kv.first.size());
        g_modArena.append(kv.first.data(), relLen);
        g_modArena.push_back('\0');

        ArenaSpan absSpan{};
        auto ait = absPool.find(kv.second.absPath);
        if (ait != absPool.end()) {
            absSpan = ait->second;
        } else {
            absSpan.off = static_cast<uint32_t>(g_modArena.size());
            absSpan.len = static_cast<uint16_t>(kv.second.absPath.size());
            g_modArena.append(kv.second.absPath.data(), absSpan.len);
            g_modArena.push_back('\0');
            absPool.emplace(kv.second.absPath, absSpan);
        }

        dst.push_back(ModIndexEntry{
            fnv1a64(kv.first.data(), relLen),
            relOff,
            absSpan.off,
            relLen,
            absSpan.len
        });
    }
    // Release build-time hash table immediately to avoid doubling startup peak RAM
    std::unordered_map<std::string, ModBuildVal>().swap(src);
    std::sort(dst.begin(), dst.end(), [](const ModIndexEntry& a, const ModIndexEntry& b) {
        if (a.hash != b.hash) return a.hash < b.hash;
        if (a.relLen != b.relLen) return a.relLen < b.relLen;
        return std::memcmp(g_modArena.data() + a.relOff, g_modArena.data() + b.relOff, a.relLen) < 0;
    });
    dst.shrink_to_fit();
}

static const ModIndexEntry* lookupModIndex(const std::vector<ModIndexEntry>& vec,
                                           uint64_t h,
                                           const char* relLower,
                                           size_t relLen) {
    const char* arena = g_modArena.data();
    size_t lo = 0, hi = vec.size();
    while (lo < hi) {
        size_t mid = lo + ((hi - lo) >> 1);
        if (vec[mid].hash < h) lo = mid + 1;
        else hi = mid;
    }
    while (lo < vec.size() && vec[lo].hash == h) {
        if (vec[lo].relLen == relLen &&
            std::memcmp(arena + vec[lo].relOff, relLower, relLen) == 0) {
            return &vec[lo];
        }
        ++lo;
    }
    return nullptr;
}

// Bounded 256-entry (64-set x 4-way LRU) RPF7 validation cache for tryModCandidateSlow:
// avoids re-opening and re-validating full RPF7 TOCs on repeated stat/access/open calls
// when g_modIndexComplete == false (>4096 mod files or EACCES opendir).
struct SlowRpfCacheSlot {
    uint64_t    pathHash  = 0;
    uint64_t    fileSize  = 0;
    time_t      mtime     = 0;
    long        mtimeNsec = 0;
    uint64_t    lastUse   = 0;
    std::string path;
    bool        valid     = false;
    bool        used      = false;
};
static constexpr size_t SLOW_RPF_CACHE_SETS = 64;
static constexpr size_t SLOW_RPF_CACHE_WAYS = 4;
static constexpr size_t SLOW_RPF_CACHE_CAP  = SLOW_RPF_CACHE_SETS * SLOW_RPF_CACHE_WAYS; // 256
static std::mutex       g_slowRpfCacheMu;
static SlowRpfCacheSlot g_slowRpfCache[SLOW_RPF_CACHE_CAP];
static uint64_t         g_slowRpfCacheClock = 0;

// Bounded 512-slot (64-set x 8-way LRU, zero heap allocations) negative-lookup cache for
// tryModCandidateSlow: caches ONLY confirmed ENOENT/ENOTDIR misses across incomplete mods/ roots
// with a 30s TTL (NEVER caches EACCES/EPERM/EIO permission or I/O failures).
struct SlowMissSlot {
    uint64_t h1       = 0;
    uint64_t h2       = 0;
    int64_t  expireMs = 0;
    uint64_t lastUse  = 0;
    uint16_t relLen   = 0;
    bool     used     = false;
};
static constexpr size_t  SLOW_MISS_SETS   = 64;
static constexpr size_t  SLOW_MISS_WAYS   = 8;
static constexpr size_t  SLOW_MISS_CAP    = SLOW_MISS_SETS * SLOW_MISS_WAYS; // 512
static constexpr int64_t SLOW_MISS_TTL_MS = 30000;
static std::mutex        g_slowMissMu;
static SlowMissSlot      g_slowMissCache[SLOW_MISS_CAP];
static uint64_t          g_slowMissClock  = 0;

static inline uint64_t fnv1a64Alt(const char* s, size_t len) {
    uint64_t h = 0x9E3779B97F4A7C15ULL ^ (static_cast<uint64_t>(len) * 0xBF58476D1CE4E5B9ULL);
    for (size_t i = 0; i < len; ++i) {
        h ^= static_cast<unsigned char>(s[i]);
        h *= 0x94D049BB133111EBULL;
        h ^= (h >> 31);
    }
    return h;
}

static inline int64_t modCacheNowMs() {
    return std::chrono::duration_cast<std::chrono::milliseconds>(
        std::chrono::steady_clock::now().time_since_epoch()).count();
}

static void resetSlowRpfCache() {
    {
        std::lock_guard<std::mutex> lk(g_slowRpfCacheMu);
        for (size_t i = 0; i < SLOW_RPF_CACHE_CAP; ++i) {
            g_slowRpfCache[i].used = false;
            g_slowRpfCache[i].path.clear();
        }
        g_slowRpfCacheClock = 0;
    }
    {
        std::lock_guard<std::mutex> lk(g_slowMissMu);
        for (size_t i = 0; i < SLOW_MISS_CAP; ++i) {
            g_slowMissCache[i].used = false;
        }
        g_slowMissClock = 0;
    }
}

static bool lookupSlowMissCache(uint64_t h1, uint64_t h2, size_t relLen, int64_t nowMs) {
    const size_t base = static_cast<size_t>(h1 & (SLOW_MISS_SETS - 1)) * SLOW_MISS_WAYS;
    std::lock_guard<std::mutex> lk(g_slowMissMu);
    for (size_t w = 0; w < SLOW_MISS_WAYS; ++w) {
        SlowMissSlot& s = g_slowMissCache[base + w];
        if (s.used && s.h1 == h1 && s.h2 == h2 && s.relLen == relLen) {
            if (nowMs < s.expireMs) {
                s.lastUse = ++g_slowMissClock;
                return true;
            }
            s.used = false;
            return false;
        }
    }
    return false;
}

static void storeSlowMissCache(uint64_t h1, uint64_t h2, size_t relLen, int64_t nowMs) {
    if (relLen > 65535u) return;
    const size_t base = static_cast<size_t>(h1 & (SLOW_MISS_SETS - 1)) * SLOW_MISS_WAYS;
    std::lock_guard<std::mutex> lk(g_slowMissMu);
    size_t freeSlot = SLOW_MISS_CAP;
    size_t victim = base;
    uint64_t oldest = ~0ULL;
    for (size_t w = 0; w < SLOW_MISS_WAYS; ++w) {
        SlowMissSlot& s = g_slowMissCache[base + w];
        if (s.used && s.h1 == h1 && s.h2 == h2 && s.relLen == relLen) {
            s.expireMs = nowMs + SLOW_MISS_TTL_MS;
            s.lastUse  = ++g_slowMissClock;
            return;
        }
        if (!s.used || nowMs >= s.expireMs) {
            if (freeSlot == SLOW_MISS_CAP) freeSlot = base + w;
        } else if (s.lastUse < oldest) {
            oldest = s.lastUse;
            victim = base + w;
        }
    }
    SlowMissSlot& dst = g_slowMissCache[(freeSlot != SLOW_MISS_CAP) ? freeSlot : victim];
    dst.h1       = h1;
    dst.h2       = h2;
    dst.relLen   = static_cast<uint16_t>(relLen);
    dst.expireMs = nowMs + SLOW_MISS_TTL_MS;
    dst.lastUse  = ++g_slowMissClock;
    dst.used     = true;
}

static bool lookupSlowRpfCache(const char* path,
                               size_t pathLen,
                               uint64_t fileSize,
                               time_t mtime,
                               long mtimeNsec,
                               bool& outValid) {
    const uint64_t h = fnv1a64(path, pathLen);
    const size_t base = static_cast<size_t>(h & (SLOW_RPF_CACHE_SETS - 1)) * SLOW_RPF_CACHE_WAYS;
    std::lock_guard<std::mutex> lk(g_slowRpfCacheMu);
    for (size_t w = 0; w < SLOW_RPF_CACHE_WAYS; ++w) {
        SlowRpfCacheSlot& s = g_slowRpfCache[base + w];
        if (s.used && s.pathHash == h &&
            s.fileSize == fileSize && s.mtime == mtime && s.mtimeNsec == mtimeNsec &&
            s.path.size() == pathLen &&
            std::memcmp(s.path.data(), path, pathLen) == 0) {
            s.lastUse = ++g_slowRpfCacheClock;
            outValid = s.valid;
            return true;
        }
    }
    return false;
}

static void storeSlowRpfCache(const char* path,
                              size_t pathLen,
                              uint64_t fileSize,
                              time_t mtime,
                              long mtimeNsec,
                              bool valid) {
    const uint64_t h = fnv1a64(path, pathLen);
    const size_t base = static_cast<size_t>(h & (SLOW_RPF_CACHE_SETS - 1)) * SLOW_RPF_CACHE_WAYS;
    std::lock_guard<std::mutex> lk(g_slowRpfCacheMu);
    size_t freeSlot = SLOW_RPF_CACHE_CAP;
    size_t victim = base;
    uint64_t oldest = ~0ULL;
    for (size_t w = 0; w < SLOW_RPF_CACHE_WAYS; ++w) {
        SlowRpfCacheSlot& s = g_slowRpfCache[base + w];
        if (s.used && s.pathHash == h && s.path.size() == pathLen &&
            std::memcmp(s.path.data(), path, pathLen) == 0) {
            s.fileSize  = fileSize;
            s.mtime     = mtime;
            s.mtimeNsec = mtimeNsec;
            s.valid     = valid;
            s.lastUse   = ++g_slowRpfCacheClock;
            return;
        }
        if (!s.used) {
            if (freeSlot == SLOW_RPF_CACHE_CAP) freeSlot = base + w;
        } else if (s.lastUse < oldest) {
            oldest = s.lastUse;
            victim = base + w;
        }
    }
    SlowRpfCacheSlot& dst = g_slowRpfCache[(freeSlot != SLOW_RPF_CACHE_CAP) ? freeSlot : victim];
    dst.pathHash  = h;
    dst.fileSize  = fileSize;
    dst.mtime     = mtime;
    dst.mtimeNsec = mtimeNsec;
    dst.lastUse   = ++g_slowRpfCacheClock;
    dst.path.assign(path, pathLen);
    dst.valid     = valid;
    dst.used      = true;
}

static bool tryModCandidateSlow(const char* rel, char* outBuf, size_t outCap,
                                bool& outIsDir, bool& outSawPermOrIoErr) {
    outIsDir = false;
    if (!rel || !rel[0] || g_modsDirCount == 0) return false;
    auto probe = [&](const char* md, const char* prefix, const char* tail) -> bool {
        int n = prefix ? std::snprintf(outBuf, outCap, "%s/%s%s", md, prefix, tail)
                       : std::snprintf(outBuf, outCap, "%s/%s", md, tail);
        if (n <= 0 || static_cast<size_t>(n) >= outCap) return false;
        struct stat st {};
        if (syscall(SYS_newfstatat, AT_FDCWD, outBuf, &st, 0) != 0) {
            int err = errno;
            if (err != ENOENT && err != ENOTDIR) {
                outSawPermOrIoErr = true;
            }
            return false;
        }
        if (S_ISREG(st.st_mode)) {
            if (endsWithIgnoreCase(outBuf, ".rpf")) {
                const uint64_t fsz = (st.st_size > 0) ? static_cast<uint64_t>(st.st_size) : 0ULL;
                const size_t pathLen = static_cast<size_t>(n);
                bool cachedValid = false;
                if (lookupSlowRpfCache(outBuf, pathLen, fsz, st.st_mtime, st.st_mtim.tv_nsec, cachedValid)) {
                    return cachedValid;
                }
                std::string badReason;
                std::string relLow = toLowerCopy(std::string(rel));
                RpfValidateStatus stRpf = validateModRpf7File(outBuf, relLow.c_str(), fsz, badReason);
                if (stRpf == RpfValidateStatus::Unreadable) {
                    outSawPermOrIoErr = true;
                    return false;
                }
                bool ok = (stRpf == RpfValidateStatus::Ok);
                storeSlowRpfCache(outBuf, pathLen, fsz, st.st_mtime, st.st_mtim.tv_nsec, ok);
                if (!ok) {
                    if (stRpf == RpfValidateStatus::Invalid) {
                        LOGE("OpenIV SKIPPED invalid mod RPF (slow): %s -> %s", outBuf, badReason.c_str());
                    }
                    return false;
                }
                return true;
            }
            if (!rawFileReadable(outBuf)) {
                outSawPermOrIoErr = true;
                return false;
            }
            if (st.st_size <= 0 && isZeroByteCriticalAsset(outBuf)) return false;
            return true;
        }
        if (S_ISDIR(st.st_mode)) {
            outIsDir = true;
            return true;
        }
        return false;
    };
    const size_t rlen = std::strlen(rel);
    for (size_t i = 0; i < g_modsDirCount; ++i) {
        // Skip roots that were completely scanned into the O(log N) read-only index!
        if (g_modsDirComplete[i]) continue;
        const char* md = g_modsDirs[i];
        if (probe(md, nullptr, rel)) return true;
        if (strcasecmp(rel, "update/update.rpf") == 0) {
            if (probe(md, nullptr, "update.rpf")) return true;
        } else if (strcasecmp(rel, "update/update2.rpf") == 0) {
            if (probe(md, nullptr, "update2.rpf")) return true;
        } else if (strncasecmp(rel, "update/android/dlcpacks/", 24) == 0) {
            const char* rest = rel + 24;
            if (probe(md, "update/x64/dlcpacks/", rest)) return true;
            if (probe(md, "x64/dlcpacks/", rest)) return true;
            if (probe(md, "android/dlcpacks/", rest)) return true;
            if (probe(md, "dlcpacks/", rest)) return true;
            if (probe(md, nullptr, rest)) return true;
        } else if (strncasecmp(rel, "update/x64/dlcpacks/", 20) == 0) {
            const char* rest = rel + 20;
            if (probe(md, "update/android/dlcpacks/", rest)) return true;
            if (probe(md, "android/dlcpacks/", rest)) return true;
            if (probe(md, "x64/dlcpacks/", rest)) return true;
            if (probe(md, "dlcpacks/", rest)) return true;
            if (probe(md, nullptr, rest)) return true;
        } else if (strncasecmp(rel, "android/dlcpacks/", 17) == 0) {
            const char* rest = rel + 17;
            if (probe(md, "update/x64/dlcpacks/", rest)) return true;
            if (probe(md, "update/android/dlcpacks/", rest)) return true;
            if (probe(md, "x64/dlcpacks/", rest)) return true;
            if (probe(md, "dlcpacks/", rest)) return true;
        } else if (strncasecmp(rel, "x64/dlcpacks/", 13) == 0) {
            const char* rest = rel + 13;
            if (probe(md, "update/android/dlcpacks/", rest)) return true;
            if (probe(md, "update/x64/dlcpacks/", rest)) return true;
            if (probe(md, "android/dlcpacks/", rest)) return true;
            if (probe(md, "dlcpacks/", rest)) return true;
        } else if (strncasecmp(rel, "update/android/", 15) == 0) {
            if (probe(md, "update/x64/", rel + 15)) return true;
        } else if (strncasecmp(rel, "update/x64/", 11) == 0) {
            if (probe(md, "update/android/", rel + 11)) return true;
        } else if (strncasecmp(rel, "android/", 8) == 0) {
            if (probe(md, "x64/", rel + 8)) return true;
        } else if (strncasecmp(rel, "x64/", 4) == 0) {
            if (probe(md, "android/", rel + 4)) return true;
        } else if (rlen == 12 && strncasecmp(rel, "android", 7) == 0 &&
                   strncasecmp(rel + 8, ".rpf", 4) == 0) {
            char alt[16];
            std::snprintf(alt, sizeof(alt), "x64%c.rpf", rel[7]);
            if (probe(md, nullptr, alt)) return true;
        } else if (rlen == 8 && strncasecmp(rel, "x64", 3) == 0 &&
                   strncasecmp(rel + 4, ".rpf", 4) == 0) {
            char alt[16];
            std::snprintf(alt, sizeof(alt), "android%c.rpf", rel[3]);
            if (probe(md, nullptr, alt)) return true;
        }
    }
    return false;
}

static inline bool hasPathComponentLower(const char* s, size_t slen, const char* comp, size_t clen) noexcept {
    if (slen < clen) return false;
    const char* cur = s;
    while ((cur = std::strstr(cur, comp)) != nullptr) {
        bool leftOk  = (cur == s) || (cur[-1] == '/');
        bool rightOk = (cur[clen] == '\0') || (cur[clen] == '/');
        if (leftOk && rightOk) return true;
        ++cur;
    }
    return false;
}

// Hot-path zero-allocation, zero-lock, zero-syscall mod path resolver
static bool resolveModPath(const char* inPath, bool allowDir, bool dirOnlyIfOrigMissing, char* outBuf, size_t outCap) {
    if (!inPath || !inPath[0] || g_modsDirCount == 0) return false;

    // Fast reject obvious system/cache paths before copying
    if (inPath[0] == '/') {
        if (std::strncmp(inPath, "/proc/", 6) == 0 ||
            std::strncmp(inPath, "/sys/", 5) == 0 ||
            std::strncmp(inPath, "/dev/", 5) == 0 ||
            std::strncmp(inPath, "/system/", 8) == 0 ||
            std::strncmp(inPath, "/system_ext/", 12) == 0 ||
            std::strncmp(inPath, "/product/", 9) == 0 ||
            std::strncmp(inPath, "/vendor/", 8) == 0 ||
            std::strncmp(inPath, "/apex/", 6) == 0 ||
            std::strncmp(inPath, "/cache/", 7) == 0 ||
            std::strncmp(inPath, "/data/app/", 10) == 0 ||
            std::strncmp(inPath, "/data/misc/", 11) == 0 ||
            std::strncmp(inPath, "/data/user/", 11) == 0 ||
            std::strncmp(inPath, "/data/data/", 11) == 0) {
            return false;
        }
    }

    // Normalize '\' -> '/', collapse duplicate '//', and build lowercase copy on stack (0 heap allocs)
    char norm[512];
    char normLower[512];
    size_t nlen = 0;
    for (const char* p = inPath; *p && nlen < sizeof(norm) - 1; ++p) {
        char c = (*p == '\\') ? '/' : *p;
        if (c == '/' && nlen > 0 && norm[nlen - 1] == '/') continue;
        norm[nlen] = c;
        unsigned char uc = static_cast<unsigned char>(c);
        normLower[nlen] = (uc >= 'A' && uc <= 'Z') ? static_cast<char>(uc + ('a' - 'A')) : c;
        ++nlen;
    }
    while (nlen > 1 && norm[nlen - 1] == '/') --nlen;
    norm[nlen] = '\0';
    normLower[nlen] = '\0';
    if (nlen == 0) return false;

    // Extract relative path against ACTUAL gameDir (+ /sdcard alias + realpath), /files/game/, or relative path
    const char* rel = nullptr;
    if (g_gameDirLen > 0 && nlen > g_gameDirLen && norm[g_gameDirLen] == '/' &&
        strncasecmp(norm, g_gameDir, g_gameDirLen) == 0) {
        rel = norm + g_gameDirLen + 1;
    } else if (g_gameDirAltLen > 0 && nlen > g_gameDirAltLen && norm[g_gameDirAltLen] == '/' &&
               strncasecmp(norm, g_gameDirAlt, g_gameDirAltLen) == 0) {
        rel = norm + g_gameDirAltLen + 1;
    } else if (g_gameDirRealLen > 0 && nlen > g_gameDirRealLen && norm[g_gameDirRealLen] == '/' &&
               strncasecmp(norm, g_gameDirReal, g_gameDirRealLen) == 0) {
        rel = norm + g_gameDirRealLen + 1;
    } else if (const char* mk = std::strstr(normLower, "/files/game/")) {
        rel = norm + static_cast<size_t>(mk - normLower) + 12;
    } else if (norm[0] != '/') {
        rel = norm;
        while (rel[0] == '.' && rel[1] == '/') rel += 2;
    } else {
        return false;
    }

    while (*rel == '/') ++rel;
    if (!rel[0] || std::strncmp(rel, "..", 2) == 0) {
        return false;
    }

    // Reuse already-lowercased tail + FNV-1a hash in a single pass (0 heap allocs)
    const size_t relOff = static_cast<size_t>(rel - norm);
    const char* relLower = normLower + relOff;
    const size_t rlen = nlen - relOff;
    if (rlen == 0) return false;

    // Never double-prefix paths inside mods/, user save directories, or sandbox saves (case-insensitive).
    // Checked strictly on relLower AFTER stripping g_gameDir so custom game locations like
    // /storage/emulated/0/mods/GTAV never silently disable OpenIV redirection.
    if (hasPathComponentLower(relLower, rlen, "mods", 4) ||
        hasPathComponentLower(relLower, rlen, "userdata", 8) ||
        hasPathComponentLower(relLower, rlen, "sandbox_userdata", 16) ||
        hasPathComponentLower(relLower, rlen, "profiles", 8)) {
        return false;
    }

    const uint64_t h = fnv1a64(relLower, rlen);

    // 1. O(log N) immutable flat-arena file-index lookup (0 syscalls, 0 locks, 100% case-insensitive + aliased)
    if (const ModIndexEntry* hit = lookupModIndex(g_modFiles, h, relLower, rlen)) {
        if (static_cast<size_t>(hit->absLen) < outCap) {
            std::memcpy(outBuf, g_modArena.data() + hit->absOff, static_cast<size_t>(hit->absLen) + 1);
            appendModsLog(rel, outBuf);
            return true;
        }
    }

    // 2. Optional directory lookup (for brand-new addon DLC folders in mods/)
    if (allowDir) {
        if (const ModIndexEntry* dhit = lookupModIndex(g_modDirs, h, relLower, rlen)) {
            if ((!dirOnlyIfOrigMissing || !rawFileExists(norm)) && static_cast<size_t>(dhit->absLen) < outCap) {
                std::memcpy(outBuf, g_modArena.data() + dhit->absOff, static_cast<size_t>(dhit->absLen) + 1);
                return true;
            }
        }
    }

    // 3. Direct-probe fallback ONLY for roots that exceeded MOD_INDEX_MAX_FILES or hit EACCES opendir(),
    //    protected by a bounded 512-slot TTL negative cache (never caches EACCES/EPERM/EIO failures).
    if (!g_modIndexComplete) {
        const uint64_t h2 = fnv1a64Alt(relLower, rlen);
        const int64_t nowMs = modCacheNowMs();
        if (lookupSlowMissCache(h, h2, rlen, nowMs)) {
            return false;
        }
        bool isDirCand = false;
        bool sawPermOrIoErr = false;
        bool slowHit = tryModCandidateSlow(rel, outBuf, outCap, isDirCand, sawPermOrIoErr);
        if (!slowHit && std::memcmp(rel, relLower, rlen) != 0) {
            slowHit = tryModCandidateSlow(relLower, outBuf, outCap, isDirCand, sawPermOrIoErr);
        }
        if (slowHit) {
            if (!isDirCand || (allowDir && (!dirOnlyIfOrigMissing || !rawFileExists(norm)))) {
                appendModsLog(rel, outBuf);
                return true;
            }
        } else if (!sawPermOrIoErr) {
            storeSlowMissCache(h, h2, rlen, nowMs);
        }
    }
    return false;
}

static inline bool isRedirectableOpenFlags(int flags) {
    // Strictly redirect read-only opens (O_RDONLY only — NEVER redirect O_WRONLY or O_RDWR into mods/)
    return (flags & (O_ACCMODE | O_CREAT | O_TRUNC | O_APPEND)) == O_RDONLY;
}

static inline bool isReadOnlyFopenMode(const char* mode) {
    if (!mode) return false;
    for (const char* p = mode; *p; ++p) {
        if (*p == 'w' || *p == 'a' || *p == '+') return false;
    }
    return true;
}

// Zero-overhead error-path fallback: if a user manually placed a PC add-on DLC pack under
// <gameDir>/update/x64/dlcpacks/<pack>/dlc.rpf instead of update/android/dlcpacks/, allow
// GTA V Android to open it seamlessly ONLY when the original update/android/dlcpacks/ path fails.
// Handles both absolute (".../update/android/dlcpacks/...") and relative ("update/android/dlcpacks/...") paths.
static bool tryBaseX64DlcFallback(const char* path, char* outBuf, size_t outCap) noexcept {
    if (!g_hasBaseX64Dlc || !path || !path[0] || !outBuf || outCap < 32) return false;
    static constexpr const char NEEDLE[] = "update/android/dlcpacks/";
    static constexpr size_t NLEN = sizeof(NEEDLE) - 1; // 24
    const size_t plen = std::strlen(path);
    if (plen < NLEN) return false;
    for (size_t i = 0; i + NLEN <= plen; ++i) {
        if (i > 0 && path[i - 1] != '/' && path[i - 1] != '\\') continue;
        bool match = true;
        for (size_t j = 0; j < NLEN; ++j) {
            char pc = path[i + j];
            if (pc == '\\') pc = '/';
            else if (pc >= 'A' && pc <= 'Z') pc = static_cast<char>(pc + ('a' - 'A'));
            if (pc != NEEDLE[j]) { match = false; break; }
        }
        if (match) {
            const char* tail = path + i + NLEN;
            const size_t tailLen = plen - (i + NLEN);
            if (g_baseX64DlcDirLen > 0) {
                if (g_baseX64DlcDirLen + 1 + tailLen >= outCap) return false;
                std::memcpy(outBuf, g_baseX64DlcDir, g_baseX64DlcDirLen);
                outBuf[g_baseX64DlcDirLen] = '/';
                std::memcpy(outBuf + g_baseX64DlcDirLen + 1, tail, tailLen + 1);
                return true;
            }
            const size_t prefLen = i + 7;   // up to "...update/"
            const size_t restOff = i + 14;  // "/dlcpacks/..."
            const size_t restLen = plen - restOff;
            if (prefLen + 3 + restLen >= outCap) return false;
            std::memcpy(outBuf, path, prefLen);
            outBuf[prefLen]     = 'x';
            outBuf[prefLen + 1] = '6';
            outBuf[prefLen + 2] = '4';
            std::memcpy(outBuf + prefLen + 3, path + restOff, restLen + 1);
            return true;
        }
    }
    return false;
}

static bool rawDirOrDirectModProbeExists(const std::string& md) noexcept {
    if (rawFileExists(md.c_str())) return true;
    static constexpr const char* kProbes[] = {
        "update/update.rpf", "update/update2.rpf", "update.rpf", "update2.rpf",
        "common.rpf", "update/x64/dlcpacks", "update/android/dlcpacks",
        "x64/dlcpacks", "android/dlcpacks", "dlcpacks", "update"
    };
    char buf[768];
    for (const char* p : kProbes) {
        int n = std::snprintf(buf, sizeof(buf), "%s/%s", md.c_str(), p);
        if (n > 0 && static_cast<size_t>(n) < sizeof(buf) && rawFileExists(buf)) {
            return true;
        }
    }
    return false;
}

static bool resolveChildDirCaseInsensitive(const char* parent, const char* target, char* outBuf, size_t outCap) noexcept {
    if (!parent || !parent[0] || !target || !target[0] || !outBuf || outCap < 16) return false;
    int n = std::snprintf(outBuf, outCap, "%s/%s", parent, target);
    if (n > 0 && static_cast<size_t>(n) < outCap) {
        struct stat st {};
        if (syscall(SYS_newfstatat, AT_FDCWD, outBuf, &st, 0) == 0 && S_ISDIR(st.st_mode)) {
            return true;
        }
    }
    DIR* d = opendir(parent);
    if (!d) return false;
    bool found = false;
    struct dirent* ent = nullptr;
    while ((ent = readdir(d)) != nullptr) {
        if (strcasecmp(ent->d_name, target) == 0) {
            int m = std::snprintf(outBuf, outCap, "%s/%s", parent, ent->d_name);
            if (m > 0 && static_cast<size_t>(m) < outCap) {
                struct stat st {};
                if (syscall(SYS_newfstatat, AT_FDCWD, outBuf, &st, 0) == 0 && S_ISDIR(st.st_mode)) {
                    found = true;
                    break;
                }
            }
        }
    }
    closedir(d);
    return found;
}

// Layer 1: rage::fiDeviceLocal vtable hooks (100% immune to libopeniv.so GOT overwrite)
// Guard against fiDeviceLocal's internal 254-byte stack path copy buffer (cmp x11, #0xfe).
// Every hook safely falls back to the original path if opening/statting the mod file fails.
static constexpr size_t FIDEVLOCAL_MAX_PATH = 253;

static void* hookedFiDevOpen(const void* self, const char* path, bool readOnly) {
    if (!g_origFiDevOpen) return reinterpret_cast<void*>(-1);
    char redir[FIDEVLOCAL_MAX_PATH + 1];
    if (readOnly && resolveModPath(path, false, false, redir, sizeof(redir))) {
        void* h = g_origFiDevOpen(self, redir, readOnly);
        if (h != reinterpret_cast<void*>(-1) && h != nullptr) {
            return h;
        }
    }
    void* origH = g_origFiDevOpen(self, path, readOnly);
    if ((origH == reinterpret_cast<void*>(-1) || origH == nullptr) && readOnly
            && tryBaseX64DlcFallback(path, redir, sizeof(redir))) {
        void* altH = g_origFiDevOpen(self, redir, readOnly);
        if (altH != reinterpret_cast<void*>(-1) && altH != nullptr) return altH;
    }
    return origH;
}

static uint64_t hookedFiDevGetFileSize(const void* self, const char* path) {
    if (!g_origFiDevFileSize) return 0ULL;
    char redir[FIDEVLOCAL_MAX_PATH + 1];
    if (resolveModPath(path, false, false, redir, sizeof(redir))) {
        uint64_t sz = g_origFiDevFileSize(self, redir);
        if (sz > 0ULL) return sz;
    }
    uint64_t origSz = g_origFiDevFileSize(self, path);
    if (origSz == 0ULL && tryBaseX64DlcFallback(path, redir, sizeof(redir))) {
        uint64_t altSz = g_origFiDevFileSize(self, redir);
        if (altSz > 0ULL) return altSz;
    }
    return origSz;
}

static uint64_t hookedFiDevGetFileTime(const void* self, const char* path) {
    if (!g_origFiDevFileTime) return 0ULL;
    char redir[FIDEVLOCAL_MAX_PATH + 1];
    if (resolveModPath(path, false, false, redir, sizeof(redir))) {
        uint64_t ft = g_origFiDevFileTime(self, redir);
        if (ft > 0ULL) return ft;
    }
    uint64_t origFt = g_origFiDevFileTime(self, path);
    if (origFt == 0ULL && tryBaseX64DlcFallback(path, redir, sizeof(redir))) {
        uint64_t altFt = g_origFiDevFileTime(self, redir);
        if (altFt > 0ULL) return altFt;
    }
    return origFt;
}

static void* hookedFiDevFindFileBegin(const void* self, const char* path, void* findData) {
    if (!g_origFiDevFindBegin) return reinterpret_cast<void*>(-1);
    char redir[FIDEVLOCAL_MAX_PATH + 1];
    if (resolveModPath(path, true, true, redir, sizeof(redir))) {
        void* h = g_origFiDevFindBegin(self, redir, findData);
        if (h != reinterpret_cast<void*>(-1) && h != nullptr) return h;
    }
    void* origH = g_origFiDevFindBegin(self, path, findData);
    if ((origH == reinterpret_cast<void*>(-1) || origH == nullptr)
            && tryBaseX64DlcFallback(path, redir, sizeof(redir))) {
        void* altH = g_origFiDevFindBegin(self, redir, findData);
        if (altH != reinterpret_cast<void*>(-1) && altH != nullptr) return altH;
    }
    return origH;
}

static uint32_t hookedFiDevGetAttributes(const void* self, const char* path) {
    if (!g_origFiDevGetAttr) return ~0U;
    char redir[FIDEVLOCAL_MAX_PATH + 1];
    if (resolveModPath(path, true, true, redir, sizeof(redir))) {
        uint32_t attr = g_origFiDevGetAttr(self, redir);
        if (attr != ~0U) return attr;
    }
    uint32_t origAttr = g_origFiDevGetAttr(self, path);
    if (origAttr == ~0U && tryBaseX64DlcFallback(path, redir, sizeof(redir))) {
        uint32_t altAttr = g_origFiDevGetAttr(self, redir);
        if (altAttr != ~0U) return altAttr;
    }
    return origAttr;
}

// Layer 2: libgtav.so libc GOT hooks (catches any direct POSIX file opens outside fiDeviceLocal)
static int hookedOpen(const char* path, int flags, ...) {
    mode_t mode = 0;
    bool hasMode = (flags & (O_CREAT | O_TMPFILE)) != 0;
    if (hasMode) {
        va_list ap;
        va_start(ap, flags);
        mode = static_cast<mode_t>(va_arg(ap, int));
        va_end(ap);
    }
    if (!g_origOpen) return -1;
    char redir[768];
    if (isRedirectableOpenFlags(flags) && resolveModPath(path, false, false, redir, sizeof(redir))) {
        int fd = hasMode ? g_origOpen(redir, flags, mode) : g_origOpen(redir, flags);
        if (fd >= 0) return fd;
    }
    int origFd = hasMode ? g_origOpen(path, flags, mode) : g_origOpen(path, flags);
    if (origFd < 0 && isRedirectableOpenFlags(flags) && tryBaseX64DlcFallback(path, redir, sizeof(redir))) {
        int altFd = hasMode ? g_origOpen(redir, flags, mode) : g_origOpen(redir, flags);
        if (altFd >= 0) return altFd;
    }
    return origFd;
}

static int hookedOpen2(const char* path, int flags) {
    if (!g_origOpen2) return -1;
    char redir[768];
    if (isRedirectableOpenFlags(flags) && resolveModPath(path, false, false, redir, sizeof(redir))) {
        int fd = g_origOpen2(redir, flags);
        if (fd >= 0) return fd;
    }
    int origFd = g_origOpen2(path, flags);
    if (origFd < 0 && isRedirectableOpenFlags(flags) && tryBaseX64DlcFallback(path, redir, sizeof(redir))) {
        int altFd = g_origOpen2(redir, flags);
        if (altFd >= 0) return altFd;
    }
    return origFd;
}

static FILE* hookedFopen(const char* path, const char* mode) {
    if (!g_origFopen) return nullptr;
    char redir[768];
    if (isReadOnlyFopenMode(mode) && resolveModPath(path, false, false, redir, sizeof(redir))) {
        FILE* fp = g_origFopen(redir, mode);
        if (fp) return fp;
    }
    FILE* origFp = g_origFopen(path, mode);
    if (!origFp && isReadOnlyFopenMode(mode) && tryBaseX64DlcFallback(path, redir, sizeof(redir))) {
        FILE* altFp = g_origFopen(redir, mode);
        if (altFp) return altFp;
    }
    return origFp;
}

static FILE* hookedFreopen(const char* path, const char* mode, FILE* stream) {
    if (!g_origFreopen) return nullptr;
    char redir[768];
    if (isReadOnlyFopenMode(mode) && resolveModPath(path, false, false, redir, sizeof(redir))) {
        FILE* fp = g_origFreopen(redir, mode, stream);
        if (fp) return fp;
    }
    return g_origFreopen(path, mode, stream);
}

static int hookedStat(const char* path, struct stat* st) {
    if (!g_origStat) return -1;
    char redir[768];
    if (resolveModPath(path, true, true, redir, sizeof(redir))) {
        if (g_origStat(redir, st) == 0) return 0;
    }
    int rc = g_origStat(path, st);
    if (rc != 0 && tryBaseX64DlcFallback(path, redir, sizeof(redir))) {
        if (g_origStat(redir, st) == 0) return 0;
    }
    return rc;
}

static int hookedLstat(const char* path, struct stat* st) {
    if (!g_origLstat) return -1;
    char redir[768];
    if (resolveModPath(path, true, true, redir, sizeof(redir))) {
        if (g_origLstat(redir, st) == 0) return 0;
    }
    int rc = g_origLstat(path, st);
    if (rc != 0 && tryBaseX64DlcFallback(path, redir, sizeof(redir))) {
        if (g_origLstat(redir, st) == 0) return 0;
    }
    return rc;
}

static int hookedAccess(const char* path, int mode) {
    if (!g_origAccess) return -1;
    char redir[768];
    if ((mode & W_OK) == 0 && resolveModPath(path, true, true, redir, sizeof(redir))) {
        if (g_origAccess(redir, mode) == 0) return 0;
    }
    int rc = g_origAccess(path, mode);
    if (rc != 0 && (mode & W_OK) == 0 && tryBaseX64DlcFallback(path, redir, sizeof(redir))) {
        if (g_origAccess(redir, mode) == 0) return 0;
    }
    return rc;
}

static DIR* hookedOpendir(const char* path) {
    if (!g_origOpendir) return nullptr;
    char redir[768];
    if (resolveModPath(path, true, true, redir, sizeof(redir))) {
        DIR* dp = g_origOpendir(redir);
        if (dp) return dp;
    }
    DIR* origDp = g_origOpendir(path);
    if (!origDp && tryBaseX64DlcFallback(path, redir, sizeof(redir))) {
        DIR* altDp = g_origOpendir(redir);
        if (altDp) return altDp;
    }
    return origDp;
}

// ============================================================================
// Event-Driven Native Gamepad Engine (Zero Idle CPU, All HID Controllers)
// ============================================================================

static constexpr uint32_t GP_A          = 1u << 0;
static constexpr uint32_t GP_B          = 1u << 1;
static constexpr uint32_t GP_X          = 1u << 2;
static constexpr uint32_t GP_Y          = 1u << 3;
static constexpr uint32_t GP_LB         = 1u << 4;
static constexpr uint32_t GP_RB         = 1u << 5;
static constexpr uint32_t GP_LT         = 1u << 6;
static constexpr uint32_t GP_RT         = 1u << 7;
static constexpr uint32_t GP_L3         = 1u << 8;
static constexpr uint32_t GP_R3         = 1u << 9;
static constexpr uint32_t GP_START      = 1u << 10;
static constexpr uint32_t GP_SELECT     = 1u << 11;
static constexpr uint32_t GP_DPAD_UP    = 1u << 12;
static constexpr uint32_t GP_DPAD_DOWN  = 1u << 13;
static constexpr uint32_t GP_DPAD_LEFT  = 1u << 14;
static constexpr uint32_t GP_DPAD_RIGHT = 1u << 15;

static constexpr int GP_EV_TOGGLE_MENU   = 1;
static constexpr int GP_EV_NAV_UP        = 2;
static constexpr int GP_EV_NAV_DOWN      = 3;
static constexpr int GP_EV_NAV_LEFT      = 4;
static constexpr int GP_EV_NAV_RIGHT     = 5;
static constexpr int GP_EV_NAV_SELECT    = 6;
static constexpr int GP_EV_NAV_BACK      = 7;
static constexpr int GP_EV_NAV_TAB_PREV  = 8;
static constexpr int GP_EV_NAV_TAB_NEXT  = 9;
static constexpr int GP_EV_NAV_PAGE_UP   = 10;
static constexpr int GP_EV_NAV_PAGE_DOWN = 11;
static constexpr int GP_EV_NAV_FAV       = 12;
static constexpr int GP_EV_NAV_PEEK      = 13;
static constexpr int GP_EV_EXIT_MODE     = 14;
static constexpr int GP_EV_TRIGGER_SLOT  = 100;
// Reuse the existing async native-to-overlay channel. Never block a game tick on JNI.
static constexpr int EV_CAMERA_CHANGED = 101;
static constexpr int EV_SPAWN_FAILED = 102;
static constexpr int GP_MAX_SLOTS        = 8;

struct GamepadConfig {
    std::atomic<bool>     enabled{true};
    std::atomic<uint32_t> openComboMask{GP_RB | GP_DPAD_RIGHT};
    std::atomic<bool>     blockInMenu{true};
    std::atomic<bool>     stickNav{true};
    std::atomic<bool>     analogModes{true};
    std::atomic<bool>     menuOpen{false};
    std::atomic<int>      activeAnalogMode{0}; // 0=none, 1=freecam, 2=noclip, 3=vehfly, 4=spooner, 5=gravgun, 6=forgegun
    std::atomic<bool>     gravHolding{false};
    std::atomic<bool>     forgeHolding{false};
    std::atomic<bool>     nitroArmed{false};
    std::atomic<uint32_t> nitroMask{GP_L3};
    std::atomic<bool>     nitroHeld{false};
    std::atomic<uint32_t> nitroToggleSeq{0};
    std::atomic<uint32_t> slotMasks[GP_MAX_SLOTS];
    std::atomic<uint32_t> activeSlotsMask{0};
    GamepadConfig() {
        for (int i = 0; i < GP_MAX_SLOTS; ++i) slotMasks[i].store(0, std::memory_order_relaxed);
    }
};
static GamepadConfig g_gpCfg;

struct GamepadAnalogInput {
    std::atomic<float> mx{0.0f};
    std::atomic<float> my{0.0f};
    std::atomic<float> mz{0.0f};
    std::atomic<float> lx{0.0f};
    std::atomic<float> ly{0.0f};
    std::atomic<float> speed{1.0f};
    std::atomic<int>   actions{0};
    std::atomic<int>   holdActions{0};
    std::atomic<bool>  speedModified{false};
};
static GamepadAnalogInput g_gpAnalog;

struct GpEvent {
    int type;
    int arg;
};
static std::mutex g_gpEvMu;
static std::condition_variable g_gpEvCv;
static std::deque<GpEvent> g_gpEvQueue;
static std::atomic<int> g_gpNavHeldDir{0};
static std::atomic<bool> g_gpThreadStarted{false};

static uint32_t g_gpKeyBits = 0;
static uint32_t g_gpHatBits = 0;
static uint32_t g_gpTrigBits = 0;
static uint32_t g_gpPrevCombined = 0;
static uint32_t g_gpGameHeldKeys = 0;
static uint32_t g_gpConsumedKeys = 0;
static bool     g_gpGameAxisActive = false;
static bool     g_gpOpenFired = false;
static bool     g_gpR3UsedWithDpad = false;
static bool     g_gpSlotFired[GP_MAX_SLOTS] = {false};
static bool     g_gpAnySlotFired = false;
static int      g_gpStickNavDir = 0;
static std::atomic<int64_t> g_gpSuppressNavUntilMs{0};
static std::atomic<bool>    g_gpResetPending{false};

static inline int64_t gpNowMs() {
    auto now = std::chrono::steady_clock::now().time_since_epoch();
    return std::chrono::duration_cast<std::chrono::milliseconds>(now).count();
}

static inline void gpEnqueueEvent(int type, int arg = 0) {
    {
        std::lock_guard<std::mutex> lk(g_gpEvMu);
        if (g_gpEvQueue.size() >= 32) g_gpEvQueue.pop_front();
        g_gpEvQueue.push_back({type, arg});
    }
    g_gpEvCv.notify_one();
}

static inline void gpSetNavHeld(int dirEv) {
    int prev;
    {
        std::lock_guard<std::mutex> lk(g_gpEvMu);
        prev = g_gpNavHeldDir.exchange(dirEv, std::memory_order_acq_rel);
    }
    if (prev != dirEv) {
        g_gpEvCv.notify_one();
    }
}

static void* gamepadDispatcherThread(void*) {
    JNIEnv* env = nullptr;
    if (!g_jvm || g_jvm->AttachCurrentThread(&env, nullptr) != JNI_OK || !env) {
        g_gpThreadStarted.store(false, std::memory_order_release);
        return nullptr;
    }
    auto nextRepeat = std::chrono::steady_clock::now() + std::chrono::hours(24);
    int lastHeld = 0;

    while (true) {
        GpEvent ev{0, 0};
        bool hasEv = false;
        {
            std::unique_lock<std::mutex> lk(g_gpEvMu);
            while (g_gpEvQueue.empty()) {
                int held = g_gpCfg.menuOpen.load(std::memory_order_acquire)
                         ? g_gpNavHeldDir.load(std::memory_order_acquire) : 0;
                if (held == 0) {
                    lastHeld = 0;
                    g_gpEvCv.wait(lk, [&]() {
                        return !g_gpEvQueue.empty() ||
                               (g_gpCfg.menuOpen.load(std::memory_order_acquire) &&
                                g_gpNavHeldDir.load(std::memory_order_acquire) != 0);
                    });
                } else {
                    auto now = std::chrono::steady_clock::now();
                    if (held != lastHeld) {
                        lastHeld = held;
                        nextRepeat = now + std::chrono::milliseconds(310);
                    }
                    if (now >= nextRepeat) {
                        ev = {held, 1};
                        hasEv = true;
                        nextRepeat = now + std::chrono::milliseconds(85);
                        break;
                    }
                    g_gpEvCv.wait_until(lk, nextRepeat, [&]() {
                        int curH = g_gpCfg.menuOpen.load(std::memory_order_acquire)
                                 ? g_gpNavHeldDir.load(std::memory_order_acquire) : 0;
                        return !g_gpEvQueue.empty() || curH != lastHeld;
                    });
                }
            }
            if (!hasEv && !g_gpEvQueue.empty()) {
                ev = g_gpEvQueue.front();
                g_gpEvQueue.pop_front();
                hasEv = true;
                int held = g_gpCfg.menuOpen.load(std::memory_order_acquire)
                         ? g_gpNavHeldDir.load(std::memory_order_acquire) : 0;
                if (held != lastHeld) {
                    lastHeld = held;
                    nextRepeat = std::chrono::steady_clock::now() + std::chrono::milliseconds(310);
                }
            }
        }
        if (hasEv && g_bridgeClass && g_midOnGamepadEvent) {
            env->CallStaticVoidMethod(g_bridgeClass, g_midOnGamepadEvent,
                                      static_cast<jint>(ev.type), static_cast<jint>(ev.arg));
            if (env->ExceptionCheck()) env->ExceptionClear();
        }
    }
    return nullptr;
}

static void ensureGamepadThreadLocked() {
    if (g_gpThreadStarted.load(std::memory_order_acquire)) return;
    if (!g_jvm || !g_bridgeClass || !g_midOnGamepadEvent) return;
    g_gpThreadStarted.store(true, std::memory_order_release);
    pthread_t th{};
    if (pthread_create(&th, nullptr, gamepadDispatcherThread, nullptr) == 0) {
        pthread_detach(th);
    } else {
        g_gpThreadStarted.store(false, std::memory_order_release);
    }
}

static inline uint32_t keyCodeToGpBit(int32_t kc) {
    switch (kc) {
        case AKEYCODE_BUTTON_A:      return GP_A;
        case AKEYCODE_BUTTON_B:      return GP_B;
        case AKEYCODE_BUTTON_X:      return GP_X;
        case AKEYCODE_BUTTON_Y:      return GP_Y;
        case AKEYCODE_BUTTON_L1:     return GP_LB;
        case AKEYCODE_BUTTON_R1:     return GP_RB;
        case AKEYCODE_BUTTON_L2:     return GP_LT;
        case AKEYCODE_BUTTON_R2:     return GP_RT;
        case AKEYCODE_BUTTON_THUMBL: return GP_L3;
        case AKEYCODE_BUTTON_THUMBR: return GP_R3;
        case AKEYCODE_BUTTON_START:  return GP_START;
        case AKEYCODE_BUTTON_SELECT: return GP_SELECT;
        case AKEYCODE_DPAD_UP:       return GP_DPAD_UP;
        case AKEYCODE_DPAD_DOWN:     return GP_DPAD_DOWN;
        case AKEYCODE_DPAD_LEFT:     return GP_DPAD_LEFT;
        case AKEYCODE_DPAD_RIGHT:    return GP_DPAD_RIGHT;
        default: return 0;
    }
}

static inline bool isGamepadKeySource(int32_t src, int32_t kc) {
    if ((src & AINPUT_SOURCE_GAMEPAD) == AINPUT_SOURCE_GAMEPAD) return true;
    if ((src & AINPUT_SOURCE_JOYSTICK) == AINPUT_SOURCE_JOYSTICK) return true;
    if ((src & AINPUT_SOURCE_DPAD) == AINPUT_SOURCE_DPAD) return true;
    return kc >= AKEYCODE_BUTTON_A && kc <= AKEYCODE_BUTTON_MODE;
}

static inline bool isJoystickEvent(const void* ev) {
    if (!ev || !g_fnInputGetSource) return false;
    int32_t src = g_fnInputGetSource(ev);
    return (src & AINPUT_SOURCE_CLASS_JOYSTICK) != 0;
}

static inline bool shouldSuppressGameAxes() {
    if (!g_gpCfg.enabled.load(std::memory_order_relaxed)) return false;
    if (g_gpCfg.menuOpen.load(std::memory_order_relaxed) &&
        g_gpCfg.blockInMenu.load(std::memory_order_relaxed)) {
        return true;
    }
    if (g_gpCfg.analogModes.load(std::memory_order_relaxed)) {
        int m = g_gpCfg.activeAnalogMode.load(std::memory_order_relaxed);
        if (m >= 1 && m <= 4) return true;
    }
    return false;
}

static inline float applyDeadzone(float v, float dz) {
    float a = std::fabs(v);
    if (a < dz) return 0.0f;
    float s = (a - dz) / (1.0f - dz);
    return (v < 0.0f) ? -s : s;
}

static bool processGamepadButtons(uint32_t cur, bool isNavKeyRepeat, bool isMotionEvent, uint32_t triggerBit) {
    uint32_t prev = g_gpPrevCombined;
    uint32_t rising = cur & ~prev;
    g_gpPrevCombined = cur;

    bool menuOpen = g_gpCfg.menuOpen.load(std::memory_order_acquire);
    bool consumed = false;

    uint32_t openMask = g_gpCfg.openComboMask.load(std::memory_order_relaxed);
    if (openMask != 0 && (cur & openMask) == openMask) {
        if (!g_gpOpenFired) {
            g_gpOpenFired = true;
            g_gpSuppressNavUntilMs.store(gpNowMs() + 140, std::memory_order_relaxed);
            gpSetNavHeld(0);
            g_gpCfg.nitroHeld.store(false, std::memory_order_relaxed);
            g_gpAnalog.holdActions.store(0, std::memory_order_relaxed);
            gpEnqueueEvent(GP_EV_TOGGLE_MENU, 0);
            return true;
        }
        return menuOpen && g_gpCfg.blockInMenu.load(std::memory_order_relaxed);
    } else {
        g_gpOpenFired = false;
    }

    if (!menuOpen) {
        gpSetNavHeld(0);
        uint32_t activeSlots = g_gpCfg.activeSlotsMask.load(std::memory_order_relaxed);
        if (activeSlots != 0 || g_gpAnySlotFired) {
            bool anyFired = false;
            for (int i = 0; i < GP_MAX_SLOTS; ++i) {
                uint32_t sm = g_gpCfg.slotMasks[i].load(std::memory_order_relaxed);
                if (sm != 0 && (cur & sm) == sm) {
                    anyFired = true;
                    if (!g_gpSlotFired[i]) {
                        g_gpSlotFired[i] = true;
                        gpEnqueueEvent(GP_EV_TRIGGER_SLOT, i);
                        consumed = true;
                    }
                } else {
                    g_gpSlotFired[i] = false;
                }
            }
            g_gpAnySlotFired = anyFired;
            if (consumed) return true;
        }

        // Gamepad Nitrous trigger (works simultaneously with RT gas & Left Stick steering!)
        uint32_t nMask = g_gpCfg.nitroMask.load(std::memory_order_relaxed);
        bool nArmed = g_gpCfg.nitroArmed.load(std::memory_order_relaxed);
        if (nArmed && nMask != 0) {
            bool downNow = ((cur & nMask) == nMask);
            bool wasDown = g_gpCfg.nitroHeld.load(std::memory_order_relaxed);
            g_gpCfg.nitroHeld.store(downNow, std::memory_order_relaxed);
            if (downNow && !wasDown) {
                g_gpCfg.nitroToggleSeq.fetch_add(1u, std::memory_order_acq_rel);
            }
            // Only consume KEY events for the bound nitro button; NEVER swallow MOTION (steer/gas)
            // or key-repeat events belonging to unrelated held buttons!
            if (!isMotionEvent && downNow && ((rising & nMask) != 0 || (isNavKeyRepeat && (triggerBit & nMask) != 0))) {
                return true;
            }
        } else {
            g_gpCfg.nitroHeld.store(false, std::memory_order_relaxed);
        }

        int am = g_gpCfg.analogModes.load(std::memory_order_relaxed)
               ? g_gpCfg.activeAnalogMode.load(std::memory_order_relaxed) : 0;
        if (am == 4) {
            int ha = 0;
            if (cur & GP_LB) ha |= 8;
            if (cur & GP_RB) ha |= 16;
            if (cur & GP_R3) {
                if (cur & GP_DPAD_UP)   { ha |= 256; g_gpR3UsedWithDpad = true; }
                if (cur & GP_DPAD_DOWN) { ha |= 512; g_gpR3UsedWithDpad = true; }
            }
            g_gpAnalog.holdActions.store(ha, std::memory_order_relaxed);
            // Tap R3 alone (released without D-Pad) levels/resets selected entity pitch & roll upright!
            if ((prev & GP_R3) != 0 && (cur & GP_R3) == 0) {
                if (!g_gpR3UsedWithDpad) {
                    g_gpAnalog.actions.fetch_or(1024, std::memory_order_acq_rel);
                }
                g_gpR3UsedWithDpad = false;
            }
        } else if (am == 5 || am == 6) {
            g_gpR3UsedWithDpad = false;
            int ha = 0;
            if (cur & GP_DPAD_UP)   ha |= 64;
            if (cur & GP_DPAD_DOWN) ha |= 32;
            g_gpAnalog.holdActions.store(ha, std::memory_order_relaxed);
        } else {
            g_gpR3UsedWithDpad = false;
            g_gpAnalog.holdActions.store(0, std::memory_order_relaxed);
        }

        if (am > 0 && rising != 0) {
            if (rising & GP_A) { g_gpAnalog.actions.fetch_or(1, std::memory_order_acq_rel); return true; }
            if (rising & GP_X) { g_gpAnalog.actions.fetch_or(2, std::memory_order_acq_rel); return true; }
            if (rising & GP_Y) { g_gpAnalog.actions.fetch_or(4, std::memory_order_acq_rel); return true; }
            if (rising & GP_B) { gpEnqueueEvent(GP_EV_EXIT_MODE, am); return true; }
            if (am == 5) {
                if (rising & GP_DPAD_UP)   { g_gpAnalog.actions.fetch_or(64, std::memory_order_acq_rel); return !isMotionEvent; }
                if (rising & GP_DPAD_DOWN) { g_gpAnalog.actions.fetch_or(32, std::memory_order_acq_rel); return !isMotionEvent; }
                if ((rising & GP_RB) && g_gpCfg.gravHolding.load(std::memory_order_relaxed)) {
                    g_gpAnalog.actions.fetch_or(8, std::memory_order_acq_rel);
                    return true;
                }
            } else if (am == 6) {
                if (rising & GP_DPAD_UP)   { g_gpAnalog.actions.fetch_or(64, std::memory_order_acq_rel); return !isMotionEvent; }
                if (rising & GP_DPAD_DOWN) { g_gpAnalog.actions.fetch_or(32, std::memory_order_acq_rel); return !isMotionEvent; }
                if ((rising & GP_LB) && g_gpCfg.forgeHolding.load(std::memory_order_relaxed)) {
                    g_gpAnalog.actions.fetch_or(16, std::memory_order_acq_rel);
                    return true;
                }
            } else if (am == 4) {
                if (rising & GP_R3) {
                    g_gpR3UsedWithDpad = false;
                    return true;
                }
                if (rising & GP_LB)        { g_gpAnalog.actions.fetch_or(8, std::memory_order_acq_rel); return true; }
                if (rising & GP_RB)        { g_gpAnalog.actions.fetch_or(16, std::memory_order_acq_rel); return true; }
                if (cur & GP_R3) {
                    if (rising & GP_DPAD_UP)   { g_gpR3UsedWithDpad = true; g_gpAnalog.actions.fetch_or(256, std::memory_order_acq_rel); return true; }
                    if (rising & GP_DPAD_DOWN) { g_gpR3UsedWithDpad = true; g_gpAnalog.actions.fetch_or(512, std::memory_order_acq_rel); return true; }
                } else {
                    if (rising & GP_DPAD_DOWN) { g_gpAnalog.actions.fetch_or(32, std::memory_order_acq_rel); return true; }
                    if (rising & GP_DPAD_UP)   { g_gpAnalog.actions.fetch_or(64, std::memory_order_acq_rel); return true; }
                }
                if (rising & GP_L3)        { g_gpAnalog.actions.fetch_or(128, std::memory_order_acq_rel); return true; }
                if (rising & GP_DPAD_LEFT) {
                    float s = g_gpAnalog.speed.load(std::memory_order_relaxed);
                    g_gpAnalog.speed.store(std::max(0.25f, s * 0.65f), std::memory_order_relaxed);
                    g_gpAnalog.speedModified.store(true, std::memory_order_relaxed);
                    return true;
                }
                if (rising & GP_DPAD_RIGHT) {
                    float s = g_gpAnalog.speed.load(std::memory_order_relaxed);
                    g_gpAnalog.speed.store(std::min(8.0f, s * 1.5f), std::memory_order_relaxed);
                    g_gpAnalog.speedModified.store(true, std::memory_order_relaxed);
                    return true;
                }
            } else {
                if (rising & GP_LB) {
                    float s = g_gpAnalog.speed.load(std::memory_order_relaxed);
                    g_gpAnalog.speed.store(std::max(0.25f, s * 0.65f), std::memory_order_relaxed);
                    g_gpAnalog.speedModified.store(true, std::memory_order_relaxed);
                    return true;
                }
                if (rising & GP_RB) {
                    float s = g_gpAnalog.speed.load(std::memory_order_relaxed);
                    g_gpAnalog.speed.store(std::min(8.0f, s * 1.5f), std::memory_order_relaxed);
                    g_gpAnalog.speedModified.store(true, std::memory_order_relaxed);
                    return true;
                }
            }
        }
        return (am >= 1 && am <= 4);
    }

    g_gpCfg.nitroHeld.store(false, std::memory_order_relaxed);
    g_gpAnalog.holdActions.store(0, std::memory_order_relaxed);

    if (gpNowMs() < g_gpSuppressNavUntilMs.load(std::memory_order_relaxed)) {
        return g_gpCfg.blockInMenu.load(std::memory_order_relaxed);
    }

    int heldDir = 0;
    if (cur & GP_DPAD_UP)         heldDir = GP_EV_NAV_UP;
    else if (cur & GP_DPAD_DOWN)  heldDir = GP_EV_NAV_DOWN;
    else if (cur & GP_DPAD_LEFT)  heldDir = GP_EV_NAV_LEFT;
    else if (cur & GP_DPAD_RIGHT) heldDir = GP_EV_NAV_RIGHT;
    else if (g_gpStickNavDir != 0) heldDir = g_gpStickNavDir;
    gpSetNavHeld(heldDir);

    if (!isNavKeyRepeat && rising != 0) {
        if (rising & GP_DPAD_UP)    gpEnqueueEvent(GP_EV_NAV_UP, 0);
        if (rising & GP_DPAD_DOWN)  gpEnqueueEvent(GP_EV_NAV_DOWN, 0);
        if (rising & GP_DPAD_LEFT)  gpEnqueueEvent(GP_EV_NAV_LEFT, 0);
        if (rising & GP_DPAD_RIGHT) gpEnqueueEvent(GP_EV_NAV_RIGHT, 0);
        if (rising & GP_A)          gpEnqueueEvent(GP_EV_NAV_SELECT, 0);
        if (rising & GP_B)          gpEnqueueEvent(GP_EV_NAV_BACK, 0);
        if (rising & GP_X)          gpEnqueueEvent(GP_EV_NAV_FAV, 0);
        if (rising & GP_Y)          gpEnqueueEvent(GP_EV_NAV_PEEK, 0);
        if (rising & GP_LB)         gpEnqueueEvent(GP_EV_NAV_TAB_PREV, 0);
        if (rising & GP_RB)         gpEnqueueEvent(GP_EV_NAV_TAB_NEXT, 0);
        if (rising & GP_LT)         gpEnqueueEvent(GP_EV_NAV_PAGE_UP, 0);
        if (rising & GP_RT)         gpEnqueueEvent(GP_EV_NAV_PAGE_DOWN, 0);
    }

    return g_gpCfg.blockInMenu.load(std::memory_order_relaxed);
}

static float hookedMotionGetAxis(const void* ev, int32_t axis, size_t pointerIndex) {
    if (isJoystickEvent(ev)) {
        if (shouldSuppressGameAxes()) return 0.0f;
        if (g_gpCfg.enabled.load(std::memory_order_relaxed) &&
            g_gpCfg.analogModes.load(std::memory_order_relaxed) &&
            !g_gpCfg.menuOpen.load(std::memory_order_relaxed)) {
            int am = g_gpCfg.activeAnalogMode.load(std::memory_order_relaxed);
            // In Gravity Gun / Forge Gun, D-Pad Up/Down adjusts hold distance; suppress HAT_Y
            // so HAT-axis controllers do not pull out the in-game smartphone.
            if ((am == 5 || am == 6) && axis == AMOTION_EVENT_AXIS_HAT_Y) {
                return 0.0f;
            }
            // In Forge Gun while holding an object, Right Stick rotates the object without spinning camera!
            if (am == 6 &&
                g_gpCfg.forgeHolding.load(std::memory_order_relaxed) &&
                (axis == AMOTION_EVENT_AXIS_Z || axis == AMOTION_EVENT_AXIS_RZ ||
                 axis == AMOTION_EVENT_AXIS_RX || axis == AMOTION_EVENT_AXIS_RY)) {
                return 0.0f;
            }
        }
    }
    return g_origMotionGetAxis ? g_origMotionGetAxis(ev, axis, pointerIndex) : 0.0f;
}

static int32_t hookedInputGetEvent(void* queue, void** outEvent) {
    if (!g_origInputGetEvent) return -1;
    while (true) {
        int32_t rc = g_origInputGetEvent(queue, outEvent);
        if (rc < 0 || !outEvent || !*outEvent) return rc;
        if (!g_gpCfg.enabled.load(std::memory_order_relaxed)) return rc;
        if (__builtin_expect(g_gpResetPending.load(std::memory_order_relaxed), 0) &&
            g_gpResetPending.exchange(false, std::memory_order_acq_rel)) {
            g_gpKeyBits = 0;
            g_gpHatBits = 0;
            g_gpTrigBits = 0;
            g_gpPrevCombined = 0;
            g_gpConsumedKeys = 0;
            g_gpOpenFired = false;
            g_gpR3UsedWithDpad = false;
            g_gpAnySlotFired = false;
            g_gpStickNavDir = 0;
            for (int i = 0; i < GP_MAX_SLOTS; ++i) g_gpSlotFired[i] = false;
        }

        void* ev = *outEvent;
        int32_t evType = g_fnInputGetType ? g_fnInputGetType(ev) : 0;
        int32_t src    = g_fnInputGetSource ? g_fnInputGetSource(ev) : 0;

        if (evType == AINPUT_EVENT_TYPE_KEY) {
            int32_t kc = g_fnKeyGetKeyCode ? g_fnKeyGetKeyCode(ev) : 0;
            uint32_t bit = keyCodeToGpBit(kc);
            if (bit == 0 || !isGamepadKeySource(src, kc)) {
                return rc;
            }
            int32_t act = g_fnKeyGetAction ? g_fnKeyGetAction(ev) : 0;
            int32_t rep = g_fnKeyGetRepeat ? g_fnKeyGetRepeat(ev) : 0;
            bool isDown = (act == AKEY_EVENT_ACTION_DOWN);
            if (isDown) g_gpKeyBits |= bit;
            else if (act == AKEY_EVENT_ACTION_UP) g_gpKeyBits &= ~bit;

            uint32_t combined = g_gpKeyBits | g_gpHatBits | g_gpTrigBits;
            bool wantConsume = processGamepadButtons(combined, isDown && rep > 0, false, bit);

            if (isDown) {
                if (wantConsume) {
                    g_gpConsumedKeys |= bit;
                    if (g_fnFinishEvent) g_fnFinishEvent(queue, ev, 1);
                    continue;
                }
                g_gpConsumedKeys &= ~bit;
                g_gpGameHeldKeys |= bit;
                return rc;
            } else if (act == AKEY_EVENT_ACTION_UP) {
                if (g_gpGameHeldKeys & bit) {
                    g_gpGameHeldKeys &= ~bit;
                    g_gpConsumedKeys &= ~bit;
                    return rc;
                }
                bool wasConsumed = (g_gpConsumedKeys & bit) != 0;
                g_gpConsumedKeys &= ~bit;
                if (wantConsume || wasConsumed) {
                    if (g_fnFinishEvent) g_fnFinishEvent(queue, ev, 1);
                    continue;
                }
                return rc;
            }
            return rc;
        }

        if (evType == AINPUT_EVENT_TYPE_MOTION && (src & AINPUT_SOURCE_CLASS_JOYSTICK) != 0 && g_origMotionGetAxis) {
            const bool menuOpen = g_gpCfg.menuOpen.load(std::memory_order_acquire);
            const int am = (!menuOpen && g_gpCfg.analogModes.load(std::memory_order_relaxed))
                         ? g_gpCfg.activeAnalogMode.load(std::memory_order_relaxed) : 0;
            const uint32_t watchedMask = g_gpCfg.openComboMask.load(std::memory_order_relaxed) |
                                         g_gpCfg.activeSlotsMask.load(std::memory_order_relaxed) |
                                         (g_gpCfg.nitroArmed.load(std::memory_order_relaxed)
                                             ? g_gpCfg.nitroMask.load(std::memory_order_relaxed) : 0u);
            const bool needHat  = menuOpen || (am >= 4 && am <= 6) ||
                                  ((watchedMask & (GP_DPAD_UP | GP_DPAD_DOWN | GP_DPAD_LEFT | GP_DPAD_RIGHT)) != 0);
            const bool needTrig = menuOpen || (am >= 1 && am <= 4) ||
                                  ((watchedMask & (GP_LT | GP_RT)) != 0);
            const bool needLeftStick  = (menuOpen && g_gpCfg.stickNav.load(std::memory_order_relaxed)) ||
                                        (am >= 1 && am <= 4);
            const bool needRightStick = (am >= 1 && am <= 4) || (am == 6);

            uint32_t hatBits = 0;
            if (needHat) {
                float hatX = g_origMotionGetAxis(ev, AMOTION_EVENT_AXIS_HAT_X, 0);
                float hatY = g_origMotionGetAxis(ev, AMOTION_EVENT_AXIS_HAT_Y, 0);
                if (hatX < -0.5f) hatBits |= GP_DPAD_LEFT;
                else if (hatX > 0.5f) hatBits |= GP_DPAD_RIGHT;
                if (hatY < -0.5f) hatBits |= GP_DPAD_UP;
                else if (hatY > 0.5f) hatBits |= GP_DPAD_DOWN;
            }
            g_gpHatBits = hatBits;

            float lt = 0.0f, rt = 0.0f;
            uint32_t trigBits = 0;
            if (needTrig) {
                lt = std::max(g_origMotionGetAxis(ev, AMOTION_EVENT_AXIS_LTRIGGER, 0),
                              g_origMotionGetAxis(ev, AMOTION_EVENT_AXIS_BRAKE, 0));
                rt = std::max(g_origMotionGetAxis(ev, AMOTION_EVENT_AXIS_RTRIGGER, 0),
                              g_origMotionGetAxis(ev, AMOTION_EVENT_AXIS_GAS, 0));
                if (lt > 0.45f) trigBits |= GP_LT;
                if (rt > 0.45f) trigBits |= GP_RT;
            }
            g_gpTrigBits = trigBits;

            float lx = 0.0f, ly = 0.0f;
            if (needLeftStick) {
                lx = g_origMotionGetAxis(ev, AMOTION_EVENT_AXIS_X, 0);
                ly = g_origMotionGetAxis(ev, AMOTION_EVENT_AXIS_Y, 0);
            }

            if (menuOpen && g_gpCfg.stickNav.load(std::memory_order_relaxed)) {
                int newDir = g_gpStickNavDir;
                float ax = std::fabs(lx), ay = std::fabs(ly);
                if (ax < 0.30f && ay < 0.30f) {
                    newDir = 0;
                } else if (ay >= ax && ay > 0.58f) {
                    newDir = (ly < 0.0f) ? GP_EV_NAV_UP : GP_EV_NAV_DOWN;
                } else if (ax > ay && ax > 0.58f) {
                    newDir = (lx < 0.0f) ? GP_EV_NAV_LEFT : GP_EV_NAV_RIGHT;
                }
                if (newDir != g_gpStickNavDir) {
                    g_gpStickNavDir = newDir;
                    if (newDir != 0 && gpNowMs() >= g_gpSuppressNavUntilMs.load(std::memory_order_relaxed)) {
                        gpEnqueueEvent(newDir, 0);
                    }
                }
            } else {
                g_gpStickNavDir = 0;
            }

            if (needRightStick) {
                float rx = g_origMotionGetAxis(ev, AMOTION_EVENT_AXIS_Z, 0);
                float ry = g_origMotionGetAxis(ev, AMOTION_EVENT_AXIS_RZ, 0);
                if (std::fabs(rx) < 0.01f && std::fabs(ry) < 0.01f) {
                    rx = g_origMotionGetAxis(ev, AMOTION_EVENT_AXIS_RX, 0);
                    ry = g_origMotionGetAxis(ev, AMOTION_EVENT_AXIS_RY, 0);
                }
                if (am <= 4) {
                    g_gpAnalog.mx.store(applyDeadzone(lx, 0.16f), std::memory_order_relaxed);
                    g_gpAnalog.my.store(applyDeadzone(-ly, 0.16f), std::memory_order_relaxed);
                    float mz = (rt > 0.08f ? rt : 0.0f) - (lt > 0.08f ? lt : 0.0f);
                    g_gpAnalog.mz.store(mz, std::memory_order_relaxed);
                }
                g_gpAnalog.lx.store(applyDeadzone(rx, 0.16f), std::memory_order_relaxed);
                g_gpAnalog.ly.store(applyDeadzone(-ry, 0.16f), std::memory_order_relaxed);
            }

            uint32_t combined = g_gpKeyBits | g_gpHatBits | g_gpTrigBits;
            bool btnConsumed = processGamepadButtons(combined, false, true, 0u);

            if (shouldSuppressGameAxes() || btnConsumed) {
                if (g_gpGameAxisActive && shouldSuppressGameAxes()) {
                    g_gpGameAxisActive = false;
                    return rc;
                }
                if (g_fnFinishEvent) g_fnFinishEvent(queue, ev, 1);
                continue;
            }
            g_gpGameAxisActive = true;
            return rc;
        }

        return rc;
    }
}

static inline bool isPointerInputEvent(const void* ev) {
    if (!ev) return false;
    if (!g_fnInputGetSource) return true;
    return (g_fnInputGetSource(ev) & 0x2) != 0;
}

static float hookedMotionGetX(const void* ev, size_t idx) {
    float v = g_origMotionGetX ? g_origMotionGetX(ev, idx) : 0.0f;
    float ox = g_touchOffX.load(std::memory_order_relaxed);
    return (ox != 0.0f && isPointerInputEvent(ev)) ? (v - ox) : v;
}

static float hookedMotionGetY(const void* ev, size_t idx) {
    float v = g_origMotionGetY ? g_origMotionGetY(ev, idx) : 0.0f;
    float oy = g_touchOffY.load(std::memory_order_relaxed);
    return (oy != 0.0f && isPointerInputEvent(ev)) ? (v - oy) : v;
}

static float hookedMotionHistX(const void* ev, size_t idx, size_t hidx) {
    float v = g_origMotionHistX ? g_origMotionHistX(ev, idx, hidx) : 0.0f;
    float ox = g_touchOffX.load(std::memory_order_relaxed);
    return (ox != 0.0f && isPointerInputEvent(ev)) ? (v - ox) : v;
}

static float hookedMotionHistY(const void* ev, size_t idx, size_t hidx) {
    float v = g_origMotionHistY ? g_origMotionHistY(ev, idx, hidx) : 0.0f;
    float oy = g_touchOffY.load(std::memory_order_relaxed);
    return (oy != 0.0f && isPointerInputEvent(ev)) ? (v - oy) : v;
}

static int32_t hookedWinGetWidth(void* win) {
    int32_t ov = g_touchWinW.load(std::memory_order_acquire);
    if (ov >= 320 && ov <= 8192) return ov;
    return g_origWinGetWidth ? g_origWinGetWidth(win) : 0;
}

static int32_t hookedWinGetHeight(void* win) {
    int32_t ov = g_touchWinH.load(std::memory_order_acquire);
    if (ov >= 180 && ov <= 8192) return ov;
    return g_origWinGetHeight ? g_origWinGetHeight(win) : 0;
}

static void applyAspectRatioFast(uintptr_t base, float ar) {
    if (!base) return;
    auto* mc = reinterpret_cast<uint8_t*>(base + OFF_MONITOR_CONFIG);
    if (ar > 0.01f) {
        float curOv = *reinterpret_cast<float*>(mc + 0x00);
        float curEf = *reinterpret_cast<float*>(mc + 0x3c);
        if (std::fabs(curOv - ar) > 0.001f || std::fabs(curEf - ar) > 0.001f) {
            *reinterpret_cast<float*>(mc + 0x00) = ar;
            *reinterpret_cast<float*>(mc + 0x3c) = ar;
            *reinterpret_cast<uint8_t*>(mc + 0x04) = 1;
        }
    } else {
        float curOv = *reinterpret_cast<float*>(mc + 0x00);
        if (curOv > 0.01f) {
            *reinterpret_cast<float*>(mc + 0x00) = 0.0f;
            *reinterpret_cast<uint8_t*>(mc + 0x04) = 1;
        }
    }
}

static inline uint64_t f2u(float f) {
    uint32_t u = 0;
    std::memcpy(&u, &f, sizeof(u));
    return static_cast<uint64_t>(u);
}

static inline float u2f(uint64_t v) {
    uint32_t u = static_cast<uint32_t>(v & 0xffffffffULL);
    float f = 0.0f;
    std::memcpy(&f, &u, sizeof(f));
    return f;
}

template <typename... Args>
static void invokeRaw(d4off::Id id, uint64_t* outRes, Args... argsIn) {
    uintptr_t fnAddr = g_natAddr[static_cast<uint16_t>(id)];
    if (!fnAddr) return;
    uint64_t argBuf[24] = {0};
    int idx = 0;
    ((argBuf[idx++] = static_cast<uint64_t>(argsIn)), ...);
    uint64_t resBuf[4] = {0};
    ScrCallContext ctx{};
    ctx.result = outRes ? outRes : resBuf;
    ctx.argCount = idx;
    ctx.args = argBuf;
    ctx.bufferCount = 0;
    auto fn = reinterpret_cast<NativeHandlerFn>(fnAddr);
    fn(&ctx);
    for (int i = 0; i < ctx.bufferCount && i < 4; ++i) {
        if (ctx.origVectors[i]) {
            ctx.origVectors[i]->x = ctx.tempVectors[i].x;
            ctx.origVectors[i]->y = ctx.tempVectors[i].y;
            ctx.origVectors[i]->z = ctx.tempVectors[i].z;
        }
    }
}

template <typename... Args>
static int32_t callInt(d4off::Id id, Args... args) {
    uint64_t res[4] = {0};
    invokeRaw(id, res, args...);
    return static_cast<int32_t>(res[0] & 0xffffffffULL);
}

template <typename... Args>
static uint32_t callU32(d4off::Id id, Args... args) {
    uint64_t res[4] = {0};
    invokeRaw(id, res, args...);
    return static_cast<uint32_t>(res[0] & 0xffffffffULL);
}

template <typename... Args>
static bool callBool(d4off::Id id, Args... args) {
    return callInt(id, args...) != 0;
}

template <typename... Args>
static float callFloat(d4off::Id id, Args... args) {
    uint64_t res[4] = {0};
    invokeRaw(id, res, args...);
    return u2f(res[0]);
}

template <typename... Args>
static ScrVec3 callVec3(d4off::Id id, Args... args) {
    uint64_t res[4] = {0};
    invokeRaw(id, res, args...);
    return ScrVec3(u2f(res[0]), u2f(res[1]), u2f(res[2]));
}

template <typename... Args>
static void callVoid(d4off::Id id, Args... args) {
    invokeRaw(id, nullptr, args...);
}

template <typename... Args>
static const void* callPtr(d4off::Id id, Args... args) {
    uint64_t res[4] = {0};
    invokeRaw(id, res, args...);
    return reinterpret_cast<const void*>(static_cast<uintptr_t>(res[0]));
}

static inline uint64_t ptrArg(const void* p) {
    return reinterpret_cast<uintptr_t>(p);
}

// ============================================================================
// Persistent Engine Feature State & Touch Control Input
// ============================================================================

struct TouchState {
    std::atomic<int>   mode{0};    // 0=none, 1=freecam, 2=noclip, 3=vehfly, 4=spooner, 5=gravgun, 6=forgegun
    std::atomic<float> mx{0.0f};
    std::atomic<float> my{0.0f};
    std::atomic<float> mz{0.0f};
    std::atomic<float> lx{0.0f};
    std::atomic<float> ly{0.0f};
    std::atomic<float> speed{1.0f};
    std::atomic<int>   actions{0};
    std::atomic<float> lookDeltaX{0.0f}; // 1:1 screen-swipe yaw delta (deg)
    std::atomic<float> lookDeltaY{0.0f}; // 1:1 screen-swipe pitch delta (deg)
};
static constexpr int TOUCH_ACT_LOOK_DELTA = 0x40000000;
static TouchState g_touch;

static inline void atomicAddFloat(std::atomic<float>& target, float delta) {
    if (delta == 0.0f) return;
    float cur = target.load(std::memory_order_relaxed);
    while (!target.compare_exchange_weak(cur, cur + delta,
                                         std::memory_order_acq_rel,
                                         std::memory_order_relaxed)) {}
}

struct LowMemoryEngine {
    static constexpr int MODE_OFF        = 0;
    static constexpr int MODE_BALANCED   = 1;
    static constexpr int MODE_AGGRESSIVE = 2;

    static constexpr uint32_t FLAG_CLEAR_HD       = 1u << 0;
    static constexpr uint32_t FLAG_CLEAN_VFX_RING = 1u << 1;
    static constexpr uint32_t FLAG_CLEAN_VFX_WIDE = 1u << 2;
    static constexpr uint32_t FLAG_RELEASE_AUDIO  = 1u << 3;
    static constexpr uint32_t FLAG_MALLOPT_PURGE  = 1u << 4;
    static constexpr uint32_t FLAG_SYNC_ENGINE    = 1u << 5;
    static constexpr uint32_t FLAG_WARDROBE       = 1u << 6;

    // Android publishes a single request. Only the game thread mutates the
    // active quota, step and temporary ceiling, including their expiry.
    static constexpr uint32_t FLAG_TRIM_1 = 1u << 7;
    static constexpr uint32_t FLAG_TRIM_2 = 1u << 8;
    static constexpr uint32_t FLAG_TRIM_3 = 1u << 9;
    std::atomic<int>      mode{MODE_OFF};
    std::atomic<bool>     heavyPlayer{false};
    std::atomic<bool>     releaseEmptyVkSlabs{false};
    std::atomic<int>      pendingEvictQuota{0};
    std::atomic<int>      pendingEvictPerFrame{4};
    std::atomic<uint32_t> pendingFlags{0};
    std::atomic<int>      tempCeilingPct{100};
    std::atomic<int64_t>  tempCeilingUntilMs{0};
    std::atomic<int64_t>  lastTrimMs{0};
    std::atomic<int>      lastTrimSeverity{0};

    // Main-script-thread-only cached engine originals & cadence state
    bool     origStreamSaved = false;
    size_t   origVirtAvail = 0;
    size_t   origPhysAvail = 0;
    int      appliedCeilingPct = 100;
    int      appliedMode = MODE_OFF;
    int      lastCheckFrame = -9999;
    int      lastHdFrame = -9999;
    int      lastPurgeFrame = -9999;
    std::atomic<int64_t> lastPurgeMs{0};
    int64_t  lastTickMs = 0;
    int      emaFrameMs10 = 333; // 33.3 ms fixed-point EMA (x10)
    int      nextCheckInterval = 20;
    int      deferredStressCount = 0;
    int      lastPressurePct = 0;
    int      evictionsSincePurge = 0;
    int      lastWorldProbeFrame = -9999;
    int      lastTransitionProbeFrame = -9999;
    int      transitionGraceUntilFrame = -9999;
    bool     cachedInTransition = false;
    bool     worldReady = false;
    ScrVec3  lastClearPos{};
    bool     hasClearPos = false;

    static int64_t nowMs() {
        return std::chrono::duration_cast<std::chrono::milliseconds>(
            std::chrono::steady_clock::now().time_since_epoch()).count();
    }

    static int mapTrimSeverity(int level) {
        if (level == 15 || level >= 80) return 3; // RUNNING_CRITICAL / COMPLETE
        if (level == 10 || (level >= 40 && level < 80)) return 2; // RUNNING_LOW / BACKGROUND / MODERATE
        if (level == 5 || level == 20) return 1;  // RUNNING_MODERATE / UI_HIDDEN
        return 0;
    }

    static void purgeAllocatorHeap() {
#ifdef M_PURGE
        mallopt(M_PURGE, 0);
#else
        mallopt(-101, 0);
#endif
    }

    // Reserve the purge before invoking the allocator. The background sampler
    // and the game thread must not start adjacent purges for the same spike.
    bool claimPurge(int64_t now, int64_t gap) {
        int64_t previous = lastPurgeMs.load(std::memory_order_relaxed);
        if (previous > 0 && now - previous < gap) return false;
        return lastPurgeMs.compare_exchange_strong(previous, now, std::memory_order_acq_rel);
    }

    // Unified single-path allocator purge: updates lastPurgeFrame/lastPurgeMs and prevents
    // back-to-back or same-frame duplicate mallopt(M_PURGE) pauses on the main game thread.
    bool performAllocatorPurge(int frame, bool forceCritical) {
        if (!forceCritical && lastPurgeFrame >= 0 && frame >= lastPurgeFrame &&
            (frame - lastPurgeFrame) < 180) {
            return false;
        }
        const int64_t gap = (heavyPlayer.load(std::memory_order_relaxed) || !forceCritical) ? 1500 : 1;
        if (!claimPurge(nowMs(), gap)) return false;
        lastPurgeFrame = frame;
        evictionsSincePurge = 0;
        purgeAllocatorHeap();
        return true;
    }

    bool hasPendingWork() const {
        int m = mode.load(std::memory_order_relaxed);
        return m > MODE_OFF ||
               m != appliedMode ||
               pendingEvictQuota.load(std::memory_order_relaxed) > 0 ||
               pendingFlags.load(std::memory_order_relaxed) != 0 ||
               tempCeilingPct.load(std::memory_order_relaxed) < 100;
    }

    void setMode(int newMode) {
        if (newMode < MODE_OFF) newMode = MODE_OFF;
        if (newMode > MODE_AGGRESSIVE) newMode = MODE_AGGRESSIVE;
        mode.store(newMode, std::memory_order_release);
        pendingFlags.fetch_or(FLAG_SYNC_ENGINE, std::memory_order_acq_rel);
        lastCheckFrame = -9999;
        lastHdFrame = -9999;
        lastPurgeFrame = -9999;
        lastTickMs = 0;
        nextCheckInterval = 20;
        deferredStressCount = 0;
        evictionsSincePurge = 0;
    }

    // Safe to invoke from Android UI / Binder thread (zero blocking I/O, lock-free atomics)
    void onTrimMemory(int level);
    uint32_t beginTrim(int sev, int curMode);
    void applyEngineParams(uintptr_t base, int curMode, int effectivePct);
    void onAssetChurnEvent();
    void cleanVfxDistant(int ped, bool includeWide);
    void tick(int frame);
};
static LowMemoryEngine g_lowMem;

struct ScenePlacement { int kind; uint32_t model; float v[6]; };

// Only the game thread touches these fixed-size observations. A stream-in may
// briefly report the old drawable, a missing prop, or the default texture.
struct WardWatch {
    int drawable = -1, texture = -1;
    uint32_t since = 0, last = 0, selected = 0;
    uint8_t attempts = 0;
    bool sampled = false, recent = false;

    void select(uint32_t now) {
        *this = {};
        selected = now;
        recent = true;
    }

    bool pending(uint32_t now) const { return recent && now - selected < 1500u; }

    bool repairDue(uint32_t now, int d, int t, bool matches) {
        if (!pending(now) || matches) recent = false;
        if (!sampled || now - last > 1800u || d != drawable || t != texture) {
            sampled = true;
            since = now;
            drawable = d;
            texture = t;
        }
        last = now;
        if (matches) {
            // One good read between two reverts must not replenish the retry budget.
            if (now - since >= 10000u) attempts = 0;
            return false;
        }
        if (pending(now) || now - since < (attempts ? 2000u : 400u)) return false;
        sampled = false;
        return true;
    }
};

struct EngineState {
    std::atomic<float> aspectRatio{0.0f};

    // Spawn-at-player-position & Garage-saving tracker (Default: AtPlayer=ON, Persistent=OFF)
    std::atomic<bool> spawnAtPlayerPos{true};
    std::atomic<bool> spawnPersistent{false};
    int spawnWatchFrames = 0;
    ScrVec3 spawnSnapPos{};
    float spawnSnapHdg = 0.0f;
    int spawnPrevVeh = 0;
    int lastHandledSpawnVeh = 0;
    uintptr_t spawnPrevPtrs[128]{};
    int spawnPrevPtrCount = 0;
    int spawnSettleVeh = 0;
    uint32_t spawnSettleModel = 0;
    int spawnOwnerPed = 0;
    uint32_t spawnOwnerModel = 0;
    uint32_t spawnPrevModel = 0;
    int spawnSettleFrames = 0;

    // Continuous modes
    int topDownCam = -1;
    int topDownStartFrame = -1;
    bool topDownRendered = false;
    bool topDownConfirmed = false;
    float topDownCurHeight = 36.0f;
    bool freeCamOn = false;
    int  freeCamHandle = -1;
    ScrVec3 freeCamPos{};
    float freeCamPitch = 0.0f;
    float freeCamYaw = 0.0f;
    int  freeCamFocusTick = 0;

    bool noClipOn = false;
    ScrVec3 noClipPos{};
    float noClipYaw = 0.0f;
    float noClipPitch = 0.0f;
    int   noClipEnt = 0;

    bool vehFlyOn = false;

    bool spoonerOn = false;
    bool spoonerCamOn = false;     // Built-in Spooner FreeCam (Menyoo PC style)
    bool spoonerObjMode = false;   // false=CAM (fly FreeCam & carry grabbed entity), true=OBJ (precision move/rotate)
    bool spoonerGrabbed = false;   // Carrying spoonerEnt smoothly in front of FreeCam
    bool spoonerCarryNoColl = false;
    float spoonerDist = 10.0f;
    int  spoonerEnt = 0;
    bool spoonerFrozen = false;
    bool spoonerEntInvinc = false;
    bool spoonerEntInvis = false;
    bool spoonerEntNoGrav = false;
    bool spoonerEntNoColl = false;
    bool spoonerEntAttached = false;
    std::vector<int> spoonerSpawned;
    std::vector<ScenePlacement> scene;
    std::vector<int> sceneNew;
    uint32_t sceneRequest=0;
    int sceneTicks=0, sceneResult=0;

    // Separate Gravity Gun (mode 5) & Forge Gun (mode 6) states!
    bool gravGunOn = false;
    int  gravEnt = 0;
    float gravDist = 8.5f;

    bool forgeGunOn = false;
    int  forgeEnt = 0;
    float forgeDist = 9.0f;
    ScrVec3 forgeRot{};

    // Special Weapons
    bool magnetGunOn = false;
    bool revivalGunOn = false;
    bool kaboomGunOn = false;
    bool oneHitKillOn = false;
    bool autoKillEnemiesOn = false;
    bool triggerBotOn = false;
    bool forceGunOn = false;
    bool soulSwitchGunOn = false;
    int  triggerFxGunMode = 0; // 0=off, 1=firework, 2=sparks, 3=clown, 4=alien
    uint32_t bulletSwapHash = 0;
    uint32_t pedShooterHash = 0;
    int      pedShooterHeritagePreset = 0;
    uint32_t vehShooterHash = 0;
    int  shooterCooldown = 0;
    bool infAmmoOn = false;
    bool invisWeapOn = false;
    int  lastInvisWeapEnt = 0;

    // Player proofs & extras
    bool proofBullet = false;
    bool proofFire = false;
    bool proofExplosion = false;
    bool proofCollision = false;
    bool proofMelee = false;
    bool proofDrown = false;
    bool tinyPedOn = false;
    int       tinyPedHandle = 0;
    uintptr_t tinyPedPtr = 0;
    uintptr_t tinyOrigCapsule = 0;
    uint16_t  tinyOrigSeed = 0;
    bool freezePlayerOn = false;
    bool scubaBreathOn = false;
    bool fastRegenOn = false;
    bool noHeadshotOn = false;
    int  lastPedStateApplied = 0;
    bool supermanOn = false;
    bool ghostRiderOn = false;
    int  ghostRiderPed = 0;
    int  ghostRiderVeh = 0;
    int  ghostPedFx[6] = {0, 0, 0, 0, 0, 0};
    int  ghostVehFx[6] = {0, 0, 0, 0, 0, 0};
    bool superSwimOn = false;
    bool seatbeltOn = false;
    bool noRagdollOn = false;
    bool seatbeltBlockedRagdoll = false;

    // Vehicle extras
    bool rainbowNeonOn = false;
    bool vehReduceGripOn = false;
    bool vehInfRocketOn = false;
    float torqueMult = 1.0f;
    float powerMult = 0.0f;
    int   lastPowerVeh = 0;
    float lastPowerApplied = 0.0f;
    int neonHueTick = 0;
    int neonVehicle = 0;
    uint32_t neonModel = 0;
    int neonMask = 0, neonR = 0, neonG = 0, neonB = 0;
    bool neonSupported = false;

    // World / Time / HUD / PTFX extras
    bool empModeOn = false;
    bool riotModeOn = false;
    bool freezePedsOn = false;
    bool fireworksOn = false;
    bool meteorsOn = false;
    bool jumpAroundOn = false;
    bool hideRadarOn = false;
    bool hideFullHudOn = false;
    bool mobileRadioOn = false;
    bool bigMapOn = false;
    bool syncSysClockOn = false;

    // Audited base-trainer replacements (Forcefield, Drift/Slidy, Cruise, Tow, ChildLocks, Mass, Water, Jump, RapidFire, Burn, Underwater, Ignored)
    int   forcefieldMode = 0; // 0=Off, 1=Push Out, 2=Destroy
    bool  vehSlidyTyresOn = false;
    int   lastDriftVeh = 0;
    bool  cruiseOn = false;
    float cruiseSpeed = 0.0f;
    int   cruiseVeh = 0;
    bool  towModeOn = false;
    int   towedVeh = 0;
    int   towHostVeh = 0;
    bool  towPrevHorn = false;
    bool  childLocksOn = false;
    int   childLocksVeh = 0;
    bool  increasedMassOn = false;
    int   massVeh = 0;
    uintptr_t massVehPtr = 0;
    float massOrigVal = 0.0f;
    bool  driveOnWaterOn = false;
    int   waterPlatformObj = 0;
    float waterPlatformTopZ = 1.45f;
    bool  waterPlatformHidden = false;
    int   vehJumpMode = 0; // 0=Off, 1=Tap, 2=Hold
    bool  vehJumpPrevHorn = false;
    int   vehJumpCooldown = 0;
    bool  rapidFireOn = false;
    int   rapidFireCooldown = 0;
    bool  burnModeOn = false;
    int   burnFx[3] = {0, 0, 0};
    int   burnPed = 0;
    bool  walkUnderwaterOn = false;
    bool  ignoredByAllOn = false;
    bool  ignorePedOn = false;
    bool  neverWantedOn = false;
    bool  freezeWantedOn = false;
    int   frozenWantedLevel = 0;
    bool  noRestrictedAreasOn = false;

    // Safe Wardrobe active slot tracking (Component Texture / Prop Texture / Freemode Head & Hair Tint)
    int   wardActiveComp = 11;
    int   wardActiveProp = 0;
    int   wardFreemodeHead = 0;
    int   wardFreemodeHairTint = 2;
    int   wardHeadBlendPed = 0;
    uint32_t wardLastLoggedModel = 0;
    int      pendingPedAppearFrames = 0;
    uint32_t pendingPedAppearHash = 0;
    int      pendingPedAppearPreset = 0;
    bool     pendingPedAppearKeepWard = false;

    // Wardrobe anti-auto-remove guard (blocks GTA V TakeOffParachutePack / TakeOffScubaGear /
    // SetPedInVehicle head-prop stripping / KnockOffProps & restores silent script/engine reverts)
    uint32_t wardPinModelHash = 0;
    bool     wardPinActive = false;
    bool     wardPinHasComp = false;
    bool     wardPinHasProp = false;
    bool     wardPinCompSet[12] = {};
    int      wardPinCompD[12] = {};
    int      wardPinCompT[12] = {};
    WardWatch wardCompWatch[12] = {};
    bool     wardPinPropSet[5] = {}; // 0..4 => prop anchors {0, 1, 2, 6, 7}
    int      wardPinPropD[5] = {};
    int      wardPinPropT[5] = {};
    WardWatch wardPropWatch[5] = {};
    int      wardPinLastPed = 0;
    bool     wardPauseGuard = false;

    // Non-story ped Wasted & Busted auto-restore guard (prevents respawn_controller infinite loading & fall-through!)
    uint32_t savedStoryModel = 0;     // Last Story protagonist (player_zero / player_one / player_two)
    uint32_t activeCustomModel = 0;   // Non-story / mod ped hash to auto-restore after respawn (0 = disarmed, 0 idle cost)
    int      activeHeritagePreset = 0;// 0=none, 1=Claude, 2=Niko, 3=John Marston, 4=Misty (complete Freemode heritage body)
    int      respawnGuardState = 0;   // 0=armed, 1=preload+wait_fadeout, 2=wait_scene_end(+anti-stuck), 3=restore_custom, 4=stabilize_ground, 5=layer2_stream_wait
    int      respawnStateTicks = 0;
    int      respawnFadedInTicks = 0;
    int      respawnStableTicks = 0;
    int64_t  respawnStateStartMs = 0;
    int64_t  respawnNoSceneStartMs = 0;
    int64_t  respawnFadedInStartMs = 0;
    int64_t  respawnLastTickMs = 0;
    bool     respawnWasBusted = false;
    bool     respawnSawFadedOut = false;
    bool     respawnLayer2Frozen = false;
    bool     respawnLayer2LoadScene = false;
    bool     respawnPreRequested = false;
    ScrVec3  respawnEventPos{};
    ScrVec3  respawnSafePos{};        // Verified hospital/police ground surface position
    float    respawnSafeHdg = 0.0f;
    float    respawnFootOff = 1.0f;   // Capsule/model ground-to-root Z clearance for active custom ped
    int      respawnRescues = 0;
    int      respawnFrozenWait = 0;
    std::atomic<bool> snowOnTerrain{false};
    int  loopPtfxMode = 0; // 0=off, 1..6
    int  pendingPtfxMode = 0;
    int  pendingPtfxTicks = 0;
    // Non-blocking animation dict request & cleanup state (0 CPU when idle)
    std::string pendingAnimDict;
    std::string pendingAnimName;
    int         pendingAnimFlags = 1;
    int         pendingAnimTicks = 0;
    std::string loadedAnimDict;
    float customVehDensity = -1.0f; // <0 = untouched
    float customPedDensity = -1.0f; // <0 = untouched

    std::vector<int> frozenPeds;
    ScrVec3 lastImpact{};
    bool hasLastImpact = false;

    // Pending async model / anim / cutscene / ptfx requests
    uint32_t pendingSpawnHash = 0;
    int      pendingSpawnType = 0; // 1=obj, 2=veh, 3=ped, 4=clone_veh, 5=player_model, 6=trainer_veh
    int      pendingSpawnHeritagePreset = 0;
    int      pendingSpawnTicks = 0;
    int      pendingCloneSrc = 0;
    uint32_t pendingSpawnFlags = 0; // bit0=autoSit, bit1=deleteOld, bit2=invincible, bit3=preUpgraded, bit4=persistent

    // Synced Spooner Settings (spn_set_dyn / spn_set_freeze / spn_set_invinc / spn_set_still)
    bool     spnSpawnDynamic = false;
    bool     spnFreezeOnMove = true;
    bool     spnSpawnInvinc = false;
    bool     spnSpawnStillPeds = true;

    std::string pendingWalkClip;
    int         pendingWalkTicks = 0;

    // Pending async weapon streaming & clean resource release (prevents invisible gun / shoot lock / crash)
    uint32_t pendingWeaponHash = 0;
    uint32_t pendingWeaponModel = 0;
    int      pendingWeaponAmmo = 0;
    int      pendingWeaponTicks = 0;
    int64_t  pendingWeaponStartMs = 0;
    uint32_t releaseWeaponAssetHash = 0;
    int      releaseWeaponAssetTicks = 0;

    std::string pendingCutscene;
    int         pendingCutsceneTicks = 0;

    // Camera extras: Cinematic Camera (in-vehicle native + on-foot smooth cinematic) & Stop Camera Shake
    bool  cinematicCamOn = false;
    int   cinematicCamHandle = -1;
    int   cinematicCamShotIdx = 0;
    int   cinematicCamShotTicks = 0;
    float cinematicCamAngle = 0.0f;
    ScrVec3 cinematicCamPos{};
    bool  cinematicCamHasPos = false;
    bool  noCamShakeOn = false;

    // Cutscene world/IPL/interior streaming state machine (non-blocking, tick-driven)
    // 0=idle, 1=wait_request, 2=load_secondary, 3=load_primary, 4=wait_interior, 5=playing
    int         cutState = 0;
    int         cutTicks = 0;
    int         cutMinTicks = 0;
    int         cutLastSec = -1;
    int         cutWaitInteriorId = 0;
    bool        cutHasFocus = false;
    bool        cutHasSecondary = false;
    bool        cutNeedsNY = false;
    ScrVec3     cutPrimaryPos{};
    ScrVec3     cutSecondaryPos{};
    ScrVec3     cutFocusPos{};
    std::vector<ScrVec3>     cutSectionOrigins;
    std::vector<int>         cutPinnedInteriors;
    std::vector<const char*> cutTempIpls;

    int lastStatusFrame = 0;
    int lastFxFrame = 0;
    int lastFrame = -1;
    int lastMainPersistFrame = 0;

    // Nitrous system + New Speedometer HUD telemetry
    bool  speedoHudOn = false;
    bool  nitroOn = false;
    int   nitroLevel = 0;       // 0=Street, 1=Race, 2=Overdrive
    int   nitroColorIdx = 0;    // 0..8 (Blue..White)
    int   nitroCtrlMode = 0;    // 0=Hold Toggle, 1=Touch Toggle
    float nitroCharge = 1.0f;   // 0.0..1.0
    float nitroIntensity = 0.0f;// 0.0..1.0 smooth ramp
    float nitroRechargeDelay = 0.0f;
    bool  nitroToggleLatched = false;
    bool  nitroWaitRelease = false;
    uint32_t nitroLastToggleSeq = 0;
    uint32_t nitroLastCfgSeq = 0;
    int   nitroActiveVeh = 0;
    int   nitroLastDriverVeh = 0;
    bool  nitroBoostSoundOn = false;
    float nitroLastTopPct = -999.0f;
    int   nitroLastAppliedColor = -1;
    int   nitroLastAppliedLevel = -1;
    int   nitroPtfxReqFrame = -200;
    bool  nitroUsingCoreFallback = false;
    int   nitroFxCount = 0;
    int   nitroFxHandles[8] = {};
    int   nitroUiCheckFrame = -100;
    bool  nitroCachedPaused = false;
    bool  nitroCachedFaded = false;

    // Non-blocking multi-frame streaming Teleport Engine (zero blur, zero crash, zero idle cost)
    // 0=idle, 1=fade_out, 2=stream_scene+collision+ground+interior, 3=hd_settle, 4=post_landing_shield
    int     tpState = 0;
    int     tpTargetEnt = 0;
    int     tpTargetPed = 0;
    float   tpX = 0.0f;
    float   tpY = 0.0f;
    float   tpZ = 0.0f;
    float   tpLoadZ = 0.0f;
    float   tpHeading = -1.0f;
    bool    tpFindGround = false;
    bool    tpIsIpl = false;
    bool    tpIsSkyOrWater = false;
    bool    tpDidFade = false;
    bool    tpWaitingUnpause = false;
    bool    tpFadeInGuard = false;
    int     tpFadeInRetryFrames = 0;
    bool    tpStartedLoadScene = false;
    bool    tpSetHdArea = false;
    bool    tpWasFrozen = false;
    bool    tpGroundResolved = false;
    bool    tpLandedOnWater = false;
    int     tpProbeIdx = 0;
    int     tpProbeCooldown = 0;
    int     tpSettleFrames = 0;
    int     tpShieldFrames = 0;
    int     tpShieldFreezeFrames = 0;
    int     tpPinnedInterior = 0;
    int     tpWaitInteriorId = 0;
    int64_t tpStartMs = 0;
    int64_t tpStageMs = 0;
    int64_t tpLastTickMs = 0;
    int64_t tpMaxWaitMs = 4000;
    bool    tpGunOn = false;

    // Weapon loadout persistence across Soul-Switch Gun / body & character swaps
    d4persist::WeaponLoadoutSnapshot savedWeaponLoadout{};
    int      weapRestoreGuardFrames = 0;
    int      weapRestoreGuardPed = 0;
    int      soulLastPed = 0;
    uint32_t soulLastSelectedWpn = 0;
    int      soulLastInvCount = -1;
    bool     soulWasSwitching = false;

    // Persistent Personal Vehicle (PV Options: Remember / TP Into / Bring)
    bool     pvLoadedOnce = false;
    bool     pvHasSaved = false;
    d4persist::SavedPersonalVehicleV1 pvRec{};
    int      pvLiveHandle = 0;
    int      pvPendingAction = 0;     // 0=none, 1=tp_to, 2=bring
    int      pvPendingTicks = 0;
    bool     pvPendingWaitTp = false;
    bool     pvPendingSeatAfterTp = false;
    bool     pvWasInLiveVeh = false;
    std::string pvDirPath;
};
static EngineState g_st;

struct CmdItem {
    std::string cmd;
    std::string reply;
    bool done = false;
    bool sync = false;
    std::atomic<bool> expired{false};
    std::mutex mu;
    std::condition_variable cv;
};
static std::mutex g_qMu;
static std::deque<std::shared_ptr<CmdItem>> g_queue;
static std::shared_ptr<CmdItem> g_pendingWeaponCmd;
static std::atomic<int> g_qCount{0};
static std::atomic<bool> g_hasTrainerContinuous{false};
static std::atomic<bool> g_hasContinuous{false};
static std::atomic<bool> g_wantedThreadGuard{false};

static inline void syncPoliceIgnoreAndDispatch(int player) {
    bool suppressPolice = g_st.neverWantedOn || (g_st.freezeWantedOn && g_st.frozenWantedLevel == 0);
    bool policeIgnore = g_st.ignoredByAllOn || suppressPolice;
    callVoid(d4off::SET_POLICE_IGNORE_PLAYER, player, policeIgnore ? 1 : 0);
    callVoid(d4off::SET_DISPATCH_COPS_FOR_PLAYER, player, suppressPolice ? 0 : 1);
}

static inline void syncPedestrianIgnore(int player, bool clearActiveShocking) {
    bool pedIgnore = g_st.ignoredByAllOn || g_st.ignorePedOn;
    callVoid(d4off::SET_IGNORE_LOW_PRIORITY_SHOCKING_EVENTS, player, pedIgnore ? 1 : 0);
    callVoid(d4off::SET_PLAYER_CAN_BE_HASSLED_BY_GANGS, player, pedIgnore ? 0 : 1);
    callVoid(d4off::SET_BLOCKING_OF_NON_TEMPORARY_EVENTS_FOR_AMBIENT_PEDS_THIS_FRAME, pedIgnore ? 1 : 0);
    if (pedIgnore) {
        if (clearActiveShocking) {
            callVoid(d4off::REMOVE_ALL_SHOCKING_EVENTS, 1); // leaveScripted=true: preserves mission events
        }
        callVoid(d4off::SUPPRESS_SHOCKING_EVENTS_NEXT_FRAME);
        callVoid(d4off::SUPPRESS_AGITATION_EVENTS_NEXT_FRAME);
    }
}

static bool hasAnyProof() {
    return g_st.proofBullet || g_st.proofFire || g_st.proofExplosion ||
           g_st.proofCollision || g_st.proofMelee || g_st.proofDrown ||
           g_st.scubaBreathOn || g_st.burnModeOn || g_st.walkUnderwaterOn || g_st.forcefieldMode == 2;
}

static inline bool isRespawnInProgress() {
    int s = g_st.respawnGuardState;
    return (s == 1 || s == 2 || s == 3 || s == 5);
}

static inline bool isTeleportInProgress() {
    int s = g_st.tpState;
    return (s == 1 || s == 2 || s == 3);
}

static void abortSafeTeleport(bool fadeInIfNeeded, bool sceneTakeover = false);

static void refreshContinuousFlag() {
    bool trainerCont =
             g_st.topDownCam != -1 || g_st.spawnWatchFrames > 0 || g_st.spawnSettleFrames > 0 ||
             g_st.pvPendingAction != 0 || g_st.pvPendingSeatAfterTp || g_st.pvLiveHandle != 0 ||
             g_st.tpState != 0 || g_st.tpGunOn ||
             g_st.freeCamOn || g_st.noClipOn || g_st.vehFlyOn || g_st.spoonerOn ||
             g_st.gravGunOn || g_st.forgeGunOn || g_st.magnetGunOn ||
             g_st.revivalGunOn || g_st.kaboomGunOn || g_st.oneHitKillOn ||
             g_st.autoKillEnemiesOn || g_st.triggerBotOn || g_st.forceGunOn ||
             g_st.soulSwitchGunOn || g_st.weapRestoreGuardFrames > 0 || g_st.triggerFxGunMode != 0 ||
             g_st.bulletSwapHash != 0 || g_st.pedShooterHash != 0 ||
             g_st.vehShooterHash != 0 || g_st.invisWeapOn ||
             g_st.infAmmoOn || g_st.rapidFireOn ||
             g_st.forcefieldMode != 0 || g_st.burnModeOn ||
             g_st.walkUnderwaterOn || g_st.ignoredByAllOn || g_st.ignorePedOn || g_st.ignorePedOn ||
        g_st.neverWantedOn || g_st.freezeWantedOn ||
             g_st.neverWantedOn || g_st.freezeWantedOn ||
             g_st.activeCustomModel != 0 || g_st.respawnGuardState != 0 ||
             g_st.vehReduceGripOn || g_st.vehSlidyTyresOn ||
             g_st.cruiseOn || g_st.towModeOn || g_st.childLocksOn ||
             g_st.increasedMassOn || g_st.driveOnWaterOn || g_st.vehJumpMode != 0 ||
             hasAnyProof() || g_st.tinyPedOn ||
             g_st.scubaBreathOn || g_st.noHeadshotOn || g_st.freezePlayerOn ||
             g_st.supermanOn || g_st.ghostRiderOn ||
             g_st.seatbeltOn || g_st.rainbowNeonOn || g_st.vehInfRocketOn ||
             g_st.freezePedsOn ||
             g_st.fireworksOn || g_st.meteorsOn || g_st.jumpAroundOn ||
             g_st.hideRadarOn || g_st.hideFullHudOn || g_st.bigMapOn ||
             g_st.cinematicCamOn || g_st.noCamShakeOn ||
             g_st.syncSysClockOn || g_st.snowOnTerrain.load(std::memory_order_relaxed) ||
             g_st.loopPtfxMode != 0 || g_st.pendingPtfxMode > 0 ||
             !g_st.pendingAnimDict.empty() ||
             g_st.customVehDensity >= 0.0f || g_st.customPedDensity >= 0.0f ||
             !g_st.scene.empty() || g_st.pendingSpawnHash != 0 || g_st.pendingPedAppearFrames > 0 || !g_st.pendingWalkClip.empty() ||
             g_st.wardPinActive ||
             g_st.pendingWeaponHash != 0 || g_st.releaseWeaponAssetHash != 0 ||
             !g_st.pendingCutscene.empty() || g_st.cutState != 0 ||
             std::fabs(g_st.torqueMult - 1.0f) > 0.05f ||
             std::fabs(g_st.powerMult) > 0.5f ||
             g_st.speedoHudOn || g_st.nitroOn || g_st.nitroIntensity > 0.005f || g_st.nitroFxCount > 0;
    g_hasTrainerContinuous.store(trainerCont, std::memory_order_release);
    g_hasContinuous.store(trainerCont || g_lowMem.hasPendingWork(), std::memory_order_release);
    g_wantedThreadGuard.store(
        g_st.neverWantedOn || g_st.freezeWantedOn || g_st.noRestrictedAreasOn,
        std::memory_order_release);

    int am = 0;
    if (g_st.spoonerOn) am = 4;
    else if (g_st.freeCamOn) am = 1;
    else if (g_st.noClipOn) am = 2;
    else if (g_st.vehFlyOn) am = 3;
    else if (g_st.gravGunOn) am = 5;
    else if (g_st.forgeGunOn) am = 6;
    int prevAm = g_gpCfg.activeAnalogMode.exchange(am, std::memory_order_release);
    if (am == 0 && prevAm != 0) {
        g_gpAnalog.mx.store(0.0f, std::memory_order_relaxed);
        g_gpAnalog.my.store(0.0f, std::memory_order_relaxed);
        g_gpAnalog.mz.store(0.0f, std::memory_order_relaxed);
        g_gpAnalog.lx.store(0.0f, std::memory_order_relaxed);
        g_gpAnalog.ly.store(0.0f, std::memory_order_relaxed);
        g_gpAnalog.actions.store(0, std::memory_order_relaxed);
        g_gpAnalog.holdActions.store(0, std::memory_order_relaxed);
        g_gpAnalog.speed.store(1.0f, std::memory_order_relaxed);
        g_gpAnalog.speedModified.store(false, std::memory_order_relaxed);
        g_gpCfg.gravHolding.store(false, std::memory_order_relaxed);
        g_gpCfg.forgeHolding.store(false, std::memory_order_relaxed);
    }
}

static inline bool isAnyFreeCamActive() {
    return (g_st.freeCamOn || (g_st.spoonerOn && g_st.spoonerCamOn)) && g_st.freeCamHandle != -1;
}

static inline float deg2rad(float d) { return d * 0.017453292519943295f; }

static ScrVec3 rotToDir(float pitchDeg, float yawDeg) {
    float p = deg2rad(pitchDeg);
    float z = deg2rad(yawDeg);
    float cp = std::cos(p);
    return ScrVec3(-std::sin(z) * cp, std::cos(z) * cp, std::sin(p));
}

// ============================================================================
// Nitrous System (3 Smooth Boost Levels + True RGB Colored Exhaust Flames)
// + Lock-Free Shared-Memory HUD Telemetry (Speedometer + Nitro Bar/Button)
// Zero allocations per frame; zero CPU when both Nitrous & Speedometer are OFF.
// ============================================================================
struct D4NitroHudShm {
    uint32_t magic;          // +0x00: 0x44344E48 ('D4NH')
    uint32_t version;        // +0x04: 2 (96-byte Pure Telemetry layout)
    uint32_t flags;          // +0x08: bit0=inVeh bit1=isDriver bit2=paused bit3=dead bit4=nitroActive bit5=faded
    int32_t  speedKmh;       // +0x0C
    int32_t  speedMph;       // +0x10
    float    nitroCharge;    // +0x14: 0..1
    float    nitroIntensity; // +0x18: 0..1
    uint32_t seq;            // +0x1C
    uint32_t wantTelemetry;  // +0x20: bit0=speedoOn, bit1=nitroOn (written by :trainer)
    uint32_t nitroPressed;   // +0x24: 0/1 button held (written by :trainer)
    uint32_t nitroConfig;    // +0x28: level(0..4)[0:2] | color(0..8)[3:6] | enabled[7] | touchToggle[8]
    uint32_t nitroToggleSeq; // +0x2C: incremented on tap in Touch Toggle mode
    uint32_t nitroToggleOn;  // +0x30: 0/1 current latched Touch Toggle state (written by :game)
    uint32_t nitroGpMask;    // +0x34: gamepad button bitmask for Nitrous (0=Disabled, default GP_L3)
    uint32_t touchAbortSeq;  // +0x38: incremented on player death/arrest to auto-dismiss Spooner/FreeCam Touch HUD
    uint32_t cfgSeq;         // +0x3C: monotonic config sequence from :trainer (prevents out-of-order ONEWAY reverts)
    float    vehRpm;         // +0x40: 0.0..1.0 live engine RPM ratio (CVehicle::m_Transmission.m_fRevRatio)
    int32_t  vehGear;        // +0x44: -1=N, 0=R, 1..10=forward gear (CVehicle::m_Transmission.m_nGear)
    int32_t  vehEngPct;      // +0x48: 0..100 live engine health % (CVehicleDamage::m_fEngineHealth / 10)
    int32_t  vehHandle;      // +0x4C: current vehicle handle (triggers per-vehicle MAX/0-100 reset on swap)
    uint32_t reserved[4];    // +0x50..0x5F: reserved padding
};
static_assert(sizeof(D4NitroHudShm) == 96, "D4NitroHudShm must be 96 bytes");

// HDR-calibrated pure flame RGBs (0xRRGGBB): minimal secondary bleed so GTA V's HDR emissive + bloom
// renders every one of the 9 NOS Colors accurately without washing Red->Pink, Blue->Cyan, Orange->Yellow, etc.
static constexpr uint32_t kNitroColorsRgb[9] = {
    0x0848FFU, // 0: Blue (default — deep electric blue)
    0x00F0FFU, // 1: Cyan
    0x9000FFU, // 2: Purple (pure vivid violet)
    0xFF0606U, // 3: Red (pure crimson flame)
    0xFF4200U, // 4: Orange (rich fiery orange)
    0xFFE800U, // 5: Yellow (pure bright yellow)
    0x08FF18U, // 6: Green (pure neon green)
    0xFF0898U, // 7: Pink (vivid hot pink/magenta)
    0xFFFFFFU  // 8: White (pure bright white)
};

struct NitroLevelSpec {
    float topSpeedPct;
    float cheatPower;
    float extraAccel;
    float maxSpeedMult;
    float drainPerSec;
    float flameScale;
};

static constexpr NitroLevelSpec kNitroLevels[5] = {
    {  22.0f, 1.25f,  4.8f, 1.22f, 0.16f, 0.72f }, // 1 STREET    (~+20%, smooth ~6.2s tank)
    {  42.0f, 1.50f,  9.5f, 1.42f, 0.25f, 0.96f }, // 2 RACE      (~+40%, punchy ~4.0s tank)
    {  72.0f, 1.85f, 16.5f, 1.72f, 0.38f, 1.22f }, // 3 OVERDRIVE (~+70%, intense ~2.6s tank)
    { 100.0f, 2.40f, 25.0f, 2.00f, 0.50f, 1.48f }, // 4 HYPER     (+100%, blistering ~2.0s tank)
    { 150.0f, 3.10f, 36.0f, 2.50f, 0.65f, 1.75f }  // 5 EXTREME   (+150%, maximum thrust ~1.5s tank)
};

static constexpr int MAX_NITRO_FX = 8;
using PtxuColourUpdateFn   = void (*)(void*, void*);
using PtfxRegisterLightFn  = void (*)(void*, void*);
static PtxuColourUpdateFn     g_origPtxuColourUpdate = nullptr;
static PtfxRegisterLightFn    g_origPtfxRegisterLight = nullptr;
static std::atomic<bool>      g_nitroPtfxHooked{false};
static std::atomic<bool>      g_nitroLightHooked{false};
static std::atomic<bool>      g_nitroFxActive{false};
static std::atomic<uint32_t>  g_nitroFxColorRgb{0x0848FFU};
static std::atomic<uintptr_t> g_nitroFxInsts[MAX_NITRO_FX] = {};
static D4NitroHudShm*         g_nitroShm = nullptr;

static D4NitroHudShm* ensureNitroHudShm() {
    if (g_nitroShm) return g_nitroShm;
    char path[256];
    std::snprintf(path, sizeof(path), "/data/user/0/%s/files/d4t_nitro_hud.shm", getAppPackageName());
    int fd = static_cast<int>(syscall(SYS_openat, AT_FDCWD, path, O_RDWR | O_CREAT, 0660));
    if (fd < 0) return nullptr;
    if (ftruncate(fd, static_cast<off_t>(sizeof(D4NitroHudShm))) != 0) {
        close(fd);
        return nullptr;
    }
    void* p = mmap(nullptr, sizeof(D4NitroHudShm), PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    close(fd);
    if (p == MAP_FAILED || !p) return nullptr;
    auto* shm = reinterpret_cast<D4NitroHudShm*>(p);
    // Clear stale :game output & input trigger fields from any previous launch BEFORE publishing magic
    shm->flags = 0U;
    shm->speedKmh = 0;
    shm->speedMph = 0;
    shm->nitroCharge = 1.0f;
    shm->nitroIntensity = 0.0f;
    __atomic_store_n(&shm->nitroPressed, 0U, __ATOMIC_RELEASE);
    shm->nitroToggleSeq = 0U;
    shm->nitroToggleOn = 0U;
    shm->touchAbortSeq = 0U;
    shm->vehRpm = 0.0f;
    shm->vehGear = -1;
    shm->vehEngPct = 100;
    shm->vehHandle = 0;
    for (int i = 0; i < 4; ++i) shm->reserved[i] = 0U;
    g_st.nitroLastToggleSeq = 0U;
    g_st.nitroLastCfgSeq = 0U;
    g_st.nitroToggleLatched = false;
    g_st.nitroWaitRelease = false;
    g_gpCfg.nitroToggleSeq.store(0U, std::memory_order_relaxed);
    g_gpCfg.nitroHeld.store(false, std::memory_order_relaxed);
    shm->version = 2U;
    __atomic_store_n(&shm->magic, 0x44344E48U, __ATOMIC_RELEASE);
    g_nitroShm = shm;
    return shm;
}

static uintptr_t resolvePtfxEffectInst(uintptr_t base, int handle) {
    if (!base || handle <= 0) return 0;
    uint16_t numBuckets = *reinterpret_cast<const uint16_t*>(base + OFF_PTFX_SCRIPT_NUM_BUCKETS);
    if (numBuckets == 0) return 0;
    auto* buckets = *reinterpret_cast<void* const* const*>(base + OFF_PTFX_SCRIPT_BUCKETS);
    if (!buckets) return 0;
    uint64_t key = static_cast<uint64_t>(0x10000000LL + static_cast<int64_t>(handle));
    uint32_t bIdx = static_cast<uint32_t>(key % static_cast<uint64_t>(numBuckets));
    const uint8_t* node = reinterpret_cast<const uint8_t*>(buckets[bIdx]);
    for (int guard = 0; node && guard < 64; ++guard) {
        uint64_t nk = *reinterpret_cast<const uint64_t*>(node + 0x00);
        if (nk == key) {
            const uint8_t* val = *reinterpret_cast<const uint8_t* const*>(node + 0x08);
            if (!val) return 0;
            return *reinterpret_cast<const uintptr_t*>(val + 0x20);
        }
        node = *reinterpret_cast<const uint8_t* const*>(node + 0x10);
    }
    return 0;
}

static inline bool isNitroFxInst(uintptr_t inst) {
    if (!inst) return false;
    for (int i = 0; i < MAX_NITRO_FX; ++i) {
        if (g_nitroFxInsts[i].load(std::memory_order_relaxed) == inst) {
            return true;
        }
    }
    return false;
}

static inline uint32_t recolorColor32Pure(uint32_t origCol, uint32_t targetRgb,
                                          bool liftMidtones, bool requireNonZeroAlpha) {
    uint32_t a = (origCol >> 24) & 0xFFU;
    if (requireNonZeroAlpha && a == 0) return origCol;
    uint32_t r0 = (origCol >> 16) & 0xFFU;
    uint32_t g0 = (origCol >> 8)  & 0xFFU;
    uint32_t b0 = origCol & 0xFFU;
    uint32_t lum = r0;
    if (g0 > lum) lum = g0;
    if (b0 > lum) lum = b0;
    if (lum == 0) return origCol;
    uint32_t effLum = (liftMidtones && lum < 210U) ? (lum + ((210U - lum) >> 1)) : lum;
    uint32_t tr = (targetRgb >> 16) & 0xFFU;
    uint32_t tg = (targetRgb >> 8)  & 0xFFU;
    uint32_t tb = targetRgb & 0xFFU;
    uint32_t nr = (effLum * tr + 127U) / 255U;
    uint32_t ng = (effLum * tg + 127U) / 255U;
    uint32_t nb = (effLum * tb + 127U) / 255U;
    if (nr > 255U) nr = 255U;
    if (ng > 255U) ng = 255U;
    if (nb > 255U) nb = 255U;
    return (a << 24) | (nr << 16) | (ng << 8) | nb;
}

static void hookedPtxuColourUpdatePoint(void* self, void* params) {
    PtxuColourUpdateFn origFn = g_origPtxuColourUpdate;
    if (origFn) origFn(self, params);
    if (!g_nitroFxActive.load(std::memory_order_relaxed) || !params) return;
    uintptr_t inst = *reinterpret_cast<const uintptr_t*>(params);
    if (!isNitroFxInst(inst)) return;
    auto* pointSB = *reinterpret_cast<uint8_t* const*>(reinterpret_cast<const uint8_t*>(params) + 0x10);
    if (!pointSB) return;
    uint32_t* colPtr = reinterpret_cast<uint32_t*>(pointSB + 0xe0);
    uint32_t rgb = g_nitroFxColorRgb.load(std::memory_order_relaxed);
    *colPtr = recolorColor32Pure(*colPtr, rgb, true, true);
}

static void hookedPtfxRegisterLight(void* self, void* lightInfo) {
    if (g_nitroFxActive.load(std::memory_order_relaxed) && lightInfo) {
        uintptr_t inst = *reinterpret_cast<const uintptr_t*>(lightInfo);
        if (isNitroFxInst(inst)) {
            uint32_t rgb = g_nitroFxColorRgb.load(std::memory_order_relaxed);
            auto* infoBytes = reinterpret_cast<uint8_t*>(lightInfo);
            // +0x30: dynamic point light Color32 (0xAARRGGBB; ptxu_Light RGB keyframes leave alpha=0x00)
            auto* lightColPtr = reinterpret_cast<uint32_t*>(infoBytes + 0x30);
            *lightColPtr = recolorColor32Pure(*lightColPtr, rgb, true, false);
            // +0x44: exhaust flare corona Color32 (0xAARRGGBB; renderer ignores alpha byte)
            auto* coronaColPtr = reinterpret_cast<uint32_t*>(infoBytes + 0x44);
            *coronaColPtr = recolorColor32Pure(*coronaColPtr, rgb, true, false);
        }
    }
    PtfxRegisterLightFn origFn = g_origPtfxRegisterLight;
    if (origFn) origFn(self, lightInfo);
}

static void stopNitroExhaustFx() {
    g_nitroFxActive.store(false, std::memory_order_release);
    for (int i = 0; i < MAX_NITRO_FX; ++i) {
        g_nitroFxInsts[i].store(0, std::memory_order_relaxed);
        int h = g_st.nitroFxHandles[i];
        if (h > 0) {
            if (callBool(d4off::DOES_PARTICLE_FX_LOOPED_EXIST, h)) {
                callVoid(d4off::STOP_PARTICLE_FX_LOOPED, h, 0);
            }
            g_st.nitroFxHandles[i] = 0;
        }
    }
    g_st.nitroFxCount = 0;
    g_st.nitroUsingCoreFallback = false;
}

static void restoreNitroVehPerf(int veh) {
    if (veh && callBool(d4off::DOES_ENTITY_EXIST, veh)) {
        if (g_st.nitroBoostSoundOn) {
            callVoid(d4off::SET_VEHICLE_BOOST_ACTIVE, veh, 0);
        }
        callVoid(d4off::MODIFY_VEHICLE_TOP_SPEED, veh, f2u(g_st.powerMult));
        if (!g_st.vehReduceGripOn && !g_st.vehSlidyTyresOn) {
            callVoid(d4off::SET_VEHICLE_CHEAT_POWER_INCREASE, veh, f2u(g_st.torqueMult));
        }
    }
    g_st.nitroBoostSoundOn = false;
    g_st.nitroLastTopPct = -999.0f;
}

static void resetNitroSession(bool refillTank) {
    stopNitroExhaustFx();
    if (g_st.nitroActiveVeh) {
        restoreNitroVehPerf(g_st.nitroActiveVeh);
        g_st.nitroActiveVeh = 0;
    }
    g_st.nitroIntensity = 0.0f;
    g_st.nitroToggleLatched = false;
    g_st.nitroWaitRelease = false;
    g_st.nitroRechargeDelay = 0.0f;
    g_gpCfg.nitroHeld.store(false, std::memory_order_relaxed);
    if (!g_st.nitroOn) {
        g_gpCfg.nitroArmed.store(false, std::memory_order_relaxed);
    }
    if (refillTank) g_st.nitroCharge = 1.0f;
    if (g_nitroShm) {
        g_nitroShm->nitroToggleOn = 0U;
        g_nitroShm->nitroIntensity = 0.0f;
        g_nitroShm->nitroCharge = g_st.nitroCharge;
    }
}

static void startNitroExhaustFx(uintptr_t base, int veh, int levelIdx, int colorIdx) {
    stopNitroExhaustFx();
    if (!veh || !callBool(d4off::DOES_ENTITY_EXIST, veh)) return;
    bool hasXs = callBool(d4off::HAS_NAMED_PTFX_ASSET_LOADED, ptrArg("veh_xs_vehicle_mods"));
    bool hasCore = callBool(d4off::HAS_NAMED_PTFX_ASSET_LOADED, ptrArg("core"));
    if (!hasXs) callVoid(d4off::REQUEST_NAMED_PTFX_ASSET, ptrArg("veh_xs_vehicle_mods"));
    if (!hasCore) callVoid(d4off::REQUEST_NAMED_PTFX_ASSET, ptrArg("core"));
    const char* asset = hasXs ? "veh_xs_vehicle_mods" : (hasCore ? "core" : nullptr);
    const char* fxName = hasXs ? "veh_nitrous" : "veh_backfire";
    if (!asset) return;

    int lvl = (levelIdx < 0) ? 0 : (levelIdx > 4 ? 4 : levelIdx);
    int cidx = (colorIdx < 0) ? 0 : (colorIdx > 8 ? 8 : colorIdx);
    uint32_t rgb = kNitroColorsRgb[cidx];
    g_nitroFxColorRgb.store(rgb, std::memory_order_release);
    // CRITICAL: When ptxu_Colour hook is armed, pass neutral white (1,1,1) to SET_PARTICLE_FX_LOOPED_COLOUR
    // so origFn never multiplies native blue/orange keyframes by 0.0 (which crushed Red/Orange/Yellow/Cyan!).
    bool hooked = g_nitroPtfxHooked.load(std::memory_order_acquire);
    float cr = hooked ? 1.0f : (static_cast<float>((rgb >> 16) & 0xFFU) / 255.0f);
    float cg = hooked ? 1.0f : (static_cast<float>((rgb >> 8)  & 0xFFU) / 255.0f);
    float cb = hooked ? 1.0f : (static_cast<float>(rgb & 0xFFU) / 255.0f);
    float scale = kNitroLevels[lvl].flameScale;

    static const char* const kExhaustBones[16] = {
        "exhaust", "exhaust_2", "exhaust_3", "exhaust_4",
        "exhaust_5", "exhaust_6", "exhaust_7", "exhaust_8",
        "exhaust_9", "exhaust_10", "exhaust_11", "exhaust_12",
        "exhaust_13", "exhaust_14", "exhaust_15", "exhaust_16"
    };

    int count = 0;
    for (int i = 0; i < 16 && count < MAX_NITRO_FX; ++i) {
        int bone = callInt(d4off::GET_ENTITY_BONE_INDEX_BY_NAME, veh, ptrArg(kExhaustBones[i]));
        if (bone == -1) continue;
        callVoid(d4off::USE_PARTICLE_FX_ASSET, ptrArg(asset));
        int h = callInt(d4off::START_PARTICLE_FX_LOOPED_ON_ENTITY_BONE,
                        ptrArg(fxName), veh,
                        f2u(0.0f), f2u(0.0f), f2u(0.0f),
                        f2u(0.0f), f2u(0.0f), f2u(0.0f),
                        bone, f2u(scale), 0, 0, 0);
        if (h > 0) {
            callVoid(d4off::SET_PARTICLE_FX_LOOPED_COLOUR, h, f2u(cr), f2u(cg), f2u(cb), 0);
            callVoid(d4off::SET_PARTICLE_FX_LOOPED_ALPHA, h, f2u(1.0f));
            g_st.nitroFxHandles[count] = h;
            g_nitroFxInsts[count].store(resolvePtfxEffectInst(base, h), std::memory_order_relaxed);
            ++count;
        }
    }
    if (count == 0) {
        // Fallback for electric/special vehicles with no exhaust bones
        ScrVec3 mn{}, mx{};
        callVoid(d4off::GET_MODEL_DIMENSIONS, callU32(d4off::GET_ENTITY_MODEL, veh), ptrArg(&mn), ptrArg(&mx));
        float rearY = (mn.y < -0.5f) ? mn.y : -2.0f;
        callVoid(d4off::USE_PARTICLE_FX_ASSET, ptrArg(asset));
        int h = callInt(d4off::START_PARTICLE_FX_LOOPED_ON_ENTITY,
                        ptrArg(fxName), veh,
                        f2u(0.0f), f2u(rearY), f2u(-0.15f),
                        f2u(0.0f), f2u(0.0f), f2u(0.0f),
                        f2u(scale), 0, 0, 0);
        if (h > 0) {
            callVoid(d4off::SET_PARTICLE_FX_LOOPED_COLOUR, h, f2u(cr), f2u(cg), f2u(cb), 0);
            callVoid(d4off::SET_PARTICLE_FX_LOOPED_ALPHA, h, f2u(1.0f));
            g_st.nitroFxHandles[0] = h;
            g_nitroFxInsts[0].store(resolvePtfxEffectInst(base, h), std::memory_order_relaxed);
            count = 1;
        }
    }
    g_st.nitroFxCount = count;
    g_st.nitroUsingCoreFallback = !hasXs;
    g_st.nitroLastAppliedColor = cidx;
    g_st.nitroLastAppliedLevel = lvl;
    if (count > 0) {
        g_nitroFxActive.store(true, std::memory_order_release);
    }
}

static uintptr_t resolveEntityPtr(uintptr_t base, int handle);

static void tickNitroAndHud(uintptr_t base, int frame, int ped, int veh) {
    D4NitroHudShm* shm = ensureNitroHudShm();
    if (shm) {
        uint32_t cfg = shm->nitroConfig;
        if (shm->wantTelemetry != 0 || cfg != 0) {
            uint32_t sseq = shm->cfgSeq;
            if (sseq > g_st.nitroLastCfgSeq) g_st.nitroLastCfgSeq = sseq;
            int lvl = static_cast<int>(cfg & 7U);
            if (lvl > 4) lvl = 4;
            int col = static_cast<int>((cfg >> 3) & 0xFU);
            if (col > 8) col = 0;
            g_st.nitroLevel = lvl;
            g_st.nitroColorIdx = col;
            g_st.nitroCtrlMode = ((cfg >> 8) & 1U) ? 1 : 0;
            g_nitroFxColorRgb.store(kNitroColorsRgb[col], std::memory_order_release);
            g_gpCfg.nitroMask.store(shm->nitroGpMask, std::memory_order_relaxed);
        }
    }

    // Lazily preload Arena War nitrous PTFX asset as soon as Nitrous is enabled (even on foot, max every 180f)
    // so the very first boost never falls back to orange core/veh_backfire and self-heals after memory trims!
    if (g_st.nitroOn && ((frame - g_st.nitroPtfxReqFrame) >= 180 || frame < g_st.nitroPtfxReqFrame)) {
        if (!callBool(d4off::HAS_NAMED_PTFX_ASSET_LOADED, ptrArg("veh_xs_vehicle_mods"))) {
            callVoid(d4off::REQUEST_NAMED_PTFX_ASSET, ptrArg("veh_xs_vehicle_mods"));
            callVoid(d4off::REQUEST_NAMED_PTFX_ASSET, ptrArg("core"));
        }
        g_st.nitroPtfxReqFrame = frame;
    }

    // Fast-path when on foot with no active nitro cleanup pending:
    // 0 native calls/frame (down from 8/frame) while keeping SHM heartbeat live!
    if (veh == 0 && g_st.nitroActiveVeh == 0 && g_st.nitroFxCount == 0 &&
        g_st.nitroIntensity <= 0.005f && !g_st.nitroToggleLatched) {
        g_gpCfg.nitroArmed.store(false, std::memory_order_relaxed);
        g_st.nitroLastDriverVeh = 0;
        g_st.nitroUiCheckFrame = -100;
        uint32_t curTogSeq = (shm ? shm->nitroToggleSeq : 0U) + g_gpCfg.nitroToggleSeq.load(std::memory_order_acquire);
        g_st.nitroLastToggleSeq = curTogSeq;
        if (shm) {
            if (__atomic_load_n(&shm->nitroPressed, __ATOMIC_ACQUIRE) != 0U) __atomic_store_n(&shm->nitroPressed, 0U, __ATOMIC_RELEASE);
            if (shm->flags != 0U || (frame & 3) == 0) {
                shm->flags = 0U;
                shm->speedKmh = 0;
                shm->speedMph = 0;
                shm->nitroCharge = g_st.nitroCharge;
                shm->nitroIntensity = 0.0f;
                shm->nitroToggleOn = 0U;
                shm->vehRpm = 0.0f;
                shm->vehGear = -1;
                shm->vehEngPct = 100;
                shm->vehHandle = 0;
                __atomic_store_n(&shm->magic, 0x44344E48U, __ATOMIC_RELEASE);
                __atomic_store_n(&shm->seq, shm->seq + 1U, __ATOMIC_RELEASE);
            }
        }
        return;
    }

    // Sample pause/fade/loading/cutscene UI flags at ~20 Hz (every 3 frames, or immediately on vehicle change)
    if (veh != g_st.nitroLastDriverVeh || (frame - g_st.nitroUiCheckFrame) >= 3 || frame < g_st.nitroUiCheckFrame) {
        g_st.nitroCachedPaused = callBool(d4off::IS_PAUSE_MENU_ACTIVE);
        g_st.nitroCachedFaded  = callBool(d4off::IS_SCREEN_FADED_OUT) ||
                                 callBool(d4off::IS_SCREEN_FADING_OUT) ||
                                 callBool(d4off::IS_SCREEN_FADING_IN) ||
                                 callBool(d4off::GET_IS_LOADING_SCREEN_ACTIVE) ||
                                 callBool(d4off::IS_PLAYER_SWITCH_IN_PROGRESS) ||
                                 callBool(d4off::IS_CUTSCENE_ACTIVE);
        g_st.nitroUiCheckFrame = frame;
    }
    bool paused = g_st.nitroCachedPaused;
    bool faded  = g_st.nitroCachedFaded || isTeleportInProgress();
    bool pedDead = !ped || callBool(d4off::IS_ENTITY_DEAD, ped, 0);
    bool inVeh = (veh != 0 && callBool(d4off::DOES_ENTITY_EXIST, veh));
    bool vehDead = inVeh && callBool(d4off::IS_ENTITY_DEAD, veh, 0);
    bool isDriver = inVeh && !pedDead && !vehDead && (callInt(d4off::GET_PED_IN_VEHICLE_SEAT, veh, -1) == ped);
    g_gpCfg.nitroArmed.store(g_st.nitroOn && isDriver && !paused && !faded, std::memory_order_relaxed);

    int speedKmh = 0;
    int speedMph = 0;
    float vehRpm = 0.0f;
    int vehGear = -1;
    int vehEngPct = 100;
    if (inVeh && !pedDead) {
        float spdMs = callFloat(d4off::GET_ENTITY_SPEED, veh);
        if (spdMs < 0.0f) spdMs = 0.0f;
        speedKmh = static_cast<int>(spdMs * 3.6f + 0.5f);
        speedMph = static_cast<int>(spdMs * 2.2369363f + 0.5f);
        // Zero-native-call CVehicle telemetry read (binary-verified on both 1.61.1 and 1.73.0)
        // Keep speed and NOS live. Only the speedometer consumes RPM, gear and health.
        // Honor both sides during an asynchronous HUD configuration change.
        const bool needGauges = shm && (g_st.speedoHudOn || (shm->wantTelemetry & 1U) != 0);
        uintptr_t vehPtr = needGauges ? resolveEntityPtr(base, veh) : 0;
        if (vehPtr > 0x10000ULL) {
            const size_t offTrans  = isBuild161() ? 0x890U : 0x8B0U;
            const size_t offDmgPtr = isBuild161() ? 0x838U : 0x848U;
            const size_t offEngH   = isBuild161() ? 0x908U : 0x928U;
            int16_t rawGear = *reinterpret_cast<const int16_t*>(vehPtr + offTrans);
            float rawRpm    = *reinterpret_cast<const float*>(vehPtr + offTrans + 0x40U);
            if (std::isfinite(rawRpm)) {
                vehRpm = (rawRpm < 0.0f) ? 0.0f : ((rawRpm > 1.0f) ? 1.0f : rawRpm);
            }
            if (rawGear == 0) {
                vehGear = (speedKmh <= 1 && vehRpm < 0.24f) ? -1 : 0; // 0 = Reverse, -1 = Neutral at rest
            } else if (rawGear >= 1 && rawGear <= 10) {
                vehGear = (speedKmh <= 1 && rawGear == 1 && vehRpm < 0.23f) ? -1 : static_cast<int>(rawGear);
            }
            uintptr_t dmgPtr = *reinterpret_cast<const uintptr_t*>(vehPtr + offDmgPtr);
            if (dmgPtr > 0x10000ULL) {
                float engH = *reinterpret_cast<const float*>(dmgPtr + offEngH);
                if (std::isfinite(engH)) {
                    int pct = static_cast<int>(engH * 0.1f + 0.5f);
                    vehEngPct = (pct < 0) ? 0 : ((pct > 100) ? 100 : pct);
                }
            }
        }
    }

    bool nitroActiveNow = false;
    if (g_st.nitroOn) {
        uint32_t curTogSeq = (shm ? shm->nitroToggleSeq : 0U) + g_gpCfg.nitroToggleSeq.load(std::memory_order_acquire);

        // Detect vehicle change / exit / death / pause -> automatic clean reset!
        if (!isDriver || pedDead || vehDead) {
            if (g_st.nitroActiveVeh != 0 || g_st.nitroFxCount > 0 || g_st.nitroIntensity > 0.0f || g_st.nitroToggleLatched) {
                resetNitroSession(true);
            }
            g_st.nitroLastDriverVeh = 0;
            g_st.nitroLastToggleSeq = curTogSeq;
            if (shm && __atomic_load_n(&shm->nitroPressed, __ATOMIC_ACQUIRE) != 0U) __atomic_store_n(&shm->nitroPressed, 0U, __ATOMIC_RELEASE);
        } else if (paused || faded) {
            // Game paused: stop flame & boost cleanly, keep charge level intact
            if (g_st.nitroFxCount > 0) stopNitroExhaustFx();
            if (g_st.nitroActiveVeh) {
                restoreNitroVehPerf(g_st.nitroActiveVeh);
                g_st.nitroActiveVeh = 0;
            }
            g_st.nitroIntensity = 0.0f;
            g_st.nitroToggleLatched = false;
            g_st.nitroLastToggleSeq = curTogSeq;
            if (shm) {
                __atomic_store_n(&shm->nitroPressed, 0U, __ATOMIC_RELEASE);
                shm->nitroToggleOn = 0U;
            }
        } else {
            if (g_st.nitroLastDriverVeh != veh) {
                if (g_st.nitroActiveVeh != 0 && g_st.nitroActiveVeh != veh) {
                    resetNitroSession(true);
                } else {
                    g_st.nitroCharge = 1.0f;
                    g_st.nitroToggleLatched = false;
                    g_st.nitroWaitRelease = false;
                    g_st.nitroIntensity = 0.0f;
                }
                g_st.nitroLastDriverVeh = veh;
                g_st.nitroLastToggleSeq = curTogSeq;
                if (shm) {
                    __atomic_store_n(&shm->nitroPressed, 0U, __ATOMIC_RELEASE);
                    shm->nitroToggleOn = 0U;
                }
            }

            bool pressed = (shm && __atomic_load_n(&shm->nitroPressed, __ATOMIC_ACQUIRE) != 0U) || g_gpCfg.nitroHeld.load(std::memory_order_relaxed);
            uint32_t togSeq = curTogSeq;

            bool wantBoost = false;
            if (g_st.nitroCtrlMode == 0) {
                // Hold Toggle: active while held, stops on release (or when empty unless Infinite Rocket Boost is ON)
                g_st.nitroToggleLatched = false;
                if (!pressed || g_st.vehInfRocketOn) {
                    g_st.nitroWaitRelease = false;
                }
                if (pressed && !g_st.nitroWaitRelease && (g_st.vehInfRocketOn || g_st.nitroCharge > 0.005f)) {
                    wantBoost = true;
                }
            } else {
                // Touch Toggle: tap once ON, tap again OFF; auto-OFF when tank empty (infinite if vehInfRocketOn)
                g_st.nitroWaitRelease = false;
                if (togSeq != g_st.nitroLastToggleSeq) {
                    g_st.nitroLastToggleSeq = togSeq;
                    if (g_st.nitroToggleLatched) {
                        g_st.nitroToggleLatched = false;
                    } else if (g_st.vehInfRocketOn || g_st.nitroCharge > 0.03f) {
                        g_st.nitroToggleLatched = true;
                    }
                }
                if (g_st.nitroToggleLatched && (g_st.vehInfRocketOn || g_st.nitroCharge > 0.005f)) {
                    wantBoost = true;
                } else {
                    g_st.nitroToggleLatched = false;
                }
            }

            // Poll input every tick. A settled full tank has no time-dependent work.
            float dt = 0.0f;
            if (wantBoost || g_st.nitroIntensity != 0.0f ||
                g_st.nitroCharge != 1.0f || g_st.nitroRechargeDelay > 0.0f) {
                dt = callFloat(d4off::GET_FRAME_TIME);
                if (dt < 0.004f) dt = 0.004f;
                if (dt > 0.05f)  dt = 0.05f;
            }

            const NitroLevelSpec& lp = kNitroLevels[g_st.nitroLevel];
            if (g_st.vehInfRocketOn) {
                g_st.nitroCharge = 1.0f;
                g_st.nitroRechargeDelay = 0.0f;
                g_st.nitroWaitRelease = false;
            } else if (wantBoost) {
                g_st.nitroCharge -= lp.drainPerSec * dt;
                g_st.nitroRechargeDelay = 0.35f;
                if (g_st.nitroCharge <= 0.001f) {
                    g_st.nitroCharge = 0.0f;
                    g_st.nitroToggleLatched = false;
                    g_st.nitroWaitRelease = true;
                    wantBoost = false;
                }
            } else {
                if (g_st.nitroRechargeDelay > 0.0f) {
                    g_st.nitroRechargeDelay = std::max(0.0f, g_st.nitroRechargeDelay - dt);
                } else {
                    g_st.nitroCharge = std::min(1.0f, g_st.nitroCharge + 0.20f * dt);
                }
            }

            if (wantBoost) {
                g_st.nitroIntensity = std::min(1.0f, g_st.nitroIntensity + dt * 3.8f);
                nitroActiveNow = true;
            } else {
                g_st.nitroIntensity = std::max(0.0f, g_st.nitroIntensity - dt * 2.8f);
            }

            if (g_st.nitroIntensity > 0.005f) {
                g_st.nitroActiveVeh = veh;
                float curTopPct = g_st.powerMult + lp.topSpeedPct * g_st.nitroIntensity;
                float curPower  = std::max(g_st.torqueMult, 1.0f + (lp.cheatPower - 1.0f) * g_st.nitroIntensity);
                if (std::fabs(curTopPct - g_st.nitroLastTopPct) > 0.8f) {
                    callVoid(d4off::MODIFY_VEHICLE_TOP_SPEED, veh, f2u(curTopPct));
                    g_st.nitroLastTopPct = curTopPct;
                }
                if (!g_st.vehReduceGripOn && !g_st.vehSlidyTyresOn) {
                    callVoid(d4off::SET_VEHICLE_CHEAT_POWER_INCREASE, veh, f2u(curPower));
                }

                // Smooth forward acceleration without fighting steering/drifting
                ScrVec3 locVel = callVec3(d4off::GET_ENTITY_SPEED_VECTOR, veh, 1);
                int vClass = callInt(d4off::GET_VEHICLE_CLASS, veh);
                bool canThrust = (vClass == 8 || vClass == 14 || vClass == 15 || vClass == 16) ||
                                 callBool(d4off::IS_VEHICLE_ON_ALL_WHEELS, veh) ||
                                 !callBool(d4off::IS_ENTITY_IN_AIR, veh);
                if (canThrust && locVel.y >= -0.5f) {
                    float estMax = callFloat(d4off::GET_VEHICLE_ESTIMATED_MAX_SPEED, veh);
                    if (estMax < 18.0f) estMax = 42.0f;
                    float targetMax = estMax * (1.0f + (lp.maxSpeedMult - 1.0f) * g_st.nitroIntensity);
                    if (locVel.y < targetMax) {
                        float headroom = (targetMax - locVel.y) / std::max(8.0f, targetMax * 0.35f);
                        if (headroom > 1.0f) headroom = 1.0f;
                        if (headroom < 0.14f) headroom = 0.14f;
                        float deltaVel = lp.extraAccel * g_st.nitroIntensity * headroom * dt;
                        if (locVel.y + deltaVel > targetMax) deltaVel = targetMax - locVel.y;
                        if (deltaVel > 0.001f) {
                            // forceType 3 = direct velocity impulse along local +Y (forward), preserves drift/steering!
                            callVoid(d4off::APPLY_FORCE_TO_ENTITY_CENTER_OF_MASS,
                                     veh, 3, f2u(0.0f), f2u(deltaVel), f2u(0.0f), 0, 1, 1, 0);
                        }
                    }
                }

                bool wantSnd = (g_st.nitroIntensity > 0.15f);
                if (wantSnd != g_st.nitroBoostSoundOn) {
                    callVoid(d4off::SET_VEHICLE_BOOST_ACTIVE, veh, wantSnd ? 1 : 0);
                    g_st.nitroBoostSoundOn = wantSnd;
                }
            } else if (g_st.nitroActiveVeh != 0) {
                restoreNitroVehPerf(g_st.nitroActiveVeh);
                g_st.nitroActiveVeh = 0;
            }

            // Looped exhaust PTFX (created ONCE on activation, self-heals if evicted by PTFX/LowMem trim!)
            if (wantBoost) {
                bool fxLost = (g_st.nitroFxCount > 0 && (frame % 30 == 0) &&
                               !callBool(d4off::DOES_PARTICLE_FX_LOOPED_EXIST, g_st.nitroFxHandles[0]));
                if (g_st.nitroFxCount == 0 || fxLost ||
                    (g_st.nitroUsingCoreFallback &&
                     callBool(d4off::HAS_NAMED_PTFX_ASSET_LOADED, ptrArg("veh_xs_vehicle_mods")))) {
                    startNitroExhaustFx(base, veh, g_st.nitroLevel, g_st.nitroColorIdx);
                } else {
                    if (g_st.nitroLastAppliedColor != g_st.nitroColorIdx) {
                        uint32_t rgb = kNitroColorsRgb[g_st.nitroColorIdx];
                        g_nitroFxColorRgb.store(rgb, std::memory_order_release);
                        bool hooked = g_nitroPtfxHooked.load(std::memory_order_acquire);
                        float cr = hooked ? 1.0f : (static_cast<float>((rgb >> 16) & 0xFFU) / 255.0f);
                        float cg = hooked ? 1.0f : (static_cast<float>((rgb >> 8)  & 0xFFU) / 255.0f);
                        float cb = hooked ? 1.0f : (static_cast<float>(rgb & 0xFFU) / 255.0f);
                        for (int i = 0; i < g_st.nitroFxCount; ++i) {
                            int h = g_st.nitroFxHandles[i];
                            if (h > 0 && callBool(d4off::DOES_PARTICLE_FX_LOOPED_EXIST, h)) {
                                callVoid(d4off::SET_PARTICLE_FX_LOOPED_COLOUR, h, f2u(cr), f2u(cg), f2u(cb), 0);
                            }
                        }
                        g_st.nitroLastAppliedColor = g_st.nitroColorIdx;
                    }
                    // Self-heal any ptxEffectInst slot that resolved to 0 on spawn frame
                    for (int i = 0; i < g_st.nitroFxCount; ++i) {
                        if (g_nitroFxInsts[i].load(std::memory_order_relaxed) == 0 && g_st.nitroFxHandles[i] > 0) {
                            uintptr_t inst = resolvePtfxEffectInst(base, g_st.nitroFxHandles[i]);
                            if (inst) g_nitroFxInsts[i].store(inst, std::memory_order_release);
                        }
                    }
                    if (g_st.nitroLastAppliedLevel != g_st.nitroLevel) {
                        float sc = lp.flameScale;
                        for (int i = 0; i < g_st.nitroFxCount; ++i) {
                            int h = g_st.nitroFxHandles[i];
                            if (h > 0 && callBool(d4off::DOES_PARTICLE_FX_LOOPED_EXIST, h)) {
                                callVoid(d4off::SET_PARTICLE_FX_LOOPED_SCALE, h, f2u(sc));
                            }
                        }
                        g_st.nitroLastAppliedLevel = g_st.nitroLevel;
                    }
                }
            } else if (g_st.nitroFxCount > 0) {
                stopNitroExhaustFx();
            }
        }
    } else if (g_st.nitroActiveVeh != 0 || g_st.nitroFxCount > 0 || g_st.nitroIntensity > 0.0f) {
        resetNitroSession(true);
        refreshContinuousFlag();
    }

    if (shm) {
        uint32_t f = 0;
        if (inVeh)          f |= 1U;
        if (isDriver)       f |= 2U;
        if (paused)         f |= 4U;
        if (pedDead)        f |= 8U;
        if (nitroActiveNow) f |= 16U;
        if (faded)          f |= 32U;
        shm->flags = f;
        shm->speedKmh = speedKmh;
        shm->speedMph = speedMph;
        shm->nitroCharge = g_st.nitroCharge;
        shm->nitroIntensity = g_st.nitroIntensity;
        shm->nitroToggleOn = g_st.nitroToggleLatched ? 1U : 0U;
        shm->vehRpm = vehRpm;
        shm->vehGear = vehGear;
        shm->vehEngPct = vehEngPct;
        shm->vehHandle = inVeh ? veh : 0;
        __atomic_store_n(&shm->magic, 0x44344E48U, __ATOMIC_RELEASE);
        __atomic_store_n(&shm->seq, shm->seq + 1U, __ATOMIC_RELEASE);
    }
}

static int getCurrentDrivenVeh(int ped) {
    if (!ped || !callBool(d4off::IS_PED_IN_ANY_VEHICLE, ped, 0)) return 0;
    int v = callInt(d4off::GET_VEHICLE_PED_IS_IN, ped, 0);
    if (v && callBool(d4off::DOES_ENTITY_EXIST, v)) return v;
    return 0;
}

static int getPlayerVeh(int ped) {
    if (!ped) return 0;
    int v = getCurrentDrivenVeh(ped);
    if (v) return v;
    int lastV = callInt(d4off::GET_VEHICLE_PED_IS_IN, ped, 1);
    if (lastV && callBool(d4off::DOES_ENTITY_EXIST, lastV)) {
        ScrVec3 mp = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        ScrVec3 vp = callVec3(d4off::GET_ENTITY_COORDS, lastV, 1);
        float dx = mp.x - vp.x, dy = mp.y - vp.y, dz = mp.z - vp.z;
        if ((dx * dx + dy * dy + dz * dz) <= 625.0f) return lastV;
    }
    return 0;
}

// Marks any trainer-spawned vehicle as player-owned, non-stolen, MPBitset-allowed, and garage-saveable!
static void makeVehicleGarageSaveable(int veh, bool releaseMissionLock) {
    if (!veh || !callBool(d4off::DOES_ENTITY_EXIST, veh)) return;
    if (callBool(d4off::DECOR_IS_REGISTERED_AS_TYPE, ptrArg("MPBitset"), 3)) {
        callVoid(d4off::DECOR_SET_INT, veh, ptrArg("MPBitset"), 0);
    }
    callVoid(d4off::SET_VEHICLE_HAS_BEEN_OWNED_BY_PLAYER, veh, 1);
    callVoid(d4off::SET_VEHICLE_NEEDS_TO_BE_HOTWIRED, veh, 0);
    callVoid(d4off::SET_VEHICLE_IS_STOLEN, veh, 0);
    if (releaseMissionLock) {
        callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, veh, 0, 1);
        int32_t vh = veh;
        callVoid(d4off::SET_VEHICLE_AS_NO_LONGER_NEEDED, ptrArg(&vh));
    }
}

static void unfreezeTrackedPeds() {
    for (int p : g_st.frozenPeds) {
        if (p && callBool(d4off::DOES_ENTITY_EXIST, p)) {
            callVoid(d4off::FREEZE_ENTITY_POSITION, p, 0);
        }
    }
    g_st.frozenPeds.clear();
}

struct PoolEnt {
    int handle;
    uintptr_t ptr;
    ScrVec3 pos;
    float distSq;
};
static int collectPedsNear(uintptr_t base, ScrVec3 origin, float maxDist,
                           int excludeHandle, PoolEnt* out, int maxOut);

static void freezeNearbyPedsPass(int ped) {
    if (!ped) return;
    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
    PoolEnt peds[48];
    int n = collectPedsNear(base, me, 55.0f, ped, peds, 48);
    for (int i = 0; i < n; ++i) {
        int np = peds[i].handle;
        if (np && np != ped && callBool(d4off::DOES_ENTITY_EXIST, np) && !callBool(d4off::IS_PED_A_PLAYER, np)) {
            callVoid(d4off::FREEZE_ENTITY_POSITION, np, 1);
            if (g_st.frozenPeds.size() < 96 &&
                std::find(g_st.frozenPeds.begin(), g_st.frozenPeds.end(), np) == g_st.frozenPeds.end()) {
                g_st.frozenPeds.push_back(np);
            }
        }
    }
}

static int raycastFromCam(float dist, int ignoreEnt, ScrVec3* outEnd) {
    ScrVec3 camPos = callVec3(d4off::GET_GAMEPLAY_CAM_COORD);
    ScrVec3 camRot = callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2);
    if (isAnyFreeCamActive()) {
        camPos = g_st.freeCamPos;
        camRot = ScrVec3(g_st.freeCamPitch, 0.0f, g_st.freeCamYaw);
    }
    ScrVec3 dir = rotToDir(camRot.x, camRot.z);
    ScrVec3 dst(camPos.x + dir.x * dist, camPos.y + dir.y * dist, camPos.z + dir.z * dist);
    int handle = callInt(d4off::START_EXPENSIVE_SYNCHRONOUS_SHAPE_TEST_LOS_PROBE,
        f2u(camPos.x), f2u(camPos.y), f2u(camPos.z),
        f2u(dst.x), f2u(dst.y), f2u(dst.z),
        30, ignoreEnt, 7);
    int32_t hit = 0;
    ScrVec3 endCoord{}, surfNorm{};
    int32_t hitEnt = 0;
    callInt(d4off::GET_SHAPE_TEST_RESULT, handle, ptrArg(&hit), ptrArg(&endCoord), ptrArg(&surfNorm), ptrArg(&hitEnt));
    if (outEnd) *outEnd = hit ? endCoord : dst;
    if (hit && hitEnt && callBool(d4off::DOES_ENTITY_EXIST, hitEnt)) {
        return hitEnt;
    }
    return 0;
}

static bool triggerNamedPtfxOnEntity(int ent, int mode) {
    if (!ent || !callBool(d4off::DOES_ENTITY_EXIST, ent)) return true;
    if (mode <= 0 || mode > 6) return true;
    if (mode == 5) {
        // Water Splash: always-resident "core" water burst + splash
        if (!callBool(d4off::HAS_NAMED_PTFX_ASSET_LOADED, ptrArg("core"))) {
            callVoid(d4off::REQUEST_NAMED_PTFX_ASSET, ptrArg("core"));
            return false;
        }
        callVoid(d4off::USE_PARTICLE_FX_ASSET, ptrArg("core"));
        callVoid(d4off::START_PARTICLE_FX_NON_LOOPED_ON_ENTITY, ptrArg("ent_sht_water"), ent,
                 f2u(0.0f), f2u(0.0f), f2u(0.25f), f2u(0.0f), f2u(0.0f), f2u(0.0f),
                 f2u(1.65f), 0, 0, 0);
        callVoid(d4off::USE_PARTICLE_FX_ASSET, ptrArg("core"));
        callVoid(d4off::START_PARTICLE_FX_NON_LOOPED_ON_ENTITY, ptrArg("water_splash_veh_in"), ent,
                 f2u(0.0f), f2u(0.0f), f2u(-0.15f), f2u(0.0f), f2u(0.0f), f2u(0.0f),
                 f2u(1.35f), 0, 0, 0);
        return true;
    }
    if (mode == 6) {
        // Money Rain: always-resident "core" ent_brk_banknotes multi-point overhead shower
        if (!callBool(d4off::HAS_NAMED_PTFX_ASSET_LOADED, ptrArg("core"))) {
            callVoid(d4off::REQUEST_NAMED_PTFX_ASSET, ptrArg("core"));
            return false;
        }
        static constexpr float kPts[4][3] = {
            {  0.00f,  0.00f, 1.45f },
            {  0.42f,  0.32f, 1.30f },
            { -0.42f, -0.32f, 1.30f },
            {  0.00f,  0.00f, 0.90f }
        };
        for (int i = 0; i < 4; ++i) {
            callVoid(d4off::USE_PARTICLE_FX_ASSET, ptrArg("core"));
            callVoid(d4off::START_PARTICLE_FX_NON_LOOPED_ON_ENTITY, ptrArg("ent_brk_banknotes"), ent,
                     f2u(kPts[i][0]), f2u(kPts[i][1]), f2u(kPts[i][2]),
                     f2u(0.0f), f2u(0.0f), f2u(0.0f),
                     f2u(1.85f), 0, 0, 0);
        }
        return true;
    }
    static const char* kAssets[] = {
        "", "scr_rcbarry2", "scr_indep_fireworks", "scr_rcbarry1", "core"
    };
    static const char* kEffects[] = {
        "", "scr_clown_appears", "scr_indep_firework_starburst", "scr_alien_disintegrate", "ent_dst_elec_fire_sp"
    };
    const char* asset = kAssets[mode];
    const char* fx = kEffects[mode];
    if (!callBool(d4off::HAS_NAMED_PTFX_ASSET_LOADED, ptrArg(asset))) {
        callVoid(d4off::REQUEST_NAMED_PTFX_ASSET, ptrArg(asset));
        return false;
    }
    callVoid(d4off::USE_PARTICLE_FX_ASSET, ptrArg(asset));
    float scale = (mode == 2) ? 0.65f : 1.0f;
    callVoid(d4off::START_PARTICLE_FX_NON_LOOPED_ON_ENTITY, ptrArg(fx), ent,
             f2u(0.0f), f2u(0.0f), f2u(0.0f), f2u(0.0f), f2u(0.0f), f2u(0.0f),
             f2u(scale), 0, 0, 0);
    return true;
}

// ============================================================================
// Verified Native Helpers: Tiny Player Capsule, Invisible Weapon, Snow On
// Terrain, and shop_controller MP-Vehicles-in-SP Anti-Kickout
// ============================================================================

static uintptr_t resolveEntityPtr(uintptr_t base, int handle) {
    if (!base || handle <= 0) return 0;
    uintptr_t poolPtr = *reinterpret_cast<const uintptr_t*>(base + OFF_SCRIPT_GUID_POOL);
    if (!poolPtr) return 0;
    uintptr_t entries = *reinterpret_cast<const uintptr_t*>(poolPtr + 0x00);
    const uint8_t* flags = *reinterpret_cast<const uint8_t* const*>(poolPtr + 0x08);
    uint32_t maxCount = *reinterpret_cast<const uint32_t*>(poolPtr + 0x10);
    uint32_t stride   = *reinterpret_cast<const uint32_t*>(poolPtr + 0x14);
    if (!entries || !flags || maxCount == 0 || stride < 16 || stride > 64) return 0;
    int32_t idx = handle >> 8;
    if (idx < 0 || static_cast<uint32_t>(idx) >= maxCount) return 0;
    if (flags[idx] != static_cast<uint8_t>(handle & 0xff)) return 0;
    uintptr_t slot = entries + static_cast<uintptr_t>(idx) * static_cast<uintptr_t>(stride);
    return *reinterpret_cast<const uintptr_t*>(slot + 0x08);
}

// ============================================================================
// Weapon Loadout Persistence Subsystem (Soul-Switch Gun & Body/Character Swaps)
// Binary-verified CPed::m_pWeaponInventory (+0x10D0) layout identical in 1.61.1 & 1.73.0.
// Preserves base, DLC, and Add-On weapons + ammo + clip + tint + all components.
// ============================================================================

static inline bool isValidUserPtr(uintptr_t p) {
    // Android ARM64 Scudo TBI can set top byte (bits 56..63), so check lower bound & alignment only.
    return (p > 0x10000ULL) && ((p & 0x7ULL) == 0ULL);
}

static int readPedInventoryCount(uintptr_t base, int ped) {
    if (!base || !ped) return -1;
    uintptr_t pedPtr = resolveEntityPtr(base, ped);
    if (!isValidUserPtr(pedPtr)) return -1;
    uintptr_t inv = *reinterpret_cast<const uintptr_t*>(pedPtr + 0x10D0);
    if (!isValidUserPtr(inv)) return -1;
    uint16_t cnt = *reinterpret_cast<const uint16_t*>(inv + 0x20);
    if (cnt > 256U) return -1;
    return static_cast<int>(cnt);
}

static bool capturePedWeaponLoadout(uintptr_t base, int ped, d4persist::WeaponLoadoutSnapshot& out) {
    if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return false;
    if (!callBool(d4off::IS_PED_HUMAN, ped)) return false;

    d4persist::WeaponLoadoutSnapshot snap{};
    uint32_t sel = callU32(d4off::GET_SELECTED_PED_WEAPON, ped);

    if (base) {
        uintptr_t pedPtr = resolveEntityPtr(base, ped);
        if (isValidUserPtr(pedPtr)) {
            uintptr_t inv = *reinterpret_cast<const uintptr_t*>(pedPtr + 0x10D0);
            if (isValidUserPtr(inv)) {
                uintptr_t itemsPtr = *reinterpret_cast<const uintptr_t*>(inv + 0x18);
                uint16_t cnt = *reinterpret_cast<const uint16_t*>(inv + 0x20);
                if (isValidUserPtr(itemsPtr) && cnt > 0 && cnt <= 256U) {
                    const uintptr_t* items = reinterpret_cast<const uintptr_t*>(itemsPtr);
                    uint16_t limit = cnt > 128U ? 128U : cnt;
                    for (uint16_t i = 0; i < limit; ++i) {
                        uintptr_t item = items[i];
                        if (!isValidUserPtr(item)) continue;
                        uintptr_t info = *reinterpret_cast<const uintptr_t*>(item + 0x08);
                        if (!isValidUserPtr(info)) continue;
                        uint32_t wh = *reinterpret_cast<const uint32_t*>(info + 0x10);
                        if (wh == 0 || wh == d4persist::WEAPON_UNARMED_HASH) continue;
                        if (!callBool(d4off::IS_WEAPON_VALID, wh)) continue;
                        if (!callBool(d4off::HAS_PED_GOT_WEAPON, ped, wh, 0)) continue;

                        int32_t ammo = callInt(d4off::GET_AMMO_IN_PED_WEAPON, ped, wh);
                        int32_t clipVal = -1;
                        if (!callBool(d4off::GET_AMMO_IN_CLIP, ped, wh, ptrArg(&clipVal))) {
                            clipVal = -1;
                        }
                        int32_t tint = callInt(d4off::GET_PED_WEAPON_TINT_INDEX, ped, wh);

                        uint32_t compBuf[d4persist::MAX_SAVED_COMPS] = {};
                        int compN = 0;
                        uintptr_t comps = *reinterpret_cast<const uintptr_t*>(item + 0x20);
                        if (isValidUserPtr(comps)) {
                            int32_t rawCompCnt = *reinterpret_cast<const int32_t*>(comps + 0xA8);
                            if (rawCompCnt > 0 && rawCompCnt <= 16) {
                                for (int32_t c = 0; c < rawCompCnt && compN < d4persist::MAX_SAVED_COMPS; ++c) {
                                    uintptr_t cInfo = *reinterpret_cast<const uintptr_t*>(
                                        comps + 0x08 + static_cast<uintptr_t>(c) * 0x18ULL);
                                    if (!isValidUserPtr(cInfo)) continue;
                                    uint32_t ch = *reinterpret_cast<const uint32_t*>(cInfo + 0x10);
                                    if (ch != 0 && callBool(d4off::HAS_PED_GOT_WEAPON_COMPONENT, ped, wh, ch)) {
                                        compBuf[compN++] = ch;
                                    }
                                }
                            }
                        }
                        snap.addOrUpdate(wh, ammo, clipVal, tint, compBuf, compN);
                    }
                }
            }
        }
    }

    if (sel != 0 && sel != d4persist::WEAPON_UNARMED_HASH &&
        callBool(d4off::IS_WEAPON_VALID, sel) &&
        callBool(d4off::HAS_PED_GOT_WEAPON, ped, sel, 0)) {
        if (!snap.hasWeapon(sel)) {
            int32_t ammo = callInt(d4off::GET_AMMO_IN_PED_WEAPON, ped, sel);
            int32_t clipVal = -1;
            if (!callBool(d4off::GET_AMMO_IN_CLIP, ped, sel, ptrArg(&clipVal))) clipVal = -1;
            int32_t tint = callInt(d4off::GET_PED_WEAPON_TINT_INDEX, ped, sel);
            snap.addOrUpdate(sel, ammo, clipVal, tint, nullptr, 0);
        }
        snap.selectedWeapon = sel;
    } else if (snap.isNonEmpty()) {
        snap.selectedWeapon = d4persist::WEAPON_UNARMED_HASH;
    }

    return out.commitIfNonEmpty(snap);
}

static bool isLoadoutMissingOnPed(int ped, const d4persist::WeaponLoadoutSnapshot& snap) {
    if (!snap.isNonEmpty() || !ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return false;
    if (snap.selectedWeapon != 0 && snap.selectedWeapon != d4persist::WEAPON_UNARMED_HASH &&
        callBool(d4off::IS_WEAPON_VALID, snap.selectedWeapon) &&
        !callBool(d4off::HAS_PED_GOT_WEAPON, ped, snap.selectedWeapon, 0)) {
        return true;
    }
    for (int i = 0; i < snap.count; ++i) {
        uint32_t wh = snap.items[i].hash;
        if (wh != 0 && wh != d4persist::WEAPON_UNARMED_HASH &&
            callBool(d4off::IS_WEAPON_VALID, wh) &&
            !callBool(d4off::HAS_PED_GOT_WEAPON, ped, wh, 0)) {
            return true;
        }
    }
    return false;
}

static void restorePedWeaponLoadout(int ped, const d4persist::WeaponLoadoutSnapshot& snap,
                                    bool equipSelected, bool additiveOnly) {
    if (!snap.isNonEmpty() || !ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return;
    if (callBool(d4off::IS_ENTITY_DEAD, ped, 0) || !callBool(d4off::IS_PED_HUMAN, ped)) return;

    bool inVeh = callBool(d4off::IS_PED_IN_ANY_VEHICLE, ped, 0);
    for (int i = 0; i < snap.count; ++i) {
        const auto& e = snap.items[i];
        if (e.hash == 0 || e.hash == d4persist::WEAPON_UNARMED_HASH) continue;
        if (!callBool(d4off::IS_WEAPON_VALID, e.hash)) continue;

        bool alreadyHas = callBool(d4off::HAS_PED_GOT_WEAPON, ped, e.hash, 0);
        if (!alreadyHas) {
            callVoid(d4off::GIVE_WEAPON_TO_PED, ped, e.hash, e.ammo > 0 ? e.ammo : 0, 0, 0);
        }
        for (uint8_t c = 0; c < e.compCount && c < d4persist::MAX_SAVED_COMPS; ++c) {
            if (e.comps[c] != 0 && !callBool(d4off::HAS_PED_GOT_WEAPON_COMPONENT, ped, e.hash, e.comps[c])) {
                callVoid(d4off::GIVE_WEAPON_COMPONENT_TO_PED, ped, e.hash, e.comps[c]);
            }
        }
        if (e.tint >= 0 && (!alreadyHas || !additiveOnly)) {
            callVoid(d4off::SET_PED_WEAPON_TINT_INDEX, ped, e.hash, e.tint);
        }
        if (e.ammo > 0) {
            int32_t curAmmo = callInt(d4off::GET_AMMO_IN_PED_WEAPON, ped, e.hash);
            if (!additiveOnly || curAmmo < e.ammo) {
                callVoid(d4off::SET_PED_AMMO, ped, e.hash, e.ammo);
            }
        }
        if (e.clipAmmo > 0 && (!alreadyHas || !additiveOnly)) {
            callVoid(d4off::SET_AMMO_IN_CLIP, ped, e.hash, e.clipAmmo);
        }
    }

    if (equipSelected && snap.selectedWeapon != 0 && snap.selectedWeapon != d4persist::WEAPON_UNARMED_HASH &&
        callBool(d4off::HAS_PED_GOT_WEAPON, ped, snap.selectedWeapon, 0)) {
        callVoid(d4off::SET_CURRENT_PED_WEAPON, ped, snap.selectedWeapon, inVeh ? 0 : 1);
        if (!g_st.invisWeapOn) {
            callVoid(d4off::SET_PED_CURRENT_WEAPON_VISIBLE, ped, 1, 1, 1, 0);
        }
    }

    if (g_st.infAmmoOn) {
        callVoid(d4off::SET_PED_INFINITE_AMMO, ped, 1, 0);
        callVoid(d4off::SET_PED_INFINITE_AMMO_CLIP, ped, 1);
        if (snap.selectedWeapon != 0 && snap.selectedWeapon != d4persist::WEAPON_UNARMED_HASH) {
            callVoid(d4off::SET_PED_INFINITE_AMMO, ped, 1, snap.selectedWeapon);
        }
    }
}

static void armWeaponRestoreGuard(int ped, int frames = 75) {
    g_st.weapRestoreGuardFrames = frames;
    g_st.weapRestoreGuardPed = ped;
    refreshContinuousFlag();
}

static void tickWeaponPersistence(uintptr_t base, int frame, int player, int ped) {
    // 1. Short post-swap guard: catches delayed GTA V script / ped-init inventory resets after SET_PLAYER_MODEL or switch
    if (g_st.weapRestoreGuardFrames > 0) {
        --g_st.weapRestoreGuardFrames;
        bool checkNow = (g_st.weapRestoreGuardFrames == 74 || g_st.weapRestoreGuardFrames == 59 ||
                         (g_st.weapRestoreGuardFrames % 5) == 0);
        if (checkNow && ped && callBool(d4off::DOES_ENTITY_EXIST, ped) &&
            !callBool(d4off::IS_ENTITY_DEAD, ped, 0) &&
            !callBool(d4off::IS_PLAYER_SWITCH_IN_PROGRESS) &&
            !callBool(d4off::IS_CUTSCENE_ACTIVE) && !callBool(d4off::IS_CUTSCENE_PLAYING) &&
            callBool(d4off::IS_PED_HUMAN, ped) &&
            g_st.savedWeaponLoadout.isNonEmpty()) {
            bool missing = isLoadoutMissingOnPed(ped, g_st.savedWeaponLoadout);
            bool droppedSel = false;
            if (!missing && g_st.weapRestoreGuardFrames > 45 &&
                g_st.savedWeaponLoadout.selectedWeapon != 0 &&
                g_st.savedWeaponLoadout.selectedWeapon != d4persist::WEAPON_UNARMED_HASH &&
                !callBool(d4off::IS_PED_IN_ANY_VEHICLE, ped, 0)) {
                uint32_t curW = callU32(d4off::GET_SELECTED_PED_WEAPON, ped);
                if (curW == 0 || curW == d4persist::WEAPON_UNARMED_HASH) {
                    droppedSel = true;
                }
            }
            if (missing || droppedSel) {
                restorePedWeaponLoadout(ped, g_st.savedWeaponLoadout, true, !missing);
                g_st.soulLastInvCount = readPedInventoryCount(base, ped);
                g_st.soulLastSelectedWpn = callU32(d4off::GET_SELECTED_PED_WEAPON, ped);
            }
        }
        if (g_st.weapRestoreGuardFrames == 0) {
            g_st.weapRestoreGuardPed = 0;
            refreshContinuousFlag();
        }
    }

    // 2. Continuous lightweight Soul-Switch Gun character/body swap watcher
    if (!g_st.soulSwitchGunOn) return;
    if (callBool(d4off::IS_PLAYER_SWITCH_IN_PROGRESS)) {
        g_st.soulWasSwitching = true;
        return;
    }
    if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped) ||
        !callBool(d4off::IS_PLAYER_PLAYING, player) ||
        callBool(d4off::IS_ENTITY_DEAD, ped, 0) ||
        callBool(d4off::IS_CUTSCENE_ACTIVE) || callBool(d4off::IS_CUTSCENE_PLAYING)) {
        return;
    }

    bool pedChanged = (g_st.soulLastPed != 0 && ped != g_st.soulLastPed);
    if (pedChanged || g_st.soulWasSwitching) {
        g_st.soulWasSwitching = false;
        g_st.soulLastPed = ped;
        if (callBool(d4off::IS_PED_HUMAN, ped) && g_st.savedWeaponLoadout.isNonEmpty()) {
            bool missing = isLoadoutMissingOnPed(ped, g_st.savedWeaponLoadout);
            uint32_t curW = callU32(d4off::GET_SELECTED_PED_WEAPON, ped);
            bool needEquip = (g_st.savedWeaponLoadout.selectedWeapon != 0 &&
                              g_st.savedWeaponLoadout.selectedWeapon != d4persist::WEAPON_UNARMED_HASH &&
                              (curW == 0 || curW == d4persist::WEAPON_UNARMED_HASH));
            if (missing || needEquip) {
                restorePedWeaponLoadout(ped, g_st.savedWeaponLoadout, true, true);
                armWeaponRestoreGuard(ped, 75);
            }
            g_st.soulLastInvCount = readPedInventoryCount(base, ped);
            g_st.soulLastSelectedWpn = callU32(d4off::GET_SELECTED_PED_WEAPON, ped);
            return;
        }
    }

    if (g_st.soulLastPed == 0) {
        g_st.soulLastPed = ped;
    }
    if ((frame % 12) == 0 && g_st.weapRestoreGuardFrames == 0 && callBool(d4off::IS_PED_HUMAN, ped)) {
        int invCnt = readPedInventoryCount(base, ped);
        uint32_t curW = callU32(d4off::GET_SELECTED_PED_WEAPON, ped);
        if (invCnt > 0 && (invCnt != g_st.soulLastInvCount || curW != g_st.soulLastSelectedWpn ||
                           !g_st.savedWeaponLoadout.isNonEmpty())) {
            if (capturePedWeaponLoadout(base, ped, g_st.savedWeaponLoadout)) {
                g_st.soulLastInvCount = invCnt;
                g_st.soulLastSelectedWpn = curW;
            }
        }
    }
}

alignas(16) static uint8_t g_tinyCapsuleBuf[0x90] = {0};
using ResetPedCapsuleFn = void (*)(uintptr_t pedPtr, bool resetBounds);

static void restoreTinyPed(uintptr_t base) {
    if (g_st.tinyPedHandle != 0 && g_st.tinyPedPtr != 0 && base != 0) {
        if (callBool(d4off::DOES_ENTITY_EXIST, g_st.tinyPedHandle) &&
            resolveEntityPtr(base, g_st.tinyPedHandle) == g_st.tinyPedPtr) {
            if (g_st.tinyOrigCapsule > 0x10000ULL) {
                *reinterpret_cast<uintptr_t*>(g_st.tinyPedPtr + 0x12b8) = g_st.tinyOrigCapsule;
            }
            *reinterpret_cast<uint16_t*>(g_st.tinyPedPtr + 0xdc) = g_st.tinyOrigSeed;
            callVoid(d4off::SET_PED_CONFIG_FLAG, g_st.tinyPedHandle, 223, 0);
            auto resetFn = reinterpret_cast<ResetPedCapsuleFn>(base + OFF_CPED_RESET_CAPSULE);
            resetFn(g_st.tinyPedPtr, true);
        }
    }
    g_st.tinyPedHandle = 0;
    g_st.tinyPedPtr = 0;
    g_st.tinyOrigCapsule = 0;
    g_st.tinyOrigSeed = 0;
}

static void applyTinyPed(uintptr_t base, int ped) {
    if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return;
    uintptr_t pedPtr = resolveEntityPtr(base, ped);
    if (!pedPtr) {
        callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 223, 1);
        return;
    }
    if (g_st.tinyPedPtr != 0 && g_st.tinyPedPtr != pedPtr) {
        restoreTinyPed(base);
    }
    uintptr_t curCap = *reinterpret_cast<const uintptr_t*>(pedPtr + 0x12b8);
    uintptr_t tinyAddr = reinterpret_cast<uintptr_t>(g_tinyCapsuleBuf);
    if (curCap != tinyAddr) {
        if (curCap > 0x10000ULL) {
            uint8_t ctype = *reinterpret_cast<const uint8_t*>(curCap + 0x0c);
            float gtr = *reinterpret_cast<const float*>(curCap + 0x1c);
            if ((ctype == 1 || ctype == 2) && gtr >= 0.55f && gtr <= 1.65f) {
                g_st.tinyPedHandle = ped;
                g_st.tinyPedPtr = pedPtr;
                g_st.tinyOrigCapsule = curCap;
                g_st.tinyOrigSeed = *reinterpret_cast<const uint16_t*>(pedPtr + 0xdc);

                std::memcpy(g_tinyCapsuleBuf, reinterpret_cast<const void*>(curCap), sizeof(g_tinyCapsuleBuf));
                auto scaleF = [](size_t off, float mult) {
                    float* fp = reinterpret_cast<float*>(g_tinyCapsuleBuf + off);
                    *fp *= mult;
                };
                scaleF(0x1c, 0.50f); // GroundToRootOffset -> aligns feet with 0.50x scaled skeleton
                scaleF(0x20, 0.55f); // ProbeRadius
                for (size_t off = 0x40; off <= 0x5c; off += 4) scaleF(off, 0.55f); // Radius*
                scaleF(0x64, 0.50f); // HeadHeight
                scaleF(0x68, 0.50f); // KneeHeight
                scaleF(0x6c, 0.50f); // CapsuleZOffset
                scaleF(0x70, 0.50f); // HeadHeightCrouched
                scaleF(0x74, 0.50f); // CrouchedCapsuleOffsetZ
                scaleF(0x78, 0.50f); // GroundOffsetExtend
                scaleF(0x7c, 0.50f); // BoatBlockerHeadHeight
                scaleF(0x80, 0.50f); // BoatBlockerZOffset

                *reinterpret_cast<uintptr_t*>(pedPtr + 0x12b8) = tinyAddr;
                *reinterpret_cast<uint16_t*>(pedPtr + 0xdc) = 0; // Forces exact 0.50x visual scale
                callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 223, 1);
                auto resetFn = reinterpret_cast<ResetPedCapsuleFn>(base + OFF_CPED_RESET_CAPSULE);
                resetFn(pedPtr, true);
                return;
            }
        }
        *reinterpret_cast<uint16_t*>(pedPtr + 0xdc) = 0;
        callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 223, 1);
    } else {
        g_st.tinyPedHandle = ped;
        *reinterpret_cast<uint16_t*>(pedPtr + 0xdc) = 0;
        callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 223, 1);
    }
}

static void restoreInvisWeap(int ped) {
    if (g_st.lastInvisWeapEnt && callBool(d4off::DOES_ENTITY_EXIST, g_st.lastInvisWeapEnt)) {
        callVoid(d4off::SET_ENTITY_VISIBLE, g_st.lastInvisWeapEnt, 1, 0);
    }
    g_st.lastInvisWeapEnt = 0;
    if (ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
        int curW = callInt(d4off::GET_CURRENT_PED_WEAPON_ENTITY_INDEX, ped, 0);
        if (curW && callBool(d4off::DOES_ENTITY_EXIST, curW)) {
            callVoid(d4off::SET_ENTITY_VISIBLE, curW, 1, 0);
        }
    }
}

static void applyInvisWeapTick(int ped) {
    if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return;
    int wepEnt = callInt(d4off::GET_CURRENT_PED_WEAPON_ENTITY_INDEX, ped, 0);
    if (wepEnt != g_st.lastInvisWeapEnt) {
        if (g_st.lastInvisWeapEnt && callBool(d4off::DOES_ENTITY_EXIST, g_st.lastInvisWeapEnt)) {
            callVoid(d4off::SET_ENTITY_VISIBLE, g_st.lastInvisWeapEnt, 1, 0);
        }
        g_st.lastInvisWeapEnt = wepEnt;
    }
    if (wepEnt && callBool(d4off::DOES_ENTITY_EXIST, wepEnt)) {
        callVoid(d4off::SET_ENTITY_VISIBLE, wepEnt, 0, 0);
    }
}

using LightsBuildDrawListFn = void (*)(void*);
static LightsBuildDrawListFn g_origLightsBuildDrawList = nullptr;
static std::atomic<bool> g_snowHooked{false};
static int32_t g_xmasWeatherIdx = -2;

static void hookedLightsBuildDrawList(void* self) {
    if (!g_origLightsBuildDrawList) return;
    if (!g_st.snowOnTerrain.load(std::memory_order_relaxed)) {
        g_origLightsBuildDrawList(self);
        return;
    }
    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    if (!base) {
        g_origLightsBuildDrawList(self);
        return;
    }
    if (g_xmasWeatherIdx == -2) {
        int32_t found = -1;
        uint32_t count = *reinterpret_cast<const uint32_t*>(base + OFF_WEATHER_TYPES);
        if (count > 32) count = 32;
        for (uint32_t i = 0; i < count; ++i) {
            uint32_t h = *reinterpret_cast<const uint32_t*>(base + OFF_WEATHER_TYPES + static_cast<uintptr_t>(i) * 0xc4ULL + 4ULL);
            if (h == 0xaac9c895U) { // joaat("XMAS")
                found = static_cast<int32_t>(i);
                break;
            }
        }
        if (found >= 0) {
            g_xmasWeatherIdx = found;
        } else {
            g_origLightsBuildDrawList(self);
            return;
        }
    }
    auto* pNet  = reinterpret_cast<uint8_t*>(base + OFF_NET_GAME_IN_PROGRESS);
    auto* pCurr = reinterpret_cast<int32_t*>(base + OFF_WEATHER_CURR);
    auto* pNext = reinterpret_cast<int32_t*>(base + OFF_WEATHER_NEXT);
    uint8_t savedNet  = *pNet;
    int32_t savedCurr = *pCurr;
    int32_t savedNext = *pNext;
    *pNet  = 1;
    *pCurr = g_xmasWeatherIdx;
    *pNext = g_xmasWeatherIdx;
    g_origLightsBuildDrawList(self);
    *pNet  = savedNet;
    *pCurr = savedCurr;
    *pNext = savedNext;
}
static void applySnowOnTerrain(bool on) {
    if (g_natAddr[d4off::FORCE_GROUND_SNOW_PASS_B3889] != 0) {
        callVoid(d4off::FORCE_GROUND_SNOW_PASS_B3889, on ? 1 : 0);
    }
    callVoid(d4off::USE_SNOW_FOOT_VFX_WHEN_UNSHELTERED, on ? 1 : 0);
    callVoid(d4off::USE_SNOW_WHEEL_VFX_WHEN_UNSHELTERED, on ? 1 : 0);
    callVoid(d4off::SET_SNOW, f2u(on ? 1.0f : -1.0f));
}

// Runtime shop_controller MP-in-SP guard (0 native calls, ~5ns steady-state, preserves SP shops!)
static uintptr_t g_shopProgScanned = 0;
static std::vector<uint32_t> g_mpAllowGlobals;

static inline uint8_t readScrCodeByte(uint8_t* const* blocks, uint32_t pc) {
    return blocks[pc >> 14][pc & 0x3fffU];
}

static inline void writeScrCodeByte(uint8_t* const* blocks, uint32_t pc, uint8_t v) {
    blocks[pc >> 14][pc & 0x3fffU] = v;
}

static uintptr_t findScrProgramByHash(uintptr_t base, uint32_t nameHash, const char* expectedName) {
    const uint8_t* tbl = reinterpret_cast<const uint8_t*>(base + OFF_SCR_PROG_HASH);
    uint8_t idx = tbl[(nameHash & 0x1fU) + 1U];
    for (int steps = 0; idx != 0 && steps < 256; ++steps) {
        uintptr_t prog = *reinterpret_cast<const uintptr_t*>(tbl + static_cast<size_t>(idx) * 8U + 0xd8U);
        if (prog && *reinterpret_cast<const uint32_t*>(prog + 0x58) == nameHash) {
            if (expectedName) {
                const char* sname = *reinterpret_cast<const char* const*>(prog + 0x60);
                if (sname && std::strcmp(sname, expectedName) != 0) {
                    idx = tbl[static_cast<size_t>(idx) + 0x21U];
                    continue;
                }
            }
            return prog;
        }
        idx = tbl[static_cast<size_t>(idx) + 0x21U];
    }
    return 0;
}

static void assertMpAllowGlobals(uintptr_t base) {
    if (g_mpAllowGlobals.empty()) return;
    auto** globals = reinterpret_cast<int64_t**>(base + OFF_SCR_GLOBALS);
    const auto* sizes = reinterpret_cast<const uint32_t*>(base + OFF_SCR_GLOBAL_SIZES);
    for (uint32_t gIdx : g_mpAllowGlobals) {
        uint32_t blk = gIdx >> 18;
        uint32_t off = gIdx & 0x3ffffU;
        if (blk < 64 && globals[blk] != nullptr && off < sizes[blk]) {
            int64_t cur = globals[blk][off];
            if (cur == 0 || cur == 1) {
                globals[blk][off] = 1;
            }
        }
    }
}

static void maintainMpVehiclesInSp(uintptr_t base) {
    if (!base) return;
    static constexpr uint32_t HASH_SHOP_CONTROLLER = 0x39da738bU;
    uintptr_t prog = findScrProgramByHash(base, HASH_SHOP_CONTROLLER, "shop_controller");
    if (!prog) {
        g_shopProgScanned = 0;
        return;
    }
    if (prog == g_shopProgScanned) {
        assertMpAllowGlobals(base);
        return;
    }
    g_shopProgScanned = prog;
    g_mpAllowGlobals.clear();

    uint8_t** codeBlocks = *reinterpret_cast<uint8_t***>(prog + 0x10);
    uint32_t  codeSize   = *reinterpret_cast<const uint32_t*>(prog + 0x1c);
    uint32_t  natCount   = *reinterpret_cast<const uint32_t*>(prog + 0x2c);
    uintptr_t* natives   = *reinterpret_cast<uintptr_t**>(prog + 0x40);
    if (!codeBlocks || !natives || codeSize < 16 || codeSize > (8U << 20) || natCount == 0 || natCount > 16384) {
        return;
    }
    uint32_t numPages = (codeSize + 0x3fffU) >> 14;
    for (uint32_t pg = 0; pg < numPages; ++pg) {
        if (!codeBlocks[pg]) return;
    }

    int idxDecorExist = -1, idxDecorGet = -1, idxNetInProg = -1;
    int idxDelVeh = -1, idxNoLonger = -1, idxLeaveVeh = -1, idxLeaveAny = -1, idxLockDoors = -1;
    uintptr_t pDecorExist = g_natAddr[d4off::DECOR_EXIST_ON];
    uintptr_t pDecorGet   = g_natAddr[d4off::DECOR_GET_INT];
    uintptr_t pNetInProg  = g_natAddr[d4off::NETWORK_IS_GAME_IN_PROGRESS];
    uintptr_t pDelVeh     = g_natAddr[d4off::DELETE_VEHICLE];
    uintptr_t pNoLonger   = g_natAddr[d4off::SET_ENTITY_AS_NO_LONGER_NEEDED];
    uintptr_t pLeaveVeh   = g_natAddr[d4off::TASK_LEAVE_VEHICLE];
    uintptr_t pLeaveAny   = g_natAddr[d4off::TASK_LEAVE_ANY_VEHICLE];
    uintptr_t pLockDoors  = g_natAddr[d4off::SET_VEHICLE_DOORS_LOCKED];

    for (uint32_t i = 0; i < natCount; ++i) {
        uintptr_t fn = natives[i];
        if (fn == pDecorExist) idxDecorExist = static_cast<int>(i);
        else if (fn == pDecorGet) idxDecorGet = static_cast<int>(i);
        else if (fn == pNetInProg) idxNetInProg = static_cast<int>(i);
        else if (fn == pDelVeh) idxDelVeh = static_cast<int>(i);
        else if (fn == pNoLonger) idxNoLonger = static_cast<int>(i);
        else if (fn == pLeaveVeh) idxLeaveVeh = static_cast<int>(i);
        else if (fn == pLeaveAny) idxLeaveAny = static_cast<int>(i);
        else if (fn == pLockDoors) idxLockDoors = static_cast<int>(i);
    }

    const uint8_t* insnSizes = reinterpret_cast<const uint8_t*>(base + OFF_SCR_INSN_SIZES);
    struct FuncInfo {
        uint32_t start = 0;
        uint32_t enterLen = 0;
        uint8_t  paramCount = 0;
        bool     hasDecor = false;
        bool     hasEject = false;
        bool     hasNet = false;
        std::vector<uint32_t> highGlobals;
    };
    struct CallSite {
        uint32_t target = 0;
        std::vector<uint32_t> recentGlobals;
    };
    std::vector<FuncInfo> funcs;
    std::vector<CallSite> calls;
    std::vector<std::pair<uint32_t, uint32_t>> recentGlobWindow; // (pc, gIdx)

    FuncInfo cur{};
    bool inFunc = false;
    uint32_t pc = 0;
    while (pc < codeSize) {
        uint8_t op = readScrCodeByte(codeBlocks, pc);
        uint32_t len = 1;
        if (op == 0x2d) { // ENTER
            if (pc + 5 > codeSize) break;
            if (inFunc) funcs.push_back(std::move(cur));
            cur = FuncInfo{};
            cur.start = pc;
            cur.paramCount = readScrCodeByte(codeBlocks, pc + 1);
            len = 5U + static_cast<uint32_t>(readScrCodeByte(codeBlocks, pc + 4));
            cur.enterLen = len;
            inFunc = true;
            recentGlobWindow.clear();
        } else if (op == 0x65) { // SWITCH
            if (pc + 2 > codeSize) break;
            len = 2U + 6U * static_cast<uint32_t>(readScrCodeByte(codeBlocks, pc + 1));
        } else if (op < 0x83) {
            len = insnSizes[op];
            if (len == 0) len = 1;
        }
        if (pc + len > codeSize) break;

        if (inFunc) {
            if (op == 0x2c && len == 4) { // NATIVE (big-endian u16 index at pc+2, pc+3)
                int nIdx = (static_cast<int>(readScrCodeByte(codeBlocks, pc + 2)) << 8) |
                           static_cast<int>(readScrCodeByte(codeBlocks, pc + 3));
                if (nIdx == idxDecorExist || nIdx == idxDecorGet) cur.hasDecor = true;
                if (nIdx == idxDelVeh || nIdx == idxNoLonger || nIdx == idxLeaveVeh ||
                    nIdx == idxLeaveAny || nIdx == idxLockDoors) cur.hasEject = true;
                if (nIdx == idxNetInProg) cur.hasNet = true;
            } else if ((op == 0x61 || op == 0x62) && len == 4) { // GLOBAL_U24 / GLOBAL_U24_LOAD (24-bit LE)
                uint32_t gIdx = static_cast<uint32_t>(readScrCodeByte(codeBlocks, pc + 1)) |
                                (static_cast<uint32_t>(readScrCodeByte(codeBlocks, pc + 2)) << 8) |
                                (static_cast<uint32_t>(readScrCodeByte(codeBlocks, pc + 3)) << 16);
                uint32_t blk = gIdx >> 18;
                if (blk >= 16 && blk <= 20) {
                    if (std::find(cur.highGlobals.begin(), cur.highGlobals.end(), gIdx) == cur.highGlobals.end()) {
                        cur.highGlobals.push_back(gIdx);
                    }
                    recentGlobWindow.emplace_back(pc, gIdx);
                }
            } else if (op == 0x5d && len == 4) { // CALL (24-bit LE)
                uint32_t tgt = static_cast<uint32_t>(readScrCodeByte(codeBlocks, pc + 1)) |
                               (static_cast<uint32_t>(readScrCodeByte(codeBlocks, pc + 2)) << 8) |
                               (static_cast<uint32_t>(readScrCodeByte(codeBlocks, pc + 3)) << 16);
                CallSite cs{};
                cs.target = tgt;
                for (const auto& rg : recentGlobWindow) {
                    if (pc >= rg.first && (pc - rg.first) <= 64U) {
                        if (std::find(cs.recentGlobals.begin(), cs.recentGlobals.end(), rg.second) == cs.recentGlobals.end()) {
                            cs.recentGlobals.push_back(rg.second);
                        }
                    }
                }
                if (!cs.recentGlobals.empty()) calls.push_back(std::move(cs));
            }
        }
        pc += len;
    }
    if (inFunc) funcs.push_back(std::move(cur));

    std::vector<const FuncInfo*> matched;
    for (const auto& f : funcs) {
        if (f.hasDecor && f.hasEject) matched.push_back(&f);
    }
    if (matched.empty()) {
        for (const auto& f : funcs) {
            if (f.hasNet && f.hasEject) matched.push_back(&f);
        }
    }

    auto** globals = reinterpret_cast<int64_t**>(base + OFF_SCR_GLOBALS);
    const auto* sizes = reinterpret_cast<const uint32_t*>(base + OFF_SCR_GLOBAL_SIZES);
    auto addCandidateGlobal = [&](uint32_t gIdx) {
        uint32_t blk = gIdx >> 18;
        uint32_t off = gIdx & 0x3ffffU;
        if (blk >= 64 || globals[blk] == nullptr || off >= sizes[blk]) return;
        int64_t val = globals[blk][off];
        if (val != 0 && val != 1) return; // Strictly boolean flag safety check
        if (std::find(g_mpAllowGlobals.begin(), g_mpAllowGlobals.end(), gIdx) == g_mpAllowGlobals.end()) {
            g_mpAllowGlobals.push_back(gIdx);
        }
    };

    for (const FuncInfo* f : matched) {
        for (uint32_t g : f->highGlobals) addCandidateGlobal(g);
        for (const auto& cs : calls) {
            if (cs.target == f->start) {
                for (uint32_t g : cs.recentGlobals) addCandidateGlobal(g);
            }
        }
    }

    int patchedCount = 0;
    if (!g_mpAllowGlobals.empty()) {
        assertMpAllowGlobals(base);
    } else {
        // Fallback: early-return ONLY the dedicated MP-despawn helper (never main at pc==0!)
        for (const FuncInfo* f : matched) {
            if (f->hasDecor && f->hasEject && f->start > 0 && f->enterLen >= 5 &&
                f->start + f->enterLen + 3 <= codeSize) {
                uint32_t patchPc = f->start + f->enterLen;
                writeScrCodeByte(codeBlocks, patchPc + 0, 0x2e); // LEAVE
                writeScrCodeByte(codeBlocks, patchPc + 1, f->paramCount);
                writeScrCodeByte(codeBlocks, patchPc + 2, 0x00);
                ++patchedCount;
            }
        }
    }
    LOGI("shop_controller MP-in-SP guard: funcs=%zu globals=%zu patched=%d",
         matched.size(), g_mpAllowGlobals.size(), patchedCount);
}

static void triggerNamedPtfxAtCoord(const ScrVec3& pos, int mode) {
    static const char* kAssets[] = {
        "", "scr_indep_fireworks", "core", "scr_rcbarry2", "scr_rcbarry1"
    };
    static const char* kEffects[] = {
        "", "scr_indep_firework_starburst", "ent_dst_elec_fire_sp", "scr_clown_appears", "scr_alien_disintegrate"
    };
    if (mode <= 0 || mode > 4) return;
    const char* asset = kAssets[mode];
    const char* fx = kEffects[mode];
    if (!callBool(d4off::HAS_NAMED_PTFX_ASSET_LOADED, ptrArg(asset))) {
        callVoid(d4off::REQUEST_NAMED_PTFX_ASSET, ptrArg(asset));
        return;
    }
    callVoid(d4off::USE_PARTICLE_FX_ASSET, ptrArg(asset));
    callVoid(d4off::START_PARTICLE_FX_NON_LOOPED_AT_COORD, ptrArg(fx),
             f2u(pos.x), f2u(pos.y), f2u(pos.z), f2u(0.0f), f2u(0.0f), f2u(0.0f),
             f2u(0.9f), 0, 0, 0);
}

static std::string queryDoorStateStr(int ped) {
    int veh = getPlayerVeh(ped);
    if (!veh) return "0,0,0,0,0,0,0,0,0,0";
    int openMask = 0;
    int brokenMask = 0;
    for (int i = 0; i < 8; ++i) {
        float ang = callFloat(d4off::GET_VEHICLE_DOOR_ANGLE_RATIO, veh, i);
        if (ang > 0.10f) openMask |= (1 << i);
        if (callBool(d4off::IS_VEHICLE_DOOR_DAMAGED, veh, i)) brokenMask |= (1 << i);
    }
    int lockSt = callInt(d4off::GET_VEHICLE_DOOR_LOCK_STATUS, veh);
    int locked = (lockSt >= 2) ? 1 : 0;
    int roofSt = callInt(d4off::GET_CONVERTIBLE_ROOF_STATE, veh);
    int fBump = callBool(d4off::IS_VEHICLE_BUMPER_BROKEN_OFF, veh, 1) ? 1 : 0;
    int rBump = callBool(d4off::IS_VEHICLE_BUMPER_BROKEN_OFF, veh, 0) ? 1 : 0;
    int engOn = callBool(d4off::GET_IS_VEHICLE_ENGINE_RUNNING, veh) ? 1 : 0;
    int extrasOn = 0, extrasExist = 0;
    for (int e = 1; e <= 12; ++e) {
        if (callBool(d4off::DOES_EXTRA_EXIST, veh, e)) {
            extrasExist |= (1 << (e - 1));
            if (callBool(d4off::IS_VEHICLE_EXTRA_TURNED_ON, veh, e)) {
                extrasOn |= (1 << (e - 1));
            }
        }
    }
    char buf[128];
    std::snprintf(buf, sizeof(buf), "1,%d,%d,%d,%d,%d,%d,%d,%d,%d",
                  openMask, brokenMask, locked, roofSt, fBump, rBump, engOn, extrasOn, extrasExist);
    return std::string(buf);
}

static void releaseSpoonerCarry() {
    if (g_st.spoonerGrabbed) {
        if (g_st.spoonerEnt && callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) {
            if (g_st.spoonerCarryNoColl && !g_st.spoonerEntNoColl) {
                callVoid(d4off::SET_ENTITY_COLLISION, g_st.spoonerEnt, 1, 1);
            }
            if (g_st.spnFreezeOnMove) {
                callVoid(d4off::FREEZE_ENTITY_POSITION, g_st.spoonerEnt, 1);
                g_st.spoonerFrozen = true;
            }
        }
        g_st.spoonerGrabbed = false;
        g_st.spoonerCarryNoColl = false;
    }
}

static void destroyFreeCamHandle() {
    if (g_st.freeCamHandle != -1) {
        callVoid(d4off::RENDER_SCRIPT_CAMS, 0, 0, 0, 1, 0, 0);
        callVoid(d4off::SET_CAM_ACTIVE, g_st.freeCamHandle, 0);
        callVoid(d4off::DESTROY_CAM, g_st.freeCamHandle, 0);
        g_st.freeCamHandle = -1;
        if (!g_st.cutHasFocus) {
            callVoid(d4off::CLEAR_FOCUS);
        }
    }
}

static void disableFreeCam() {
    g_st.freeCamOn = false;
    g_st.spoonerCamOn = false;
    releaseSpoonerCarry();
    destroyFreeCamHandle();
}

static void disableCinematicScriptCam() {
    if (g_st.cinematicCamHandle != -1) {
        if (!isAnyFreeCamActive()) {
            callVoid(d4off::RENDER_SCRIPT_CAMS, 0, 1, 350, 1, 0, 0);
        }
        callVoid(d4off::SET_CAM_ACTIVE, g_st.cinematicCamHandle, 0);
        callVoid(d4off::DESTROY_CAM, g_st.cinematicCamHandle, 0);
        g_st.cinematicCamHandle = -1;
    }
    g_st.cinematicCamHasPos = false;
    g_st.cinematicCamShotTicks = 0;
}

static void stopTopDown();

static bool ensureFreeCamCreated() {
    if (g_st.freeCamHandle != -1) return true;
    stopTopDown();
    disableCinematicScriptCam();
    ScrVec3 gp = callVec3(d4off::GET_GAMEPLAY_CAM_COORD);
    ScrVec3 gr = callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2);
    float fov = callFloat(d4off::GET_GAMEPLAY_CAM_FOV);
    if (fov < 20.0f || fov > 120.0f) fov = 55.0f;
    int cam = callInt(d4off::CREATE_CAM, ptrArg("DEFAULT_SCRIPTED_CAMERA"), 1);
    if (cam == -1) return false;
    g_st.freeCamHandle = cam;
    g_st.freeCamPos = gp;
    g_st.freeCamPitch = gr.x;
    g_st.freeCamYaw = gr.z;
    g_st.freeCamFocusTick = 0;
    callVoid(d4off::SET_CAM_COORD, cam, f2u(gp.x), f2u(gp.y), f2u(gp.z));
    callVoid(d4off::SET_CAM_ROT, cam, f2u(gr.x), f2u(0.0f), f2u(gr.z), 2);
    callVoid(d4off::SET_CAM_FOV, cam, f2u(fov));
    callVoid(d4off::SET_CAM_ACTIVE, cam, 1);
    callVoid(d4off::RENDER_SCRIPT_CAMS, 1, 0, 0, 1, 0, 0);
    return true;
}

static void updateFreeCamMotion(float mx, float my, float mz, float lx, float ly,
                                float swipeDx, float swipeDy, float spd) {
    if (g_st.freeCamHandle == -1) return;
    g_st.freeCamYaw -= (lx * 3.0f + swipeDx);
    g_st.freeCamPitch = std::max(-85.0f, std::min(85.0f, g_st.freeCamPitch + ly * 2.4f + swipeDy));
    ScrVec3 fwd = rotToDir(g_st.freeCamPitch, g_st.freeCamYaw);
    ScrVec3 right = rotToDir(0.0f, g_st.freeCamYaw - 90.0f);
    float step = 0.65f * spd;
    g_st.freeCamPos.x += (fwd.x * my + right.x * mx) * step;
    g_st.freeCamPos.y += (fwd.y * my + right.y * mx) * step;
    g_st.freeCamPos.z += (fwd.z * my + mz) * step;
    callVoid(d4off::SET_CAM_COORD, g_st.freeCamHandle,
             f2u(g_st.freeCamPos.x), f2u(g_st.freeCamPos.y), f2u(g_st.freeCamPos.z));
    callVoid(d4off::SET_CAM_ROT, g_st.freeCamHandle,
             f2u(g_st.freeCamPitch), f2u(0.0f), f2u(g_st.freeCamYaw), 2);
    if ((++g_st.freeCamFocusTick & 15) == 0 && !g_st.cutHasFocus &&
        !isTeleportInProgress() &&
        !callBool(d4off::IS_SCREEN_FADING_OUT) &&
        !callBool(d4off::IS_SCREEN_FADED_OUT) &&
        !callBool(d4off::GET_IS_LOADING_SCREEN_ACTIVE) &&
        std::isfinite(g_st.freeCamPos.x) && std::fabs(g_st.freeCamPos.x) < 16000.0f &&
        std::fabs(g_st.freeCamPos.y) < 16000.0f) {
        callVoid(d4off::SET_FOCUS_POS_AND_VEL,
                 f2u(g_st.freeCamPos.x), f2u(g_st.freeCamPos.y), f2u(g_st.freeCamPos.z),
                 f2u(0.0f), f2u(0.0f), f2u(0.0f));
    }
}

static void suppressAllCameraShakes(bool forceNativeCalls) {
    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    bool hadGpDirShake = forceNativeCalls;

    if (base) {
        using StopExpFn = void(*)(void*);
        using StopCamFn = void(*)(void*, bool);
        auto stopExp = reinterpret_cast<StopExpFn>(base + OFF_CAM_STOP_EXPLOSION_SHAKES);
        auto stopCam = reinterpret_cast<StopCamFn>(base + OFF_CAM_BASE_STOP_SHAKING);

        void* stoppedCams[8] = {};
        int stoppedCount = 0;
        auto stopCamIfShaking = [&](void* cam) {
            if (!cam) return;
            for (int i = 0; i < stoppedCount; ++i) {
                if (stoppedCams[i] == cam) return;
            }
            if (stoppedCount < 8) stoppedCams[stoppedCount++] = cam;
            uint16_t cnt = *reinterpret_cast<uint16_t*>(reinterpret_cast<uintptr_t>(cam) + 0x1e8);
            if (cnt > 0) stopCam(cam, true);
        };

        void* gpDir = *reinterpret_cast<void**>(base + OFF_CAM_GAMEPLAY_DIRECTOR);
        if (gpDir) {
            uintptr_t gp = reinterpret_cast<uintptr_t>(gpDir);
            if (*reinterpret_cast<uint16_t*>(gp + 0x310) > 0) {
                stopExp(gpDir);
            }
            if (*reinterpret_cast<void**>(gp + 0x2d0) != nullptr) {
                hadGpDirShake = true;
            }
            stopCamIfShaking(*reinterpret_cast<void**>(gp + 0x2c0));
            stopCamIfShaking(*reinterpret_cast<void**>(gp + 0x2c8));
            stopCamIfShaking(*reinterpret_cast<void**>(gp + 0x3c0));
        }

        void* cinDir = *reinterpret_cast<void**>(base + OFF_CAM_CINEMATIC_DIRECTOR);
        if (cinDir) {
            uintptr_t cd = reinterpret_cast<uintptr_t>(cinDir);
            if (*reinterpret_cast<void**>(cd + 0x2d0) != nullptr) {
                callVoid(d4off::STOP_CINEMATIC_CAM_SHAKING, 1);
            }
            stopCamIfShaking(*reinterpret_cast<void**>(cd + 0x2c0));
            stopCamIfShaking(*reinterpret_cast<void**>(cd + 0x2c8));
        }

        void* scrDir = *reinterpret_cast<void**>(base + OFF_CAM_SCRIPTED_DIRECTOR);
        if (scrDir) {
            uintptr_t sd = reinterpret_cast<uintptr_t>(scrDir);
            if (*reinterpret_cast<void**>(sd + 0x2d0) != nullptr) {
                callVoid(d4off::STOP_SCRIPT_GLOBAL_SHAKING, 1);
            }
            stopCamIfShaking(*reinterpret_cast<void**>(sd + 0x2c0));
            stopCamIfShaking(*reinterpret_cast<void**>(sd + 0x2c8));
        }
    }

    if (hadGpDirShake) {
        callVoid(d4off::STOP_GAMEPLAY_CAM_SHAKING, 1);
        callVoid(d4off::SET_GAMEPLAY_CAM_SHAKE_AMPLITUDE, f2u(0.0f));
    }
    if (forceNativeCalls) {
        callVoid(d4off::STOP_CINEMATIC_CAM_SHAKING, 1);
        callVoid(d4off::SET_CINEMATIC_CAM_SHAKE_AMPLITUDE, f2u(0.0f));
        callVoid(d4off::STOP_SCRIPT_GLOBAL_SHAKING, 1);
        callVoid(d4off::STOP_CUTSCENE_CAM_SHAKING, 1);
        callVoid(d4off::STOP_CONTROL_SHAKE, 0);
    }
}

static bool isValidWorldPos(const ScrVec3& p) {
    return std::isfinite(p.x) && std::isfinite(p.y) && std::isfinite(p.z) &&
           (std::fabs(p.x) > 1.0f || std::fabs(p.y) > 1.0f);
}

static float distSq3(const ScrVec3& a, const ScrVec3& b) {
    float dx = a.x - b.x, dy = a.y - b.y, dz = a.z - b.z;
    return dx * dx + dy * dy + dz * dz;
}

static bool isNorthYanktonCoord(const ScrVec3& p) {
    return p.x > 2500.0f && p.y < -3000.0f;
}

static void requestCutsceneTempIpl(const char* ipl) {
    if (!ipl || !*ipl) return;
    if (!callBool(d4off::IS_IPL_ACTIVE, ptrArg(ipl))) {
        callVoid(d4off::REQUEST_IPL, ptrArg(ipl));
        g_st.cutTempIpls.push_back(ipl);
    }
}

static void ensureNorthYanktonIplsForCutscene() {
    if (g_st.cutNeedsNY) return;
    g_st.cutNeedsNY = true;
    static const char* kCutNY[] = {
        "plg_01","prologue01","prologue01_lod","prologue01c","prologue01c_lod",
        "prologue01d","prologue01d_lod","prologue01e","prologue01e_lod",
        "prologue01f","prologue01f_lod","prologue01g","prologue01h","prologue01h_lod",
        "prologue01i","prologue01i_lod","prologue01j","prologue01j_lod",
        "prologue01k","prologue01k_lod","prologue01z","prologue01z_lod",
        "plg_02","prologue02","prologue02_lod",
        "plg_03","prologue03","prologue03_lod","prologue03b","prologue03b_lod",
        "prologue03_grv_fun","prologue03_grv_cov","prologue03_grv_cov_lod","prologue_grv_torch",
        "plg_04","prologue04","prologue04_lod","prologue04b","prologue04b_lod",
        "plg_05","prologue05","prologue05_lod","prologue05b","prologue05b_lod",
        "plg_06","prologue06","prologue06_lod","prologue06b","prologue06b_lod",
        "prologue06_int","prologue06_int_lod","prologue06_pannel","prologue06_pannel_lod",
        "prologue_m2_door","prologue_m2_door_lod",
        "plg_occl_00","prologue_occl","prologuerd","prologuerdb",
        "prologue_DistantLights","prologue_LODLights","DES_Prologue_root"
    };
    for (const char* ipl : kCutNY) {
        requestCutsceneTempIpl(ipl);
    }
}

static void ensureTrevorTrailerIplForCutscene() {
    if (!callBool(d4off::IS_IPL_ACTIVE, ptrArg("trevorstrailertidy")) &&
        !callBool(d4off::IS_IPL_ACTIVE, ptrArg("trevorstrailertrash"))) {
        requestCutsceneTempIpl("trevorstrailertrash");
    }
}

static int pinCutsceneInteriorAt(const ScrVec3& pos) {
    if (!isValidWorldPos(pos)) return 0;
    int intr = callInt(d4off::GET_INTERIOR_AT_COORDS, f2u(pos.x), f2u(pos.y), f2u(pos.z));
    if (!intr || !callBool(d4off::IS_VALID_INTERIOR, intr)) {
        intr = callInt(d4off::GET_INTERIOR_AT_COORDS, f2u(pos.x), f2u(pos.y), f2u(pos.z + 1.5f));
    }
    if (intr && callBool(d4off::IS_VALID_INTERIOR, intr)) {
        bool already = false;
        for (int existing : g_st.cutPinnedInteriors) {
            if (existing == intr) { already = true; break; }
        }
        if (!already) {
            callVoid(d4off::PIN_INTERIOR_IN_MEMORY, intr);
            callVoid(d4off::REFRESH_INTERIOR, intr);
            g_st.cutPinnedInteriors.push_back(intr);
        }
        return intr;
    }
    return 0;
}

static void setCutsceneStreamingFocus(const ScrVec3& pos) {
    if (!isValidWorldPos(pos)) return;
    callVoid(d4off::SET_FOCUS_POS_AND_VEL,
             f2u(pos.x), f2u(pos.y), f2u(pos.z), f2u(0.0f), f2u(0.0f), f2u(0.0f));
    callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(pos.x), f2u(pos.y), f2u(pos.z));
    g_st.cutFocusPos = pos;
    g_st.cutHasFocus = true;
}

static void queryCutsceneSectionOrigins(const std::string& cutName) {
    g_st.cutSectionOrigins.clear();
    g_st.cutPrimaryPos = ScrVec3();
    g_st.cutSecondaryPos = ScrVec3();
    g_st.cutHasSecondary = false;

    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    if (base) {
        void* cutsMgr = *reinterpret_cast<void**>(base + OFF_CUTSCENE_MANAGER);
        if (cutsMgr) {
            using GetOrientFn = void(*)(void*, int, float*);
            auto getOrient = reinterpret_cast<GetOrientFn>(base + OFF_CUTSMGR_GET_SCENE_ORIENT);
            int32_t secCount = *reinterpret_cast<int32_t*>(reinterpret_cast<uintptr_t>(cutsMgr) + 0xa20);
            int n = (secCount > 0) ? std::min<int>(secCount, 32) : 1;
            for (int i = 0; i < n; ++i) {
                alignas(16) float mat[16] = {};
                getOrient(cutsMgr, i, mat);
                ScrVec3 p(mat[12], mat[13], mat[14]);
                g_st.cutSectionOrigins.push_back(p);
                if (!isValidWorldPos(g_st.cutPrimaryPos) && isValidWorldPos(p)) {
                    g_st.cutPrimaryPos = p;
                }
            }
        }
    }

    // Known fallback origins only if CutSceneManager returned (0,0,0)
    if (!isValidWorldPos(g_st.cutPrimaryPos)) {
        if (cutName == "pro_mcs_1") g_st.cutPrimaryPos = ScrVec3(5309.5f, -5212.3f, 83.5f);
        else if (cutName == "pro_mcs_7_concat") g_st.cutPrimaryPos = ScrVec3(3360.2f, -4849.7f, 111.8f);
        else if (cutName == "arm_1_mcs_2_concat") g_st.cutPrimaryPos = ScrVec3(-1635.0f, -1028.0f, 13.0f);
        else if (cutName == "trv_1_mcs_1_p1") g_st.cutPrimaryPos = ScrVec3(1972.6f, 3817.0f, 33.4f);
    }

    // Check if any section sits in North Yankton or Trevor's Trailer, and find first distant secondary section
    if (isValidWorldPos(g_st.cutPrimaryPos)) {
        if (isNorthYanktonCoord(g_st.cutPrimaryPos)) {
            ensureNorthYanktonIplsForCutscene();
        }
        if (std::fabs(g_st.cutPrimaryPos.x - 1972.6f) < 120.0f && std::fabs(g_st.cutPrimaryPos.y - 3817.0f) < 120.0f) {
            ensureTrevorTrailerIplForCutscene();
        }
        for (const ScrVec3& s : g_st.cutSectionOrigins) {
            if (!isValidWorldPos(s)) continue;
            if (isNorthYanktonCoord(s)) ensureNorthYanktonIplsForCutscene();
            if (std::fabs(s.x - 1972.6f) < 120.0f && std::fabs(s.y - 3817.0f) < 120.0f) {
                ensureTrevorTrailerIplForCutscene();
            }
            if (!g_st.cutHasSecondary && distSq3(s, g_st.cutPrimaryPos) > (250.0f * 250.0f)) {
                g_st.cutSecondaryPos = s;
                g_st.cutHasSecondary = true;
            }
        }
    }
}

static void cleanupCutsceneResources() {
    if (callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) {
        callVoid(d4off::NEW_LOAD_SCENE_STOP);
    }
    if (g_st.cutHasFocus) {
        callVoid(d4off::CLEAR_FOCUS);
        g_st.cutHasFocus = false;
    }
    for (int intr : g_st.cutPinnedInteriors) {
        if (intr && callBool(d4off::IS_VALID_INTERIOR, intr)) {
            callVoid(d4off::UNPIN_INTERIOR, intr);
        }
    }
    g_st.cutPinnedInteriors.clear();
    for (const char* ipl : g_st.cutTempIpls) {
        if (ipl && *ipl) callVoid(d4off::REMOVE_IPL, ptrArg(ipl));
    }
    g_st.cutTempIpls.clear();
    g_st.cutSectionOrigins.clear();
    g_st.pendingCutscene.clear();
    g_st.pendingCutsceneTicks = 0;
    g_st.cutState = 0;
    g_st.cutTicks = 0;
    g_st.cutMinTicks = 0;
    g_st.cutLastSec = -1;
    g_st.cutWaitInteriorId = 0;
    g_st.cutHasSecondary = false;
    g_st.cutNeedsNY = false;
    callVoid(d4off::REMOVE_CUTSCENE);
    if (!callBool(d4off::IS_SCREEN_FADED_IN) && !callBool(d4off::IS_SCREEN_FADING_IN)) {
        callVoid(d4off::DO_SCREEN_FADE_IN, 500);
    }
    refreshContinuousFlag();
}

static void tickCutscenePlayer() {
    if (g_st.cutState == 0) return;
    if (g_st.cutState != 5 && callBool(d4off::IS_PAUSE_MENU_ACTIVE)) return;

    if (g_st.cutState == 1) {
        // Wait for REQUEST_CUTSCENE to load
        if (callBool(d4off::HAS_CUTSCENE_LOADED)) {
            queryCutsceneSectionOrigins(g_st.pendingCutscene);
            if (!isValidWorldPos(g_st.cutPrimaryPos)) {
                callVoid(d4off::START_CUTSCENE, 0);
                g_st.cutState = 5;
                g_st.cutTicks = 0;
                g_st.cutLastSec = -1;
                return;
            }
            if (g_st.cutHasSecondary) {
                setCutsceneStreamingFocus(g_st.cutSecondaryPos);
                if (callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) callVoid(d4off::NEW_LOAD_SCENE_STOP);
                callBool(d4off::NEW_LOAD_SCENE_START_SPHERE,
                         f2u(g_st.cutSecondaryPos.x), f2u(g_st.cutSecondaryPos.y), f2u(g_st.cutSecondaryPos.z),
                         f2u(120.0f), 0);
                g_st.cutState = 2;
                g_st.cutTicks = 0;
                g_st.cutMinTicks = 12;
            } else {
                setCutsceneStreamingFocus(g_st.cutPrimaryPos);
                if (callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) callVoid(d4off::NEW_LOAD_SCENE_STOP);
                callBool(d4off::NEW_LOAD_SCENE_START_SPHERE,
                         f2u(g_st.cutPrimaryPos.x), f2u(g_st.cutPrimaryPos.y), f2u(g_st.cutPrimaryPos.z),
                         f2u(180.0f), 0);
                g_st.cutState = 3;
                g_st.cutTicks = 0;
                g_st.cutMinTicks = g_st.cutNeedsNY ? 28 : 14;
            }
        } else if (++g_st.cutTicks > 240) {
            cleanupCutsceneResources();
        }
        return;
    }

    if (g_st.cutState == 2) {
        // Pre-stream & pin interior for secondary concat location (e.g. Therapist office in pro_mcs_7_concat)
        ++g_st.cutTicks;
        bool sceneDone = !callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE) || callBool(d4off::IS_NEW_LOAD_SCENE_LOADED);
        if ((g_st.cutTicks >= g_st.cutMinTicks && sceneDone) || g_st.cutTicks > 100) {
            pinCutsceneInteriorAt(g_st.cutSecondaryPos);
            if (callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) callVoid(d4off::NEW_LOAD_SCENE_STOP);
            setCutsceneStreamingFocus(g_st.cutPrimaryPos);
            callBool(d4off::NEW_LOAD_SCENE_START_SPHERE,
                     f2u(g_st.cutPrimaryPos.x), f2u(g_st.cutPrimaryPos.y), f2u(g_st.cutPrimaryPos.z),
                     f2u(180.0f), 0);
            g_st.cutState = 3;
            g_st.cutTicks = 0;
            g_st.cutMinTicks = g_st.cutNeedsNY ? 28 : 14;
        }
        return;
    }

    if (g_st.cutState == 3) {
        // Stream primary cutscene world/IPLs/collision before starting playback
        ++g_st.cutTicks;
        if ((g_st.cutTicks & 7) == 0) {
            callVoid(d4off::REQUEST_COLLISION_AT_COORD,
                     f2u(g_st.cutPrimaryPos.x), f2u(g_st.cutPrimaryPos.y), f2u(g_st.cutPrimaryPos.z));
        }
        bool sceneDone = !callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE) || callBool(d4off::IS_NEW_LOAD_SCENE_LOADED);
        if ((g_st.cutTicks >= g_st.cutMinTicks && sceneDone) || g_st.cutTicks > 210) {
            g_st.cutWaitInteriorId = pinCutsceneInteriorAt(g_st.cutPrimaryPos);
            if (g_st.cutWaitInteriorId != 0 && !callBool(d4off::IS_INTERIOR_READY, g_st.cutWaitInteriorId)) {
                g_st.cutState = 4;
                g_st.cutTicks = 0;
            } else {
                if (callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) callVoid(d4off::NEW_LOAD_SCENE_STOP);
                setCutsceneStreamingFocus(g_st.cutPrimaryPos);
                if (!callBool(d4off::IS_SCREEN_FADED_IN) && !callBool(d4off::IS_SCREEN_FADING_IN)) {
                    callVoid(d4off::DO_SCREEN_FADE_IN, 250);
                }
                callVoid(d4off::START_CUTSCENE, 0);
                g_st.cutState = 5;
                g_st.cutTicks = 0;
                g_st.cutLastSec = -1;
            }
        }
        return;
    }

    if (g_st.cutState == 4) {
        // Brief non-blocking wait for pinned primary MLO interior (bank vault / trailer / office)
        ++g_st.cutTicks;
        bool ready = (g_st.cutWaitInteriorId == 0) || callBool(d4off::IS_INTERIOR_READY, g_st.cutWaitInteriorId);
        if (ready || g_st.cutTicks > 75) {
            if (callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) callVoid(d4off::NEW_LOAD_SCENE_STOP);
            setCutsceneStreamingFocus(g_st.cutPrimaryPos);
            if (!callBool(d4off::IS_SCREEN_FADED_IN) && !callBool(d4off::IS_SCREEN_FADING_IN)) {
                callVoid(d4off::DO_SCREEN_FADE_IN, 250);
            }
            callVoid(d4off::START_CUTSCENE, 0);
            g_st.cutState = 5;
            g_st.cutTicks = 0;
            g_st.cutLastSec = -1;
        }
        return;
    }

    if (g_st.cutState == 5) {
        // Monitor playback: follow concat section jumps & camera cuts, then auto-cleanup
        ++g_st.cutTicks;
        if (g_st.cutTicks > 12) {
            bool active = callBool(d4off::IS_CUTSCENE_ACTIVE);
            bool finished = callBool(d4off::HAS_CUTSCENE_FINISHED);
            if (!active || finished) {
                cleanupCutsceneResources();
                return;
            }
        }
        int curSec = callInt(d4off::GET_CUTSCENE_CONCAT_SECTION_PLAYING);
        if (curSec >= 0 && curSec != g_st.cutLastSec) {
            g_st.cutLastSec = curSec;
            if (curSec < static_cast<int>(g_st.cutSectionOrigins.size())) {
                const ScrVec3& sp = g_st.cutSectionOrigins[curSec];
                if (isValidWorldPos(sp) && distSq3(sp, g_st.cutFocusPos) > (40.0f * 40.0f)) {
                    setCutsceneStreamingFocus(sp);
                    pinCutsceneInteriorAt(sp);
                }
            }
        }
        if ((g_st.cutTicks & 7) == 0) {
            ScrVec3 camPos = callVec3(d4off::GET_FINAL_RENDERED_CAM_COORD);
            if (isValidWorldPos(camPos) && distSq3(camPos, g_st.cutFocusPos) > (60.0f * 60.0f)) {
                setCutsceneStreamingFocus(camPos);
                pinCutsceneInteriorAt(camPos);
            }
        }
    }
}

static void tickCinematicCam(int player, int ped, int veh) {
    if (!g_st.cinematicCamOn) return;
    if (isAnyFreeCamActive() || g_st.cutState != 0 ||
        isRespawnInProgress() ||
        callBool(d4off::IS_CUTSCENE_ACTIVE) ||
        callBool(d4off::IS_PLAYER_DEAD, player) ||
        callBool(d4off::IS_ENTITY_DEAD, ped, 0) ||
        callBool(d4off::IS_PLAYER_BEING_ARRESTED, player, 1) ||
        !callBool(d4off::IS_SCREEN_FADED_IN) ||
        !callBool(d4off::IS_PLAYER_CONTROL_ON, player)) {
        disableCinematicScriptCam();
        return;
    }
    if (veh != 0) {
        // In any vehicle: native GTA V camCinematicDirector vehicle cinematic angles
        disableCinematicScriptCam();
        callVoid(d4off::SET_CINEMATIC_BUTTON_ACTIVE, 1);
        callVoid(d4off::SET_CINEMATIC_MODE_ACTIVE, 1);
        callVoid(d4off::FORCE_CINEMATIC_RENDERING_THIS_UPDATE, 1);
        return;
    }
    // On foot: try native cinematic first; when native isn't rendering (requires 30s idle on foot),
    // drive a smooth GTA-style multi-angle cinematic orbit/dolly camera with wall & ground safety.
    callVoid(d4off::FORCE_CINEMATIC_RENDERING_THIS_UPDATE, 1);
    if (callBool(d4off::IS_CINEMATIC_CAM_RENDERING)) {
        disableCinematicScriptCam();
        return;
    }

    ScrVec3 pedPos = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
    float hdgRad = callFloat(d4off::GET_ENTITY_HEADING, ped) * 0.0174532925f;

    bool cutShot = false;
    if (g_st.cinematicCamHandle == -1) {
        int cam = callInt(d4off::CREATE_CAM, ptrArg("DEFAULT_SCRIPTED_CAMERA"), 1);
        if (cam == -1) return;
        g_st.cinematicCamHandle = cam;
        g_st.cinematicCamShotIdx = 0;
        g_st.cinematicCamShotTicks = 0;
        g_st.cinematicCamAngle = hdgRad + 0.7f;
        g_st.cinematicCamHasPos = false;
        cutShot = true;
        callVoid(d4off::SET_CAM_ACTIVE, cam, 1);
        callVoid(d4off::RENDER_SCRIPT_CAMS, 1, 1, 450, 1, 0, 0);
    } else if (++g_st.cinematicCamShotTicks >= 240) {
        g_st.cinematicCamShotTicks = 0;
        g_st.cinematicCamShotIdx = (g_st.cinematicCamShotIdx + 1) & 3;
        cutShot = true;
        if (g_st.cinematicCamShotIdx == 0) g_st.cinematicCamAngle = hdgRad + 0.65f;
        else if (g_st.cinematicCamShotIdx == 1) g_st.cinematicCamAngle = hdgRad + 2.35f;
        else if (g_st.cinematicCamShotIdx == 2) g_st.cinematicCamAngle = hdgRad - 0.85f;
        else g_st.cinematicCamAngle = hdgRad - 1.55f;
    }

    float dist = 5.2f, dz = 1.35f, fov = 38.0f;
    switch (g_st.cinematicCamShotIdx) {
        case 0: // Wide dramatic slow orbit
            g_st.cinematicCamAngle += 0.0065f;
            dist = 5.2f; dz = 1.35f; fov = 38.0f;
            break;
        case 1: // Low heroic tracking front-side angle
            g_st.cinematicCamAngle -= 0.0045f;
            dist = 3.8f; dz = 0.20f; fov = 34.0f;
            break;
        case 2: // High crane sweep
            g_st.cinematicCamAngle -= 0.0055f;
            dist = 6.8f; dz = 3.60f; fov = 42.0f;
            break;
        default: // Close cinematic profile dolly
            g_st.cinematicCamAngle += 0.0050f;
            dist = 3.1f; dz = 0.65f; fov = 32.0f;
            break;
    }

    ScrVec3 target(pedPos.x + std::cos(g_st.cinematicCamAngle) * dist,
                   pedPos.y + std::sin(g_st.cinematicCamAngle) * dist,
                   pedPos.z + dz);

    float gz = 0.0f;
    if (callBool(d4off::GET_GROUND_Z_FOR_3D_COORD, f2u(target.x), f2u(target.y), f2u(target.z + 2.0f), ptrArg(&gz), 0, 0)) {
        if (target.z < gz + 0.40f) target.z = gz + 0.40f;
    }

    // World-geometry LOS probe so cinematic cam never clips inside walls/buildings
    ScrVec3 origin(pedPos.x, pedPos.y, pedPos.z + 0.55f);
    int probe = callInt(d4off::START_EXPENSIVE_SYNCHRONOUS_SHAPE_TEST_LOS_PROBE,
                        f2u(origin.x), f2u(origin.y), f2u(origin.z),
                        f2u(target.x), f2u(target.y), f2u(target.z),
                        1, ped, 7);
    int32_t hit = 0, hitEnt = 0;
    ScrVec3 hitCoord{}, hitNorm{};
    callInt(d4off::GET_SHAPE_TEST_RESULT, probe, ptrArg(&hit), ptrArg(&hitCoord), ptrArg(&hitNorm), ptrArg(&hitEnt));
    if (hit) {
        float vx = origin.x - hitCoord.x, vy = origin.y - hitCoord.y, vz = origin.z - hitCoord.z;
        float len = std::sqrt(vx * vx + vy * vy + vz * vz);
        if (len > 0.45f) {
            float pull = 0.35f / len;
            target.x = hitCoord.x + vx * pull;
            target.y = hitCoord.y + vy * pull;
            target.z = hitCoord.z + vz * pull;
        }
    }

    if (cutShot || !g_st.cinematicCamHasPos) {
        g_st.cinematicCamPos = target;
        g_st.cinematicCamHasPos = true;
    } else {
        const float alpha = 0.14f;
        g_st.cinematicCamPos.x += (target.x - g_st.cinematicCamPos.x) * alpha;
        g_st.cinematicCamPos.y += (target.y - g_st.cinematicCamPos.y) * alpha;
        g_st.cinematicCamPos.z += (target.z - g_st.cinematicCamPos.z) * alpha;
    }

    callVoid(d4off::SET_CAM_COORD, g_st.cinematicCamHandle,
             f2u(g_st.cinematicCamPos.x), f2u(g_st.cinematicCamPos.y), f2u(g_st.cinematicCamPos.z));
    callVoid(d4off::SET_CAM_FOV, g_st.cinematicCamHandle, f2u(fov));
    callVoid(d4off::POINT_CAM_AT_ENTITY, g_st.cinematicCamHandle, ped, f2u(0.0f), f2u(0.0f), f2u(0.35f), 1);
}

static void disableNoClip(int ped) {
    int ent = g_st.noClipEnt;
    if (ent && callBool(d4off::DOES_ENTITY_EXIST, ent)) {
        callVoid(d4off::FREEZE_ENTITY_POSITION, ent, 0);
        callVoid(d4off::SET_ENTITY_COLLISION, ent, 1, 1);
    }
    if (ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
        callVoid(d4off::FREEZE_ENTITY_POSITION, ped, 0);
        callVoid(d4off::SET_ENTITY_COLLISION, ped, 1, 1);
    }
    g_st.noClipEnt = 0;
    g_st.noClipOn = false;
}

static void releaseForgeEnt(bool keepFrozen) {
    if (g_st.forgeEnt && callBool(d4off::DOES_ENTITY_EXIST, g_st.forgeEnt)) {
        callVoid(d4off::SET_ENTITY_COLLISION, g_st.forgeEnt, 1, 1);
        callVoid(d4off::FREEZE_ENTITY_POSITION, g_st.forgeEnt, keepFrozen ? 1 : 0);
    }
    g_st.forgeEnt = 0;
}

static void splitArgs(const std::string& s, std::vector<std::string>& out) {
    out.clear();
    size_t start = 0;
    while (start <= s.size()) {
        size_t pos = s.find(':', start);
        if (pos == std::string::npos) {
            out.push_back(s.substr(start));
            break;
        }
        out.push_back(s.substr(start, pos - start));
        start = pos + 1;
    }
}

static int toInt(const std::vector<std::string>& p, size_t idx, int defVal = 0) {
    if (idx >= p.size() || p[idx].empty()) return defVal;
    return std::atoi(p[idx].c_str());
}

static float toFloat(const std::vector<std::string>& p, size_t idx, float defVal = 0.0f) {
    if (idx >= p.size() || p[idx].empty()) return defVal;
    return std::strtof(p[idx].c_str(), nullptr);
}

static void applyPlayerProofs(int ped) {
    if (!ped) return;
    callVoid(d4off::SET_ENTITY_PROOFS, ped,
             g_st.proofBullet ? 1 : 0,
             (g_st.proofFire || g_st.ghostRiderOn || g_st.burnModeOn) ? 1 : 0,
             (g_st.proofExplosion || g_st.ghostRiderOn || g_st.forcefieldMode == 2) ? 1 : 0,
             g_st.proofCollision ? 1 : 0,
             g_st.proofMelee ? 1 : 0,
             0, 0,
             (g_st.proofDrown || g_st.scubaBreathOn || g_st.walkUnderwaterOn) ? 1 : 0);
}

static void applyWaterBreathState(int ped) {
    if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return;
    bool keepBreath = g_st.scubaBreathOn || g_st.walkUnderwaterOn;
    callVoid(d4off::SET_ENABLE_SCUBA, ped, g_st.scubaBreathOn ? 1 : 0);
    callVoid(d4off::SET_PED_DIES_IN_WATER, ped, keepBreath ? 0 : 1);
    callVoid(d4off::SET_PED_DIES_IN_SINKING_VEHICLE, ped, keepBreath ? 0 : 1);
    callVoid(d4off::SET_PED_MAX_TIME_UNDERWATER, ped, f2u(keepBreath ? 99999.0f : 10.0f));
    applyPlayerProofs(ped);
}

static void restoreTopSpeedOnVeh(int v) {
    if (v && callBool(d4off::DOES_ENTITY_EXIST, v)) {
        callVoid(d4off::MODIFY_VEHICLE_TOP_SPEED, v, f2u(0.0f));
    }
}

void LowMemoryEngine::onTrimMemory(int level) {
    int sev = mapTrimSeverity(level);
    if (sev <= 0) return;
    int curMode = mode.load(std::memory_order_acquire);
    // When Low Memory Mode is OFF, ignore minor trims; allow lossless M_PURGE on LOW (sev=2)
    // and safe non-LRU cleanup on CRITICAL LMKD pressure (sev=3).
    if (curMode == MODE_OFF && sev < 2) return;

    int64_t now = nowMs();
    int64_t prevMs = lastTrimMs.load(std::memory_order_relaxed);
    int prevSev = lastTrimSeverity.load(std::memory_order_relaxed);
    int64_t cooldownMs = (sev == 1) ? 2500 : ((sev == 2) ? 1500 : 600);
    // Debounce repeated callbacks at same/lower severity; higher severity bypasses cooldown
    if (prevMs > 0 && sev <= prevSev && (now - prevMs) < cooldownMs) {
        return;
    }
    lastTrimMs.store(now, std::memory_order_relaxed);
    lastTrimSeverity.store(sev, std::memory_order_relaxed);

    if (!g_hooked.load(std::memory_order_acquire)) {
        if (sev >= 2 && claimPurge(now, 1500)) {
            purgeAllocatorHeap();
        }
        return;
    }

    pendingFlags.fetch_or(sev == 3 ? FLAG_TRIM_3 : (sev == 2 ? FLAG_TRIM_2 : FLAG_TRIM_1),
                          std::memory_order_release);
    g_hasContinuous.store(true, std::memory_order_release);
}

uint32_t LowMemoryEngine::beginTrim(int sev, int curMode) {
    if (curMode == MODE_OFF && sev < 2) return 0;
    // In OFF mode at non-critical OS pressure (sev=2), return only freed idle heap pages:
    // zero eviction, zero ceiling change, zero visual/cache impact.
    if (curMode == MODE_OFF && sev == 2) return FLAG_MALLOPT_PURGE;
    // Both engines can fault while freeing skeletons. Never force model removal.
    {
        uint32_t safeFlags = FLAG_MALLOPT_PURGE;
        if (sev == 1) {
            safeFlags |= FLAG_CLEAR_HD;
        } else if (sev == 2) {
            safeFlags |= FLAG_CLEAR_HD | FLAG_CLEAN_VFX_RING;
        } else {
            safeFlags |= FLAG_CLEAN_VFX_RING | FLAG_RELEASE_AUDIO;
            if (curMode > MODE_OFF) safeFlags |= FLAG_CLEAR_HD | FLAG_CLEAN_VFX_WIDE;
        }
        return safeFlags;
    }
}

void LowMemoryEngine::applyEngineParams(uintptr_t base, int curMode, int effectivePct) {
    if (!base) return;
    // Texture quality and reflection MSAA belong to the game, even during memory pressure.
    if (curMode > MODE_OFF || heavyPlayer.load(std::memory_order_relaxed) ||
        releaseEmptyVkSlabs.load(std::memory_order_relaxed)) {
        // Ensure empty Vulkan device memory slabs are freed back to Android UMA immediately (bool s_Keep, sz=1)
        auto* pVkKeep = reinterpret_cast<uint8_t*>(base + OFF_VK_FREE_KEEP);
        if (__atomic_load_n(pVkKeep, __ATOMIC_RELAXED) == 1U)
            __atomic_store_n(pVkKeep, 0U, __ATOMIC_RELAXED);
    }

    // Observe streaming pressure without writing back to the allocator.
    auto* allocBase = reinterpret_cast<uint8_t*>(base + OFF_STR_ALLOCATOR);
    auto* pVirt = reinterpret_cast<size_t*>(allocBase + 0x08);
    auto* pPhys = reinterpret_cast<size_t*>(allocBase + 0x18);
    if (!origStreamSaved) {
        size_t v = *pVirt;
        size_t ph = *pPhys;
        constexpr size_t MIN_SANE = 16ULL << 20;
        constexpr size_t MAX_SANE = 16ULL << 30;
        if (v >= MIN_SANE && v <= MAX_SANE && ph >= MIN_SANE && ph <= MAX_SANE) {
            origVirtAvail = v;
            origPhysAvail = ph;
            origStreamSaved = true;
        }
    }
    appliedCeilingPct = effectivePct;
    appliedMode = curMode;
}

// Coalesce all clothing edits before the next game tick. The tick owns the
// transition guard and gives Android's queued trim work first priority.
void LowMemoryEngine::onAssetChurnEvent() {
    // Do not proactively unload drawables just because a mod changed hair/clothes.
    if (isBuild161() || mode.load(std::memory_order_relaxed) == MODE_OFF) return;
    pendingFlags.fetch_or(FLAG_WARDROBE, std::memory_order_acq_rel);
    g_hasContinuous.store(true, std::memory_order_release);
}

void LowMemoryEngine::cleanVfxDistant(int ped, bool includeWide) {
    ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
    if (includeWide) {
        callVoid(d4off::REMOVE_DECALS_IN_RANGE, f2u(me.x), f2u(me.y), f2u(me.z), f2u(180.0f));
        callVoid(d4off::REMOVE_PARTICLE_FX_IN_RANGE, f2u(me.x), f2u(me.y), f2u(me.z), f2u(180.0f));
        return;
    }
    // Clean 4 surrounding quadrants 65m away (radius 45m) so immediate 20m around player stays visually untouched
    static constexpr float OFFSETS[4][2] = {{65.0f, 0.0f}, {-65.0f, 0.0f}, {0.0f, 65.0f}, {0.0f, -65.0f}};
    for (int i = 0; i < 4; ++i) {
        float x = me.x + OFFSETS[i][0];
        float y = me.y + OFFSETS[i][1];
        callVoid(d4off::REMOVE_DECALS_IN_RANGE, f2u(x), f2u(y), f2u(me.z), f2u(45.0f));
        callVoid(d4off::REMOVE_PARTICLE_FX_IN_RANGE, f2u(x), f2u(y), f2u(me.z), f2u(45.0f));
    }
}

void LowMemoryEngine::tick(int frame) {
    // Wait until player world is initialized before touching streaming allocator / LOD natives
    if (!worldReady) {
        if (frame - lastWorldProbeFrame < 30) return;
        lastWorldProbeFrame = frame;
        int probePed = callInt(d4off::PLAYER_PED_ID);
        if (!probePed || !callBool(d4off::DOES_ENTITY_EXIST, probePed)) return;
        worldReady = true;
    }

    int curMode = mode.load(std::memory_order_acquire);
    // Read-only L1 fast check avoids atomic RMW cache-line dirtying on 99.99% of frames
    uint32_t flags = 0u;
    if (pendingFlags.load(std::memory_order_relaxed) != 0u) {
        flags = pendingFlags.exchange(0u, std::memory_order_acq_rel);
    }
    const int trim = (flags & FLAG_TRIM_3) ? 3 : ((flags & FLAG_TRIM_2) ? 2 : ((flags & FLAG_TRIM_1) ? 1 : 0));
    if (trim) flags |= beginTrim(trim, curMode);
    // Defer cleanup through world transitions.
    // NEW_LOAD_SCENE, screen fade transitions, player switch, or cutscenes (+ 120-frame post-fade grace)
    // so hospital/police scenes load at full native speed with complete HD textures!
    // Sample the 5 engine transition natives every 4 frames during normal gameplay (75% fewer calls/frame),
    // and every frame while a transition is active for instant end-of-fade detection.
    const bool wardrobePending = (flags & FLAG_WARDROBE) != 0;
    bool tpActive = (g_st.tpState != 0);
    bool inTransition = (g_st.cutState != 0) || isRespawnInProgress() || tpActive;
    if (inTransition) {
        cachedInTransition = true;
    } else {
        if (cachedInTransition || wardrobePending || trim ||
            (frame - lastTransitionProbeFrame) >= 4 || frame < lastTransitionProbeFrame) {
            lastTransitionProbeFrame = frame;
            cachedInTransition =
                callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE) ||
                !callBool(d4off::IS_SCREEN_FADED_IN) ||
                callBool(d4off::GET_IS_LOADING_SCREEN_ACTIVE) ||
                callBool(d4off::IS_PLAYER_SWITCH_IN_PROGRESS) ||
                callBool(d4off::IS_CUTSCENE_ACTIVE);
        }
        inTransition = cachedInTransition;
    }
    if (inTransition) {
        int graceFrames = tpActive ? 180 : 120;
        if (transitionGraceUntilFrame < frame + graceFrames) {
            transitionGraceUntilFrame = frame + graceFrames;
        }
        hasClearPos = false; // Never treat post-teleport or post-respawn jump (>150m) as a stale-HD trigger
    }
    bool protectStreaming = inTransition || (frame < transitionGraceUntilFrame);

    constexpr int effectivePct = 100; // Let the game manage streaming capacity.
    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    if (base && (curMode != appliedMode || effectivePct != appliedCeilingPct || (flags & FLAG_SYNC_ENGINE) ||
                 (!origStreamSaved && curMode > MODE_OFF))) {
        applyEngineParams(base, curMode, effectivePct);
    }

    if (protectStreaming) {
        lastTickMs = 0; // Do not let loading/cutscene pauses skew the gameplay frame-time EMA
        // Defer non-HD trim cleanup until the scene has completely streamed & faded in
        uint32_t deferFlags = flags & (FLAG_CLEAN_VFX_RING | FLAG_CLEAN_VFX_WIDE | FLAG_RELEASE_AUDIO | FLAG_MALLOPT_PURGE);
        if (deferFlags != 0u) {
            pendingFlags.fetch_or(deferFlags, std::memory_order_acq_rel);
        }
        if (curMode == MODE_OFF && !hasPendingWork()) {
            refreshContinuousFlag();
        }
        return;
    }

    const int curTrimSev = lastTrimSeverity.load(std::memory_order_relaxed);
    if (flags & FLAG_CLEAR_HD) {
        callVoid(d4off::CLEAR_HD_AREA);
    }
    if (flags & (FLAG_CLEAN_VFX_RING | FLAG_CLEAN_VFX_WIDE)) {
        int ped = callInt(d4off::PLAYER_PED_ID);
        if (ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
            cleanVfxDistant(ped, (flags & FLAG_CLEAN_VFX_WIDE) != 0);
        }
    }
    if (flags & FLAG_RELEASE_AUDIO) {
        callVoid(d4off::UNHINT_AMBIENT_AUDIO_BANK);
        callVoid(d4off::UNHINT_SCRIPT_AUDIO_BANK);
        callVoid(d4off::RELEASE_AMBIENT_AUDIO_BANK);
        callVoid(d4off::RELEASE_SCRIPT_AUDIO_BANK);
    }

    if (flags & FLAG_MALLOPT_PURGE) performAllocatorPurge(frame, curTrimSev >= 3);
    // Read-only streaming pressure sampling for adaptive heap reclamation.
    const bool canCheck = base != 0;
    const bool checkDue = canCheck && curMode > MODE_OFF && origStreamSaved &&
        (frame - lastCheckFrame >= nextCheckInterval || frame < lastCheckFrame);
    if (curMode > MODE_OFF && base) {
        if (checkDue) {
            lastCheckFrame = frame;
            auto fnAvail = reinterpret_cast<StrGetMemAvailFn>(base + OFF_STR_GET_MEM_AVAIL);
            auto fnUsed  = reinterpret_cast<StrGetMemUsedFn>(base + OFF_STR_GET_MEM_USED);
            void* alloc  = reinterpret_cast<void*>(base + OFF_STR_ALLOCATOR);
            size_t avail = fnAvail(alloc);
            size_t used  = fnUsed(alloc, -1); // MEMBUCKET_DEFAULT (-1) = total streaming memory used
            // Proactive watermark at 86% (Balanced) / 82% (Aggressive) of capped ceiling
            const int watermarkPct = (curMode == MODE_AGGRESSIVE) ? 82 : 86;
            if (avail > 0 && used <= (origVirtAvail + origPhysAvail) * 2ULL) {
                const uint64_t pct64 = (used * 100ULL) / avail;
                const int pct = (pct64 > 200ULL) ? 200 : static_cast<int>(pct64);
                lastPressurePct = pct;
                if (pct < watermarkPct - 10) {
                    // Calm memory state: back off check cadence >2x (45 frames) to save CPU/cache traffic
                    nextCheckInterval = 45;
                    deferredStressCount = 0;
                } else if (pct < watermarkPct) {
                    // Approaching watermark: standard monitoring interval, zero premature eviction
                    nextCheckInterval = 20;
                    deferredStressCount = 0;
                } else {
                    nextCheckInterval = 25;
                }
            } else {
                nextCheckInterval = 30;
            }
        }

        if (frame - lastHdFrame >= 240 || frame < lastHdFrame) {
            lastHdFrame = frame;
            int ped = callInt(d4off::PLAYER_PED_ID);
            if (ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
                ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
                if (!hasClearPos) {
                    lastClearPos = me;
                    hasClearPos = true;
                } else {
                    float dx = me.x - lastClearPos.x;
                    float dy = me.y - lastClearPos.y;
                    if (dx * dx + dy * dy > 22500.0f) { // >150m travel
                        lastClearPos = me;
                        callVoid(d4off::CLEAR_HD_AREA);
                        cleanVfxDistant(ped, false);
                    }
                }
            } else {
                worldReady = false;
            }
        }

        // Adaptive periodic heap purge: 600 frames when evictions occurred, pressure >= 75%,
        // heavy player assets, or 1.61.1 Aggressive (where proactive LRU checks stay disabled).
        const int purgeInterval = (evictionsSincePurge > 0 || lastPressurePct >= 75 ||
                                   (isBuild161() && curMode == MODE_AGGRESSIVE) ||
                                   heavyPlayer.load(std::memory_order_relaxed))
            ? 600 : 1200;
        if (lastPurgeFrame < 0 || frame < lastPurgeFrame || (frame - lastPurgeFrame) >= purgeInterval) {
            performAllocatorPurge(frame, false);
        }
    } else if (!hasPendingWork()) {
        lastTickMs = 0; // In Off mode the next isolated edit can be minutes later.
        refreshContinuousFlag();
    }
}

static void stopGhostRiderVehFx(int veh) {
    for (int i = 0; i < 6; ++i) {
        if (g_st.ghostVehFx[i] != 0) {
            callVoid(d4off::STOP_PARTICLE_FX_LOOPED, g_st.ghostVehFx[i], 0);
            g_st.ghostVehFx[i] = 0;
        }
    }
    if (veh && callBool(d4off::DOES_ENTITY_EXIST, veh)) {
        callVoid(d4off::REMOVE_PARTICLE_FX_FROM_ENTITY, veh);
        callVoid(d4off::STOP_ENTITY_FIRE, veh);
    }
    g_st.ghostRiderVeh = 0;
}

static void stopGhostRiderFx(int ped, int veh) {
    for (int i = 0; i < 6; ++i) {
        if (g_st.ghostPedFx[i] != 0) {
            callVoid(d4off::STOP_PARTICLE_FX_LOOPED, g_st.ghostPedFx[i], 0);
            g_st.ghostPedFx[i] = 0;
        }
    }
    if (ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
        callVoid(d4off::REMOVE_PARTICLE_FX_FROM_ENTITY, ped);
        callVoid(d4off::STOP_ENTITY_FIRE, ped);
    }
    g_st.ghostRiderPed = 0;
    stopGhostRiderVehFx(veh ? veh : g_st.ghostRiderVeh);
}

static void tickGhostRider(int frame, int ped, int veh) {
    if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return;
    if (!callBool(d4off::HAS_NAMED_PTFX_ASSET_LOADED, ptrArg("core"))) {
        callVoid(d4off::REQUEST_NAMED_PTFX_ASSET, ptrArg("core"));
        return;
    }
    if (frame % 30 == 0 || g_st.ghostRiderPed != ped) {
        applyPlayerProofs(ped);
    }
    // 1. Ped skull, hands, torso & boots blazing flames (PTFX works even while fireproof!)
    static constexpr int kPedBones[6]    = { 31086, 57005, 18905, 24818, 14201, 52301 };
    static constexpr float kPedScales[6] = { 0.58f, 0.36f, 0.36f, 0.46f, 0.34f, 0.34f };
    static constexpr float kPedOffZ[6]   = { 0.06f, 0.00f, 0.00f, 0.00f, 0.00f, 0.00f };
    if (g_st.ghostRiderPed != ped) {
        for (int i = 0; i < 6; ++i) {
            if (g_st.ghostPedFx[i] != 0) {
                callVoid(d4off::STOP_PARTICLE_FX_LOOPED, g_st.ghostPedFx[i], 0);
                g_st.ghostPedFx[i] = 0;
            }
        }
        g_st.ghostRiderPed = ped;
    }
    bool recheck = (frame % 30 == 0);
    for (int i = 0; i < 6; ++i) {
        int h = g_st.ghostPedFx[i];
        bool alive = (h != 0) && (!recheck || callBool(d4off::DOES_PARTICLE_FX_LOOPED_EXIST, h));
        if (!alive) {
            callVoid(d4off::USE_PARTICLE_FX_ASSET, ptrArg("core"));
            g_st.ghostPedFx[i] = callInt(
                d4off::START_PARTICLE_FX_LOOPED_ON_PED_BONE,
                ptrArg("ent_sht_flame"), ped,
                f2u(0.0f), f2u(0.0f), f2u(kPedOffZ[i]),
                f2u(0.0f), f2u(0.0f), f2u(0.0f),
                kPedBones[i], f2u(kPedScales[i]), 0, 0, 0);
        }
    }

    // 2. Vehicle / motorcycle blazing wheels, engine & road fire trail
    if (veh != g_st.ghostRiderVeh) {
        stopGhostRiderVehFx(g_st.ghostRiderVeh);
        g_st.ghostRiderVeh = veh;
    }
    if (veh && callBool(d4off::DOES_ENTITY_EXIST, veh)) {
        if (recheck || g_st.ghostVehFx[0] == 0) {
            uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
            uintptr_t vehPtr = base ? resolveEntityPtr(base, veh) : 0;
            if (isValidUserPtr(vehPtr)) {
                // Preserve non-fire/explosion proofs from CPhysical::m_nPhysicalFlags (+0x188) & +0x190 (verified 1.61.1 & 1.73.0)
                uint32_t pf = *reinterpret_cast<const uint32_t*>(vehPtr + 0x188);
                uint8_t  p7 = *reinterpret_cast<const uint8_t*>(vehPtr + 0x190) & 1U;
                callVoid(d4off::SET_ENTITY_PROOFS, veh,
                         (pf & (1U << 4))  ? 1 : 0, // bullet
                         1,                          // fire (Ghost Rider)
                         1,                          // explosion (Ghost Rider)
                         (pf & (1U << 6))  ? 1 : 0, // collision
                         (pf & (1U << 7))  ? 1 : 0, // melee
                         (pf & (1U << 15)) ? 1 : 0, // steam
                         p7 ? 1 : 0,                 // p7
                         (pf & (1U << 16)) ? 1 : 0); // drown
            } else {
                callVoid(d4off::SET_ENTITY_PROOFS, veh, 0, 1, 1, 0, 0, 0, 0, 0);
            }
        }
        static const char* kVehBones[6]      = { "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr", "engine", "exhaust" };
        static constexpr float kVehScales[6] = { 0.78f, 0.78f, 0.82f, 0.82f, 0.60f, 0.55f };
        int activeVehFx = 0;
        static int s_ghostBoneVeh = 0;
        static int s_ghostBones[6] = { -1, -1, -1, -1, -1, -1 };
        if (veh != s_ghostBoneVeh || recheck) {
            s_ghostBoneVeh = veh;
            for (int j = 0; j < 6; ++j) {
                s_ghostBones[j] = callInt(d4off::GET_ENTITY_BONE_INDEX_BY_NAME, veh, ptrArg(kVehBones[j]));
            }
        }
        for (int i = 0; i < 6; ++i) {
            int boneIdx = s_ghostBones[i];
            if (boneIdx < 0) continue;
            int h = g_st.ghostVehFx[i];
            bool alive = (h != 0) && (!recheck || callBool(d4off::DOES_PARTICLE_FX_LOOPED_EXIST, h));
            if (!alive) {
                callVoid(d4off::USE_PARTICLE_FX_ASSET, ptrArg("core"));
                g_st.ghostVehFx[i] = callInt(
                    d4off::START_PARTICLE_FX_LOOPED_ON_ENTITY_BONE,
                    ptrArg("ent_sht_flame"), veh,
                    f2u(0.0f), f2u(0.0f), f2u(0.0f),
                    f2u(0.0f), f2u(0.0f), f2u(0.0f),
                    boneIdx, f2u(kVehScales[i]), 0, 0, 0);
            }
            if (g_st.ghostVehFx[i] != 0) ++activeVehFx;
        }
        // Fallback for boats / aircraft / custom vehicles without wheel bones
        if (activeVehFx == 0) {
            int h = g_st.ghostVehFx[0];
            bool alive = (h != 0) && (!recheck || callBool(d4off::DOES_PARTICLE_FX_LOOPED_EXIST, h));
            if (!alive) {
                callVoid(d4off::USE_PARTICLE_FX_ASSET, ptrArg("core"));
                g_st.ghostVehFx[0] = callInt(
                    d4off::START_PARTICLE_FX_LOOPED_ON_ENTITY,
                    ptrArg("ent_sht_flame"), veh,
                    f2u(0.0f), f2u(0.0f), f2u(0.35f),
                    f2u(0.0f), f2u(0.0f), f2u(0.0f),
                    f2u(0.95f), 0, 0, 0);
            }
        }
        // Fiery wheel trail on road while moving
        if ((frame % 4 == 0) && callFloat(d4off::GET_ENTITY_SPEED, veh) > 3.5f) {
            int rearBone = callInt(d4off::GET_ENTITY_BONE_INDEX_BY_NAME, veh, ptrArg("wheel_lr"));
            ScrVec3 trailPos = (rearBone >= 0)
                ? callVec3(d4off::GET_WORLD_POSITION_OF_ENTITY_BONE, veh, rearBone)
                : callVec3(d4off::GET_ENTITY_COORDS, veh, 1);
            callVoid(d4off::USE_PARTICLE_FX_ASSET, ptrArg("core"));
            callVoid(d4off::START_PARTICLE_FX_NON_LOOPED_AT_COORD,
                     ptrArg("ent_sht_flame"),
                     f2u(trailPos.x), f2u(trailPos.y), f2u(trailPos.z - 0.12f),
                     f2u(0.0f), f2u(0.0f), f2u(0.0f),
                     f2u(0.75f), 0, 0, 0);
        }
    }
}

// ============================================================================
// Verified Entity Pool Scanners (CVehicle::_ms_pPool, CPed::_ms_pPool),
// Thread-Safe Audio Radio Skip, and Audited Base-Trainer Replacements
// ============================================================================

// PoolEnt defined above freezeNearbyPedsPass.
using CreateGuidFn = int (*)(uintptr_t entityPtr);
using SetMassFn    = void (*)(uintptr_t physicalPtr, float mass);

static int collectVehiclesNear(uintptr_t base, ScrVec3 origin, float maxDist,
                               int excludeHandle, PoolEnt* out, int maxOut) {
    if (!base || !out || maxOut <= 0) return 0;
    uintptr_t wrapper = *reinterpret_cast<const uintptr_t*>(base + OFF_CVEHICLE_POOL);
    if (wrapper < 0x10000ULL) return 0;
    uintptr_t inner = *reinterpret_cast<const uintptr_t*>(wrapper);
    if (inner < 0x10000ULL) return 0;
    uintptr_t entries = *reinterpret_cast<const uintptr_t*>(inner + 0x00);
    uint32_t maxCount = *reinterpret_cast<const uint32_t*>(inner + 0x08);
    uint64_t stride   = *reinterpret_cast<const uint64_t*>(inner + 0x18);
    const uint32_t* bitmask = *reinterpret_cast<const uint32_t* const*>(inner + 0x30);
    if (entries < 0x10000ULL || !bitmask || maxCount == 0 || maxCount > 1024 || stride < 8 || stride > 64) return 0;

    uintptr_t exclPtr = excludeHandle ? resolveEntityPtr(base, excludeHandle) : 0;
    auto createGuid = reinterpret_cast<CreateGuidFn>(base + OFF_FWSCRIPTGUID_CREATE);
    float maxDistSq = maxDist * maxDist;
    int count = 0;

    for (uint32_t i = 0; i < maxCount && count < maxOut; ++i) {
        if (((bitmask[i >> 5] >> (i & 31U)) & 1U) == 0U) continue;
        uintptr_t v = *reinterpret_cast<const uintptr_t*>(entries + static_cast<uintptr_t>(i) * static_cast<uintptr_t>(stride));
        if (v < 0x10000ULL || v == exclPtr) continue;
        float vx = *reinterpret_cast<const float*>(v + 0x90);
        float vy = *reinterpret_cast<const float*>(v + 0x94);
        float vz = *reinterpret_cast<const float*>(v + 0x98);
        float dx = vx - origin.x, dy = vy - origin.y, dz = vz - origin.z;
        float d2 = dx * dx + dy * dy + dz * dz;
        if (d2 > maxDistSq) continue;
        int h = createGuid(v);
        if (h <= 0 || h == excludeHandle) continue;
        out[count++] = { h, v, ScrVec3(vx, vy, vz), d2 };
    }
    return count;
}

static int collectPedsNear(uintptr_t base, ScrVec3 origin, float maxDist,
                           int excludeHandle, PoolEnt* out, int maxOut) {
    if (!base || !out || maxOut <= 0) return 0;
    uintptr_t pool = *reinterpret_cast<const uintptr_t*>(base + OFF_CPED_POOL);
    if (pool < 0x10000ULL) return 0;
    uintptr_t storage = *reinterpret_cast<const uintptr_t*>(pool + 0x00);
    const int8_t* flags = *reinterpret_cast<const int8_t* const*>(pool + 0x08);
    uint32_t maxCount = *reinterpret_cast<const uint32_t*>(pool + 0x10);
    uint32_t itemSize = *reinterpret_cast<const uint32_t*>(pool + 0x14);
    if (storage < 0x10000ULL || !flags || maxCount == 0 || maxCount > 1024 || itemSize < 0x200 || itemSize > 0x4000) return 0;

    uintptr_t exclPtr = excludeHandle ? resolveEntityPtr(base, excludeHandle) : 0;
    auto createGuid = reinterpret_cast<CreateGuidFn>(base + OFF_FWSCRIPTGUID_CREATE);
    float maxDistSq = maxDist * maxDist;
    int count = 0;

    for (uint32_t i = 0; i < maxCount && count < maxOut; ++i) {
        if (flags[i] < 0) continue;
        uintptr_t p = storage + static_cast<uintptr_t>(i) * static_cast<uintptr_t>(itemSize);
        if (p == exclPtr) continue;
        float px = *reinterpret_cast<const float*>(p + 0x90);
        float py = *reinterpret_cast<const float*>(p + 0x94);
        float pz = *reinterpret_cast<const float*>(p + 0x98);
        float dx = px - origin.x, dy = py - origin.y, dz = pz - origin.z;
        float d2 = dx * dx + dy * dy + dz * dz;
        if (d2 > maxDistSq) continue;
        int h = createGuid(p);
        if (h <= 0 || h == excludeHandle) continue;
        out[count++] = { h, p, ScrVec3(px, py, pz), d2 };
    }
    return count;
}

static int findClosestVehiclePool(uintptr_t base, ScrVec3 origin, float maxDist,
                                  int excludeHandle, bool skipDead) {
    PoolEnt buf[64];
    int n = collectVehiclesNear(base, origin, maxDist, excludeHandle, buf, 64);
    int best = 0;
    float bestD2 = maxDist * maxDist + 1.0f;
    for (int i = 0; i < n; ++i) {
        if (buf[i].distSq >= bestD2) continue;
        if (!callBool(d4off::DOES_ENTITY_EXIST, buf[i].handle)) continue;
        if (skipDead && callBool(d4off::IS_ENTITY_DEAD, buf[i].handle, 0)) continue;
        best = buf[i].handle;
        bestD2 = buf[i].distSq;
    }
    return best;
}

static void snapshotVehiclePoolPtrs(uintptr_t base) {
    g_st.spawnPrevPtrCount = 0;
    if (!base) return;
    uintptr_t wrapper = *reinterpret_cast<const uintptr_t*>(base + OFF_CVEHICLE_POOL);
    if (wrapper < 0x10000ULL) return;
    uintptr_t inner = *reinterpret_cast<const uintptr_t*>(wrapper);
    if (inner < 0x10000ULL) return;
    uintptr_t entries = *reinterpret_cast<const uintptr_t*>(inner + 0x00);
    uint32_t maxCount = *reinterpret_cast<const uint32_t*>(inner + 0x08);
    uint64_t stride   = *reinterpret_cast<const uint64_t*>(inner + 0x18);
    const uint32_t* bitmask = *reinterpret_cast<const uint32_t* const*>(inner + 0x30);
    if (entries < 0x10000ULL || !bitmask || maxCount == 0 || maxCount > 1024 || stride < 8 || stride > 64) return;
    for (uint32_t i = 0; i < maxCount && g_st.spawnPrevPtrCount < 128; ++i) {
        if (((bitmask[i >> 5] >> (i & 31U)) & 1U) == 0U) continue;
        uintptr_t v = *reinterpret_cast<const uintptr_t*>(entries + static_cast<uintptr_t>(i) * static_cast<uintptr_t>(stride));
        if (v >= 0x10000ULL) g_st.spawnPrevPtrs[g_st.spawnPrevPtrCount++] = v;
    }
}

static bool wasVehPtrInSnapshot(uintptr_t ptr) {
    if (!ptr) return true;
    for (int i = 0; i < g_st.spawnPrevPtrCount; ++i) {
        if (g_st.spawnPrevPtrs[i] == ptr) return true;
    }
    return false;
}

// --- Thread-Safe Audio-Thread Radio Skip (replaces NOP_RET SKIP_RADIO_FORWARD) ---
using RadioPreUpdateFn = void (*)(void*, uint32_t);
using RadioTrackShutdownFn = void (*)(void*);
static RadioPreUpdateFn g_origRadioPreUpdate = nullptr;
static std::atomic<bool> g_radioHooked{false};
static std::atomic<bool> g_radioSkipRequested{false};

static void hookedRadioPreUpdateService(void* self, uint32_t timeInMs) {
    if (g_radioSkipRequested.load(std::memory_order_relaxed)) {
        if (g_radioSkipRequested.exchange(false, std::memory_order_acq_rel)) {
            uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
            if (base) {
                uint8_t* station = *reinterpret_cast<uint8_t* const*>(base + OFF_PLAYER_RADIO_STATION);
                if (reinterpret_cast<uintptr_t>(station) > 0x10000ULL) {
                    uint8_t curIdx = station[0x17f8] & 1U;
                    uint8_t* curTrack = station + static_cast<size_t>(curIdx) * 0x8b0U;
                    if (curTrack[0x8a5] & 1U) {
                        auto shutdownFn = reinterpret_cast<RadioTrackShutdownFn>(base + OFF_RADIO_TRACK_SHUTDOWN);
                        shutdownFn(curTrack);
                    }
                }
            }
        }
    }
    if (g_origRadioPreUpdate) g_origRadioPreUpdate(self, timeInMs);
}

static bool ensureRadioHookInstalled(uintptr_t base) {
    if (g_radioHooked.load(std::memory_order_acquire)) return true;
    if (!base) return false;
    uintptr_t slotAddr = base + OFF_VTABLE_RADIO_PREUPDATE;
    uintptr_t expected = base + OFF_ORIG_RADIO_PREUPDATE;
    uintptr_t cur = *reinterpret_cast<const uintptr_t*>(slotAddr);
    if (cur == reinterpret_cast<uintptr_t>(&hookedRadioPreUpdateService)) {
        g_radioHooked.store(true, std::memory_order_release);
        return true;
    }
    if (cur != expected) return false;
    long pageSz = sysconf(_SC_PAGESIZE);
    if (pageSz <= 0) pageSz = 4096;
    uintptr_t pageStart = slotAddr & ~static_cast<uintptr_t>(pageSz - 1);
    if (mprotect(reinterpret_cast<void*>(pageStart), static_cast<size_t>(pageSz), PROT_READ | PROT_WRITE) != 0) {
        return false;
    }
    g_origRadioPreUpdate = reinterpret_cast<RadioPreUpdateFn>(cur);
    *reinterpret_cast<uintptr_t*>(slotAddr) = reinterpret_cast<uintptr_t>(&hookedRadioPreUpdateService);
    __builtin___clear_cache(reinterpret_cast<char*>(slotAddr), reinterpret_cast<char*>(slotAddr + sizeof(uintptr_t)));
    mprotect(reinterpret_cast<void*>(pageStart), static_cast<size_t>(pageSz), PROT_READ);
    g_radioHooked.store(true, std::memory_order_release);
    LOGI("Installed thread-safe audRadioAudioEntity::PreUpdateService skip hook");
    return true;
}

// --- Vehicle Drift / Slidy Tyres (Rockstar Tuners Drift Tyres + Drift Assist) ---
static void restoreDriftOnVeh(int v) {
    if (!v || !callBool(d4off::DOES_ENTITY_EXIST, v)) return;
    callVoid(d4off::SET_DRIFT_TYRES, v, 0);
    callVoid(d4off::SET_VEHICLE_REDUCE_GRIP, v, 0);
    callVoid(d4off::SET_VEHICLE_REDUCE_GRIP_LEVEL, v, 0);
    callVoid(d4off::SET_VEHICLE_CHEAT_POWER_INCREASE, v, f2u(g_st.torqueMult));
}

static void tickDriftAndSlidy(int frame, int veh) {
    if (!g_st.vehReduceGripOn && !g_st.vehSlidyTyresOn) return;
    if (g_st.lastDriftVeh && g_st.lastDriftVeh != veh) {
        restoreDriftOnVeh(g_st.lastDriftVeh);
        g_st.lastDriftVeh = 0;
    }
    if (!veh || !callBool(d4off::DOES_ENTITY_EXIST, veh)) return;
    bool newlyApplied = (g_st.lastDriftVeh != veh);
    g_st.lastDriftVeh = veh;

    // Apply real Tuners drift tyres + high-speed low-grip level (never 11% ice!)
    if (newlyApplied || (frame % 20 == 0)) {
        callVoid(d4off::SET_DRIFT_TYRES, veh, 1);
        if (g_st.vehSlidyTyresOn) {
            callVoid(d4off::SET_VEHICLE_REDUCE_GRIP, veh, 1);
            callVoid(d4off::SET_VEHICLE_REDUCE_GRIP_LEVEL, veh, 3); // 0.7775f grip -> slick & fast!
        } else {
            callVoid(d4off::SET_VEHICLE_REDUCE_GRIP, veh, 0);
        }
    }

    float boostPower = std::max(g_st.torqueMult, g_st.vehSlidyTyresOn ? 1.65f : 1.45f);
    callVoid(d4off::SET_VEHICLE_CHEAT_POWER_INCREASE, veh, f2u(boostPower));

    // Smooth drift momentum & counter-steer assist on wheels while throttling
    if (callBool(d4off::IS_VEHICLE_ON_ALL_WHEELS, veh)) {
        float accel = callFloat(d4off::GET_CONTROL_NORMAL, 0, 71);
        float brake = callFloat(d4off::GET_CONTROL_NORMAL, 0, 72);
        if (accel > 0.25f && brake < 0.2f) {
            ScrVec3 vel = callVec3(d4off::GET_ENTITY_VELOCITY, veh);
            ScrVec3 fwd = callVec3(d4off::GET_ENTITY_FORWARD_VECTOR, veh);
            float fwdSpd = vel.x * fwd.x + vel.y * fwd.y + vel.z * fwd.z;
            float steer = callFloat(d4off::GET_CONTROL_NORMAL, 0, 59); // -1 left .. +1 right
            // Keep snappy forward drive so tires never bog down at low speed
            if (fwdSpd >= -1.0f && fwdSpd < 38.0f) {
                float push = (g_st.vehSlidyTyresOn ? 0.34f : 0.24f) * accel;
                callVoid(d4off::APPLY_FORCE_TO_ENTITY, veh, 1,
                         f2u(fwd.x * push), f2u(fwd.y * push), f2u(0.0f),
                         f2u(0.0f), f2u(0.0f), f2u(0.0f), 0, 0, 1, 1, 0, 1);
            }
            // Controllable rear-end drift swing when steering into a corner at speed
            if (fwdSpd > 6.5f && std::fabs(steer) > 0.22f) {
                float sidePush = (g_st.vehSlidyTyresOn ? 0.26f : 0.20f) * steer * accel;
                // World right vector = (fwd.y, -fwd.x, 0); push rear tail outward (opposite of steer)
                float rx = fwd.y, ry = -fwd.x;
                callVoid(d4off::APPLY_FORCE_TO_ENTITY, veh, 1,
                         f2u(-rx * sidePush), f2u(-ry * sidePush), f2u(0.0f),
                         f2u(0.0f), f2u(-1.4f), f2u(0.0f), 0, 0, 1, 1, 0, 1);
            }
        }
    }
}

// --- Real Cruise Control (maintains actual current speed, never forces 25 m/s!) ---
static void tickCruiseControl(int veh) {
    if (!g_st.cruiseOn) return;
    if (!veh || !callBool(d4off::DOES_ENTITY_EXIST, veh)) {
        g_st.cruiseVeh = 0;
        g_st.cruiseSpeed = 0.0f;
        return;
    }
    ScrVec3 vel = callVec3(d4off::GET_ENTITY_VELOCITY, veh);
    ScrVec3 fwd = callVec3(d4off::GET_ENTITY_FORWARD_VECTOR, veh);
    float fwdSpd = vel.x * fwd.x + vel.y * fwd.y + vel.z * fwd.z;

    if (veh != g_st.cruiseVeh) {
        g_st.cruiseVeh = veh;
        g_st.cruiseSpeed = (fwdSpd >= 1.5f) ? fwdSpd : 0.0f;
        return;
    }

    float accel = callFloat(d4off::GET_CONTROL_NORMAL, 0, 71);
    float brake = callFloat(d4off::GET_CONTROL_NORMAL, 0, 72);
    bool handbrake = callBool(d4off::IS_CONTROL_PRESSED, 0, 76);

    if (brake > 0.12f || handbrake) {
        // Player is braking: never fight brakes; update cruise speed to slowed speed
        g_st.cruiseSpeed = (fwdSpd >= 1.5f) ? fwdSpd : 0.0f;
        return;
    }
    if (accel > 0.15f) {
        // Player is accelerating: let car accelerate naturally & capture new target speed
        if (fwdSpd >= 1.5f) g_st.cruiseSpeed = fwdSpd;
        return;
    }
    if (g_st.cruiseSpeed >= 1.5f && callBool(d4off::IS_VEHICLE_ON_ALL_WHEELS, veh)) {
        // Crash/wall protection: if speed suddenly dropped >45%, match current speed instead of ramming
        if (fwdSpd < g_st.cruiseSpeed * 0.55f) {
            g_st.cruiseSpeed = (fwdSpd >= 1.5f) ? fwdSpd : 0.0f;
            return;
        }
        float diff = g_st.cruiseSpeed - fwdSpd;
        float step = std::max(-0.45f, std::min(0.45f, diff));
        float nextSpd = std::max(0.0f, fwdSpd + step);
        callVoid(d4off::SET_VEHICLE_FORWARD_SPEED, veh, f2u(nextSpd));
    }
}

// --- Real Tow Mode (native towtruck hook OR universal dimension-fit rear hitch!) ---
static bool isTowTruckModel(int veh) {
    static uint32_t h1 = 0, h2 = 0, h3 = 0, h4 = 0;
    if (!h1) {
        h1 = callU32(d4off::GET_HASH_KEY, ptrArg("towtruck"));
        h2 = callU32(d4off::GET_HASH_KEY, ptrArg("towtruck2"));
        h3 = callU32(d4off::GET_HASH_KEY, ptrArg("towtruck3"));
        h4 = callU32(d4off::GET_HASH_KEY, ptrArg("towtruck4"));
    }
    uint32_t m = callU32(d4off::GET_ENTITY_MODEL, veh);
    return (m == h1 || m == h2 || m == h3 || m == h4);
}

static void detachTowedVehicle() {
    int host = g_st.towHostVeh;
    int tgt  = g_st.towedVeh;
    if (host && callBool(d4off::DOES_ENTITY_EXIST, host) && isTowTruckModel(host)) {
        int attached = callInt(d4off::GET_ENTITY_ATTACHED_TO_TOW_TRUCK, host);
        if (attached && callBool(d4off::DOES_ENTITY_EXIST, attached)) {
            callVoid(d4off::DETACH_VEHICLE_FROM_TOW_TRUCK, host, attached);
            callVoid(d4off::SET_VEHICLE_ON_GROUND_PROPERLY, attached, f2u(5.0f));
        }
    }
    if (tgt && callBool(d4off::DOES_ENTITY_EXIST, tgt)) {
        if (callBool(d4off::IS_ENTITY_ATTACHED_TO_ENTITY, tgt, host) || host == 0) {
            callVoid(d4off::DETACH_ENTITY, tgt, 1, 1);
        }
        callVoid(d4off::SET_VEHICLE_ON_GROUND_PROPERLY, tgt, f2u(5.0f));
        int32_t vh = tgt;
        callVoid(d4off::SET_VEHICLE_AS_NO_LONGER_NEEDED, ptrArg(&vh));
    }
    g_st.towedVeh = 0;
    g_st.towHostVeh = 0;
}

static bool attachNearestTowVehicle(uintptr_t base, int veh) {
    if (!veh || !callBool(d4off::DOES_ENTITY_EXIST, veh)) return false;
    ScrVec3 rearPt = callVec3(d4off::GET_OFFSET_FROM_ENTITY_IN_WORLD_COORDS, veh, f2u(0.0f), f2u(-5.5f), f2u(0.0f));
    int target = findClosestVehiclePool(base, rearPt, 22.0f, veh, true);
    if (!target) {
        ScrVec3 mePt = callVec3(d4off::GET_ENTITY_COORDS, veh, 1);
        target = findClosestVehiclePool(base, mePt, 24.0f, veh, true);
    }
    if (!target || target == veh) return false;
    callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, target, 1, 1);
    if (isTowTruckModel(veh)) {
        callVoid(d4off::SET_VEHICLE_TOW_TRUCK_ARM_POSITION, veh, f2u(1.0f));
        callVoid(d4off::ATTACH_VEHICLE_TO_TOW_TRUCK, veh, target, 1, f2u(0.0f), f2u(0.0f), f2u(0.0f));
    } else {
        ScrVec3 myMin{}, myMax{}, tgMin{}, tgMax{};
        callVoid(d4off::GET_MODEL_DIMENSIONS, callU32(d4off::GET_ENTITY_MODEL, veh), ptrArg(&myMin), ptrArg(&myMax));
        callVoid(d4off::GET_MODEL_DIMENSIONS, callU32(d4off::GET_ENTITY_MODEL, target), ptrArg(&tgMin), ptrArg(&tgMax));
        float myBack   = std::fabs(myMin.y);
        float tgtFront = std::fabs(tgMax.y);
        float offsetY  = -(myBack + tgtFront + 0.65f);
        float offsetZ  = std::max(0.0f, myMin.z - tgMin.z) + 0.10f;
        callVoid(d4off::SET_ENTITY_NO_COLLISION_ENTITY, veh, target, 1);
        callVoid(d4off::ATTACH_ENTITY_TO_ENTITY, target, veh, 0,
                 f2u(0.0f), f2u(offsetY), f2u(offsetZ),
                 f2u(0.0f), f2u(0.0f), f2u(0.0f),
                 0, 0, 0, 0, 2, 1);
    }
    g_st.towedVeh = target;
    g_st.towHostVeh = veh;
    return true;
}

static void tickTowMode(uintptr_t base, int player, int veh) {
    if (!g_st.towModeOn) return;
    if (g_st.towedVeh && !callBool(d4off::DOES_ENTITY_EXIST, g_st.towedVeh)) {
        g_st.towedVeh = 0;
        g_st.towHostVeh = 0;
    }
    if (!veh || !callBool(d4off::DOES_ENTITY_EXIST, veh)) {
        g_st.towPrevHorn = false;
        return;
    }
    bool horn = callBool(d4off::IS_PLAYER_PRESSING_HORN, player);
    if (horn && !g_st.towPrevHorn) {
        if (g_st.towedVeh) {
            detachTowedVehicle();
        } else {
            attachNearestTowVehicle(base, veh);
        }
    }
    g_st.towPrevHorn = horn;
}

// --- Real Child Locks (shuts doors, locks inside, blocks exit input, unlocks cleanly when OFF) ---
static void restoreChildLocks(int curVeh) {
    if (g_st.childLocksVeh && callBool(d4off::DOES_ENTITY_EXIST, g_st.childLocksVeh)) {
        callVoid(d4off::SET_VEHICLE_DOORS_LOCKED, g_st.childLocksVeh, 1);
    }
    if (curVeh && curVeh != g_st.childLocksVeh && callBool(d4off::DOES_ENTITY_EXIST, curVeh)) {
        callVoid(d4off::SET_VEHICLE_DOORS_LOCKED, curVeh, 1);
    }
    g_st.childLocksVeh = 0;
}

static void tickChildLocks(int frame, int veh) {
    if (!g_st.childLocksOn) return;
    if (!veh || !callBool(d4off::DOES_ENTITY_EXIST, veh)) return;
    if (g_st.childLocksVeh != veh) {
        if (g_st.childLocksVeh && callBool(d4off::DOES_ENTITY_EXIST, g_st.childLocksVeh)) {
            callVoid(d4off::SET_VEHICLE_DOORS_LOCKED, g_st.childLocksVeh, 1);
        }
        g_st.childLocksVeh = veh;
        callVoid(d4off::SET_VEHICLE_DOORS_SHUT, veh, 0);
        callVoid(d4off::SET_VEHICLE_DOORS_LOCKED, veh, 4);
    } else if (frame % 15 == 0) {
        callVoid(d4off::SET_VEHICLE_DOORS_LOCKED, veh, 4);
    }
    callVoid(d4off::DISABLE_CONTROL_ACTION, 0, 75, 1);  // INPUT_VEH_EXIT
    callVoid(d4off::DISABLE_CONTROL_ACTION, 27, 75, 1);
}

// --- Real Increased Mass (CPhysical::SetMass -> 45,000 kg juggernaut, restores exact mass on OFF) ---
static void restoreVehicleMass(uintptr_t base) {
    if (g_st.massVeh && g_st.massVehPtr && g_st.massOrigVal > 10.0f && base) {
        if (callBool(d4off::DOES_ENTITY_EXIST, g_st.massVeh) &&
            resolveEntityPtr(base, g_st.massVeh) == g_st.massVehPtr) {
            auto setMassFn = reinterpret_cast<SetMassFn>(base + OFF_CPHYSICAL_SET_MASS);
            setMassFn(g_st.massVehPtr, g_st.massOrigVal);
        }
    }
    g_st.massVeh = 0;
    g_st.massVehPtr = 0;
    g_st.massOrigVal = 0.0f;
}

static void tickIncreasedMass(int frame, uintptr_t base, int veh) {
    if (!g_st.increasedMassOn || !base || !veh) return;
    if (g_st.massVeh == veh && g_st.massVehPtr != 0 && (frame % 30 != 0)) return;
    if (!callBool(d4off::DOES_ENTITY_EXIST, veh)) return;
    uintptr_t vPtr = resolveEntityPtr(base, veh);
    if (!vPtr) return;
    if (g_st.massVeh == veh && g_st.massVehPtr == vPtr) return;
    restoreVehicleMass(base);
    uintptr_t phInst = *reinterpret_cast<const uintptr_t*>(vPtr + 0x30);
    if (phInst < 0x10000ULL) return;
    uintptr_t arch = *reinterpret_cast<const uintptr_t*>(phInst + 0x10);
    if (arch < 0x10000ULL) return;
    float curMass = *reinterpret_cast<const float*>(arch + 0x40);
    if (curMass < 50.0f || curMass > 200000.0f) curMass = 1500.0f;
    g_st.massVeh = veh;
    g_st.massVehPtr = vPtr;
    g_st.massOrigVal = curMass;
    auto setMassFn = reinterpret_cast<SetMassFn>(base + OFF_CPHYSICAL_SET_MASS);
    setMassFn(vPtr, 45000.0f);
    callVoid(d4off::SET_VEHICLE_STRONG, veh, 1);
}

// --- Real Drive On Water (GET_WATER_HEIGHT + invisible flat surface deck!) ---
static void cleanupWaterPlatform() {
    if (g_st.waterPlatformObj && callBool(d4off::DOES_ENTITY_EXIST, g_st.waterPlatformObj)) {
        callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, g_st.waterPlatformObj, 1, 1);
        int32_t h = g_st.waterPlatformObj;
        callVoid(d4off::DELETE_OBJECT, ptrArg(&h));
    }
    g_st.waterPlatformObj = 0;
    g_st.waterPlatformHidden = false;
}

static void tickDriveOnWater(int veh) {
    if (!g_st.driveOnWaterOn) return;
    if (!veh || !callBool(d4off::DOES_ENTITY_EXIST, veh)) {
        if (!g_st.waterPlatformHidden && g_st.waterPlatformObj && callBool(d4off::DOES_ENTITY_EXIST, g_st.waterPlatformObj)) {
            callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, g_st.waterPlatformObj, f2u(0.0f), f2u(0.0f), f2u(-200.0f), 0, 0, 0);
            g_st.waterPlatformHidden = true;
        }
        return;
    }
    ScrVec3 vp = callVec3(d4off::GET_ENTITY_COORDS, veh, 1);
    float waterZ = -1000.0f;
    bool hasWater = callBool(d4off::GET_WATER_HEIGHT, f2u(vp.x), f2u(vp.y), f2u(vp.z + 2.0f), ptrArg(&waterZ));
    if (!hasWater || waterZ < -50.0f || (vp.z - waterZ) > 8.0f || (waterZ - vp.z) > 6.0f) {
        // On dry land, high in air, or inside an underwater tunnel: hide deck once until over water again
        if (!g_st.waterPlatformHidden && g_st.waterPlatformObj && callBool(d4off::DOES_ENTITY_EXIST, g_st.waterPlatformObj)) {
            callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, g_st.waterPlatformObj, f2u(vp.x), f2u(vp.y), f2u(-200.0f), 0, 0, 0);
            g_st.waterPlatformHidden = true;
        }
        return;
    }

    static uint32_t sDeckHash = 0;
    if (!sDeckHash) sDeckHash = callU32(d4off::GET_HASH_KEY, ptrArg("prop_container_01a"));
    if (!g_st.waterPlatformObj || !callBool(d4off::DOES_ENTITY_EXIST, g_st.waterPlatformObj)) {
        if (!callBool(d4off::HAS_MODEL_LOADED, sDeckHash)) {
            callVoid(d4off::REQUEST_MODEL, sDeckHash);
            return;
        }
        ScrVec3 mn{}, mx{};
        callVoid(d4off::GET_MODEL_DIMENSIONS, sDeckHash, ptrArg(&mn), ptrArg(&mx));
        g_st.waterPlatformTopZ = (mx.z > 0.2f && mx.z < 5.0f) ? mx.z : 1.45f;
        int obj = callInt(d4off::CREATE_OBJECT, sDeckHash, f2u(vp.x), f2u(vp.y), f2u(waterZ - g_st.waterPlatformTopZ), 0, 0, 0);
        if (obj) {
            callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, obj, 1, 1);
            callVoid(d4off::SET_ENTITY_VISIBLE, obj, 0, 0);
            callVoid(d4off::FREEZE_ENTITY_POSITION, obj, 1);
            callVoid(d4off::SET_ENTITY_COLLISION, obj, 1, 1);
            callVoid(d4off::SET_ENTITY_INVINCIBLE, obj, 1);
            g_st.waterPlatformObj = obj;
            g_st.waterPlatformHidden = false;
        }
        callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, sDeckHash);
    }
    if (g_st.waterPlatformObj && callBool(d4off::DOES_ENTITY_EXIST, g_st.waterPlatformObj)) {
        g_st.waterPlatformHidden = false;
        float deckZ = waterZ - g_st.waterPlatformTopZ;
        callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, g_st.waterPlatformObj, f2u(vp.x), f2u(vp.y), f2u(deckZ), 0, 0, 0);
        callVoid(d4off::SET_ENTITY_ROTATION, g_st.waterPlatformObj, f2u(0.0f), f2u(0.0f), f2u(callFloat(d4off::GET_ENTITY_HEADING, veh)), 2, 1);
        if (vp.z < waterZ + 0.15f) {
            callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, veh, f2u(vp.x), f2u(vp.y), f2u(waterZ + 0.55f), 0, 0, 0);
        }
    }
}

// --- Real Vehicle Jump (distinguishes Off=0, Tap=1 single crisp hop, Hold=2 continuous lift) ---
static void tickVehicleJump(int player, int veh) {
    if (g_st.vehJumpCooldown > 0) --g_st.vehJumpCooldown;
    if (g_st.vehJumpMode <= 0 || !veh || !callBool(d4off::DOES_ENTITY_EXIST, veh)) {
        g_st.vehJumpPrevHorn = false;
        return;
    }
    bool horn = callBool(d4off::IS_PLAYER_PRESSING_HORN, player);
    if (g_st.vehJumpMode == 1) { // Tap mode: single crisp hop on rising edge
        if (horn && !g_st.vehJumpPrevHorn && g_st.vehJumpCooldown == 0) {
            ScrVec3 vel = callVec3(d4off::GET_ENTITY_VELOCITY, veh);
            callVoid(d4off::SET_ENTITY_VELOCITY, veh, f2u(vel.x), f2u(vel.y), f2u(vel.z + 11.5f));
            g_st.vehJumpCooldown = 14;
        }
    } else if (g_st.vehJumpMode == 2) { // Hold mode: smooth sustained lift while holding horn
        if (horn) {
            callVoid(d4off::APPLY_FORCE_TO_ENTITY, veh, 1,
                     f2u(0.0f), f2u(0.0f), f2u(0.62f),
                     f2u(0.0f), f2u(0.0f), f2u(0.0f), 0, 0, 1, 1, 0, 1);
        }
    }
    g_st.vehJumpPrevHorn = horn;
}

// --- Real Forcefield (Pool-based, NEVER touches player ped / Model Changer / player's own vehicle!) ---
static void tickForcefield(uintptr_t base, int frame, int ped, int curVeh) {
    if (g_st.forcefieldMode <= 0 || (frame % 3 != 0) || !base) return;
    ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
    float radius = (g_st.forcefieldMode == 2) ? 16.0f : 14.0f;

    PoolEnt vehs[32];
    int nv = collectVehiclesNear(base, me, radius, curVeh, vehs, 32);
    for (int i = 0; i < nv; ++i) {
        int v = vehs[i].handle;
        if (!v || v == curVeh || !callBool(d4off::DOES_ENTITY_EXIST, v)) continue;
        float dx = vehs[i].pos.x - me.x;
        float dy = vehs[i].pos.y - me.y;
        float dist = std::sqrt(dx * dx + dy * dy);
        float inv = (dist > 0.25f) ? (1.0f / dist) : 1.0f;
        float nx = (dist > 0.25f) ? (dx * inv) : 1.0f;
        float ny = (dist > 0.25f) ? (dy * inv) : 0.0f;
        if (g_st.forcefieldMode == 1) {
            callVoid(d4off::APPLY_FORCE_TO_ENTITY, v, 1,
                     f2u(nx * 26.0f), f2u(ny * 26.0f), f2u(6.5f),
                     f2u(0.0f), f2u(0.0f), f2u(0.0f), 0, 0, 1, 1, 0, 1);
        } else {
            // Destroy mode: explode ONLY external vehicles cleanly at THEIR position (never on player!)
            callVoid(d4off::APPLY_FORCE_TO_ENTITY, v, 1,
                     f2u(nx * 22.0f), f2u(ny * 22.0f), f2u(7.0f),
                     f2u(0.0f), f2u(0.0f), f2u(0.0f), 0, 0, 1, 1, 0, 1);
            if (!callBool(d4off::IS_ENTITY_DEAD, v, 0)) {
                callVoid(d4off::EXPLODE_VEHICLE, v, 1, 0);
            }
        }
    }

    PoolEnt peds[32];
    int np = collectPedsNear(base, me, radius - 2.0f, ped, peds, 32);
    for (int i = 0; i < np; ++i) {
        int p = peds[i].handle;
        if (!p || p == ped || !callBool(d4off::DOES_ENTITY_EXIST, p)) continue;
        if (callBool(d4off::IS_PED_A_PLAYER, p)) continue;
        // Skip passengers riding inside player's own vehicle
        if (curVeh && callBool(d4off::IS_PED_IN_ANY_VEHICLE, p, 0) &&
            callInt(d4off::GET_VEHICLE_PED_IS_IN, p, 0) == curVeh) continue;
        float dx = peds[i].pos.x - me.x;
        float dy = peds[i].pos.y - me.y;
        float dist = std::sqrt(dx * dx + dy * dy);
        float inv = (dist > 0.25f) ? (1.0f / dist) : 1.0f;
        float nx = (dist > 0.25f) ? (dx * inv) : 1.0f;
        float ny = (dist > 0.25f) ? (dy * inv) : 0.0f;
        if (g_st.forcefieldMode == 1) {
            callVoid(d4off::SET_PED_TO_RAGDOLL, p, 900, 900, 0, 0, 0, 0);
            callVoid(d4off::APPLY_FORCE_TO_ENTITY, p, 1,
                     f2u(nx * 16.0f), f2u(ny * 16.0f), f2u(6.0f),
                     f2u(0.0f), f2u(0.0f), f2u(0.0f), 0, 0, 1, 1, 0, 1);
        } else {
            if (!callBool(d4off::IS_ENTITY_DEAD, p, 0)) {
                callVoid(d4off::SET_ENTITY_HEALTH, p, 0, 0);
            }
            callVoid(d4off::APPLY_FORCE_TO_ENTITY, p, 1,
                     f2u(nx * 20.0f), f2u(ny * 20.0f), f2u(8.0f),
                     f2u(0.0f), f2u(0.0f), f2u(0.0f), 0, 0, 1, 1, 0, 1);
        }
    }
}

// --- Real Burn Mode (continuous safe flames without burning/killing player or expiring after 5s) ---
static void stopBurnModeFx(int ped) {
    for (int i = 0; i < 3; ++i) {
        if (g_st.burnFx[i] != 0) {
            callVoid(d4off::STOP_PARTICLE_FX_LOOPED, g_st.burnFx[i], 0);
            g_st.burnFx[i] = 0;
        }
    }
    if (ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
        callVoid(d4off::STOP_ENTITY_FIRE, ped);
    }
    g_st.burnPed = 0;
}

static void tickBurnMode(int frame, int ped) {
    if (!g_st.burnModeOn || !ped) return;
    bool pedChanged = (g_st.burnPed != ped);
    if (pedChanged) {
        stopBurnModeFx(g_st.burnPed);
        g_st.burnPed = ped;
    }
    if (frame % 30 == 0 || pedChanged) {
        applyPlayerProofs(ped);
    }
    bool recheck = (frame % 45 == 0);
    bool anyMissing = (g_st.burnFx[0] == 0 || g_st.burnFx[1] == 0 || g_st.burnFx[2] == 0);
    if (!pedChanged && !recheck && !anyMissing) return;

    static constexpr float kScales[3] = { 0.72f, 0.65f, 0.45f };
    bool ptfxReady = false;
    for (int i = 0; i < 3; ++i) {
        int h = g_st.burnFx[i];
        bool alive = (h != 0) && (!recheck || callBool(d4off::DOES_PARTICLE_FX_LOOPED_EXIST, h));
        if (!alive) {
            if (!ptfxReady) {
                if (!callBool(d4off::HAS_NAMED_PTFX_ASSET_LOADED, ptrArg("core"))) {
                    callVoid(d4off::REQUEST_NAMED_PTFX_ASSET, ptrArg("core"));
                    return;
                }
                ptfxReady = true;
            }
            int boneIdx = callInt(d4off::GET_ENTITY_BONE_INDEX_BY_NAME, ped, ptrArg(i == 0 ? "SKEL_Spine3" : (i == 1 ? "SKEL_Pelvis" : "SKEL_Head")));
            callVoid(d4off::USE_PARTICLE_FX_ASSET, ptrArg("core"));
            if (boneIdx >= 0) {
                g_st.burnFx[i] = callInt(d4off::START_PARTICLE_FX_LOOPED_ON_ENTITY_BONE,
                    ptrArg("ent_sht_flame"), ped,
                    f2u(0.0f), f2u(0.0f), f2u(0.0f), f2u(0.0f), f2u(0.0f), f2u(0.0f),
                    boneIdx, f2u(kScales[i]), 0, 0, 0);
            } else {
                g_st.burnFx[i] = callInt(d4off::START_PARTICLE_FX_LOOPED_ON_ENTITY,
                    ptrArg("ent_sht_flame"), ped,
                    f2u(0.0f), f2u(0.0f), f2u(i == 2 ? 0.55f : 0.1f),
                    f2u(0.0f), f2u(0.0f), f2u(0.0f),
                    f2u(kScales[i]), 0, 0, 0);
            }
        }
    }
}

// --- Real Walk Underwater (infinite breath + walks on seabed instead of floating/swimming) ---
static void tickWalkUnderwater(int frame, int ped, int veh) {
    if (!g_st.walkUnderwaterOn || !ped) return;
    if (frame % 30 == 0) {
        applyWaterBreathState(ped);
    }
    if (!veh && callBool(d4off::IS_ENTITY_IN_WATER, ped)) {
        callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 65, 0);  // CPED_CONFIG_FLAG_IsSwimming = false
        callVoid(d4off::SET_PED_RESET_FLAG, ped, 102, 1);  // disable auto-float buoyancy
        float aboveGnd = callFloat(d4off::GET_ENTITY_HEIGHT_ABOVE_GROUND, ped);
        if (aboveGnd > 1.15f) {
            ScrVec3 vel = callVec3(d4off::GET_ENTITY_VELOCITY, ped);
            callVoid(d4off::SET_ENTITY_VELOCITY, ped, f2u(vel.x), f2u(vel.y), f2u(std::min(vel.z, -5.5f)));
        }
    }
}

// --- Firearm filter for Rapid Fire & Triggerbot (excludes Unarmed, Melee, Throwables, Gadgets) ---
static bool isFirearmShootableWeapon(uint32_t w) {
    if (w == 0 || w == 0xA2719263U || w == 0xFBAB5776U || w == 0xA720365CU) return false;
    uint32_t grp = callU32(d4off::GET_WEAPONTYPE_GROUP, w);
    if (grp == 0xD49321D4U || grp == 0xA00FC1E4U || grp == 0x5C4C5883U ||
        grp == 0xFDBF656CU || grp == 0x5F1BE07CU || grp == 0xD2F7B56BU) {
        return false;
    }
    return true;
}

// --- Real Rapid Fire (fires high-rate bullets along aim ray while Attack is held) ---
static void tickRapidFire(int ped, int veh) {
    if (g_st.rapidFireCooldown > 0) {
        --g_st.rapidFireCooldown;
        return;
    }
    if (!g_st.rapidFireOn || !ped || veh) return;
    bool firing = callBool(d4off::IS_CONTROL_PRESSED, 0, 24) ||
                  callBool(d4off::IS_DISABLED_CONTROL_PRESSED, 0, 24) ||
                  callBool(d4off::IS_PED_SHOOTING, ped);
    if (!firing) return;
    uint32_t curW = callU32(d4off::GET_SELECTED_PED_WEAPON, ped);
    if (!isFirearmShootableWeapon(curW)) return;

    callVoid(d4off::SET_PED_INFINITE_AMMO_CLIP, ped, 1);
    ScrVec3 camRot = callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2);
    ScrVec3 dir = rotToDir(camRot.x, camRot.z);
    ScrVec3 aimEnd{};
    raycastFromCam(160.0f, ped, &aimEnd);
    ScrVec3 handPos = callVec3(d4off::GET_PED_BONE_COORDS, ped, 57005, f2u(0.35f), f2u(0.0f), f2u(0.05f));
    ScrVec3 startPt(handPos.x + dir.x * 0.45f, handPos.y + dir.y * 0.45f, handPos.z + dir.z * 0.45f);
    callVoid(d4off::SHOOT_SINGLE_BULLET_BETWEEN_COORDS,
             f2u(startPt.x), f2u(startPt.y), f2u(startPt.z),
             f2u(aimEnd.x), f2u(aimEnd.y), f2u(aimEnd.z),
             100, 1, curW, ped, 1, 0, f2u(1000.0f));
    g_st.rapidFireCooldown = 2;
}

// --- Non-Story / Mod Ped Wasted & Busted Auto-Restore Guard ---
// Prevents GTA V Story Mode respawn_controller.ysc infinite loading screen when dying (Wasted)
// or getting arrested (Busted) while using a custom dlc.rpf mod ped or non-protagonist NPC/animal,
// then automatically restores the mod character cleanly after respawn completes.
static void ensureStoryProtagonistHashes(uint32_t& hMich, uint32_t& hFran, uint32_t& hTrev) {
    static uint32_t sMich = 0, sFran = 0, sTrev = 0;
    if (!sMich) {
        sMich = callU32(d4off::GET_HASH_KEY, ptrArg("player_zero"));
        sFran = callU32(d4off::GET_HASH_KEY, ptrArg("player_one"));
        sTrev = callU32(d4off::GET_HASH_KEY, ptrArg("player_two"));
    }
    hMich = sMich; hFran = sFran; hTrev = sTrev;
}

static bool isStoryProtagonistHash(uint32_t h) {
    if (!h) return false;
    uint32_t hM = 0, hF = 0, hT = 0;
    ensureStoryProtagonistHashes(hM, hF, hT);
    return (h == hM || h == hF || h == hT);
}

static void finishPendingWeaponCmd(const char* replyStr) {
    if (!g_pendingWeaponCmd) return;
    auto cmd = std::move(g_pendingWeaponCmd);
    if (cmd->sync) {
        std::lock_guard<std::mutex> lk(cmd->mu);
        cmd->reply = replyStr ? replyStr : "INVALID_WEAPON";
        cmd->done = true;
        cmd->cv.notify_one();
    }
}

static void cancelPendingWeaponRefs(uint32_t keepWeaponHash = 0, const char* replyStr = "INVALID_WEAPON") {
    if (g_st.pendingWeaponModel != 0) {
        callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.pendingWeaponModel);
        g_st.pendingWeaponModel = 0;
    }
    if (g_st.pendingWeaponHash != 0) {
        if (g_st.pendingWeaponHash != keepWeaponHash && g_st.pendingWeaponHash != g_st.releaseWeaponAssetHash) {
            callVoid(d4off::REMOVE_WEAPON_ASSET, g_st.pendingWeaponHash);
        }
        g_st.pendingWeaponHash = 0;
    }
    g_st.pendingWeaponAmmo = 0;
    g_st.pendingWeaponTicks = 0;
    g_st.pendingWeaponStartMs = 0;
    finishPendingWeaponCmd(replyStr);
}

static bool validateLoadedWeaponDrawable(uintptr_t base, uint32_t weaponHash, uint32_t modelHash, bool& needsSkelOut) {
    needsSkelOut = false;
    if (!base || !weaponHash || !modelHash) return false;

    using GetArchFn = void* (*)(uint32_t, uint32_t*);
    auto getArch = reinterpret_cast<GetArchFn>(base + OFF_GET_ARCHETYPE_FROM_HASH);
    uint32_t slotIdx = 0xFFFFU;
    uintptr_t pMI = reinterpret_cast<uintptr_t>(getArch(modelHash, &slotIdx));
    if (!pMI) return false;

    // CBaseModelInfo::m_Flags (+0x50) bit 0 = has loaded drawable
    uint32_t miFlags = *reinterpret_cast<const uint32_t*>(pMI + 0x50);
    if ((miFlags & 1U) == 0U) return false;

    uint8_t assetType = *reinterpret_cast<const uint8_t*>(pMI + 0x60);
    int32_t assetIdx  = *reinterpret_cast<const int32_t*>(pMI + 0x64);
    if (assetIdx < 0) return false;

    auto readPoolPtr = [](uintptr_t poolAddr, int32_t idx) -> uintptr_t {
        uintptr_t storage = *reinterpret_cast<const uintptr_t*>(poolAddr + 0x00);
        uintptr_t flagsArr = *reinterpret_cast<const uintptr_t*>(poolAddr + 0x08);
        int32_t capacity = *reinterpret_cast<const int32_t*>(poolAddr + 0x10);
        int32_t stride   = *reinterpret_cast<const int32_t*>(poolAddr + 0x14);
        if (!storage || !flagsArr || capacity <= 0 || stride < 8 || idx < 0 || idx >= capacity) return 0;
        int8_t slotFlag = *reinterpret_cast<const int8_t*>(flagsArr + idx);
        if (slotFlag < 0) return 0; // bit 7 set => free slot
        return *reinterpret_cast<const uintptr_t*>(storage + static_cast<int64_t>(stride) * static_cast<int64_t>(idx));
    };

    uintptr_t drawable = 0;
    if (assetType == 1) {
        uintptr_t frag = readPoolPtr(base + OFF_STORE_FRAG_POOL, assetIdx);
        if (frag) drawable = *reinterpret_cast<const uintptr_t*>(frag + 0x30);
    } else if (assetType == 2) {
        drawable = readPoolPtr(base + OFF_STORE_DRAWABLE_POOL, assetIdx);
    } else if (assetType == 3) {
        uintptr_t dwd = readPoolPtr(base + OFF_STORE_DWD_POOL, assetIdx);
        uint8_t dIdx = *reinterpret_cast<const uint8_t*>(pMI + 0x61);
        if (dwd && dIdx != 0xFFU) {
            uintptr_t arr = *reinterpret_cast<const uintptr_t*>(dwd + 0x30);
            if (arr) drawable = *reinterpret_cast<const uintptr_t*>(arr + static_cast<uintptr_t>(dIdx) * 8U);
        }
    }
    if (!drawable) return false;

    // 1. Must have at least one non-empty renderable LOD (modelsCount > 0 & bucketMask != 0).
    // Rejects invisible/empty stub placeholders and broken .ydr files.
    bool hasVisibleLod = false;
    for (int lod = 0; lod < 4; ++lod) {
        uint32_t bucketMask = *reinterpret_cast<const uint32_t*>(drawable + 0x80 + lod * 4);
        uintptr_t lodPtr    = *reinterpret_cast<const uintptr_t*>(drawable + 0x50 + lod * 8);
        if (bucketMask != 0U && lodPtr != 0U) {
            uint16_t modelsCnt = *reinterpret_cast<const uint16_t*>(lodPtr + 0x08);
            if (modelsCnt > 0U) {
                hasVisibleLod = true;
                break;
            }
        }
    }
    if (!hasVisibleLod) {
        LOGI("Weapon rejected (empty/invisible drawable): hash=0x%08X model=0x%08X", weaponHash, modelHash);
        return false;
    }

    // 2. Firing weapons invoke CWeapon::UpdateAnimationAfterFiring -> CreateMoveNetworkHelper ->
    // CreateAnimDirector -> fwAnimDirector::Init, which dereferences crCreature->m_pSkeleton (+0x20).
    // CObject::CreateDrawable only creates m_pSkeleton when skelData != null && numBones >= 2.
    using GetWeaponInfoFn = const void* (*)(uint32_t);
    auto getInfo = reinterpret_cast<GetWeaponInfoFn>(base + OFF_WEAPON_INFO_MGR_GET);
    const void* pInfo = getInfo(weaponHash);
    int32_t fireType = pInfo ? *reinterpret_cast<const int32_t*>(reinterpret_cast<uintptr_t>(pInfo) + 0x54) : 0;
    uint32_t grp = callU32(d4off::GET_WEAPONTYPE_GROUP, weaponHash);
    bool isThrown = (grp == 0x5C4C5883U);
    bool needsSkel = (fireType == 2 || fireType == 3 || (fireType == 4 && !isThrown));
    needsSkelOut = needsSkel;

    if (needsSkel && assetType != 1) {
        uintptr_t skelData = *reinterpret_cast<const uintptr_t*>(drawable + 0x18);
        uint16_t numBones = skelData ? *reinterpret_cast<const uint16_t*>(skelData + 0x5E) : 0U;
        if (!skelData || numBones < 2U) {
            LOGI("Weapon rejected (missing skeleton, bones=%u): hash=0x%08X model=0x%08X fireType=%d",
                 static_cast<unsigned>(numBones), weaponHash, modelHash, fireType);
            return false;
        }
    }
    return true;
}

static bool equipLoadedWeapon(int ped, uint32_t h, uint32_t wModel, int ammo) {
    if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped) || callBool(d4off::IS_ENTITY_DEAD, ped, 0)) {
        if (wModel != 0) callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, wModel);
        if (h != 0) callVoid(d4off::REMOVE_WEAPON_ASSET, h);
        return false;
    }
    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    bool needsSkel = false;
    if (!validateLoadedWeaponDrawable(base, h, wModel, needsSkel)) {
        if (wModel != 0) callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, wModel);
        if (h != 0) callVoid(d4off::REMOVE_WEAPON_ASSET, h);
        return false;
    }

    int forceInHand = callBool(d4off::IS_PED_IN_ANY_VEHICLE, ped, 0) ? 0 : 1;
    bool alreadyHad = callBool(d4off::HAS_PED_GOT_WEAPON, ped, h, 0);
    if (alreadyHad) {
        callVoid(d4off::SET_PED_AMMO, ped, h, ammo);
        callVoid(d4off::SET_CURRENT_PED_WEAPON, ped, h, forceInHand);
    } else {
        callVoid(d4off::GIVE_WEAPON_TO_PED, ped, h, ammo, 0, forceInHand);
    }

    // Belt-and-suspenders live CObject check: verify the spawned weapon entity actually has a valid
    // drawHandler + drawable + skeleton (exact pointer fwAnimDirector::Init dereferences on fire).
    if (forceInHand && base) {
        int weapEnt = callInt(d4off::GET_CURRENT_PED_WEAPON_ENTITY_INDEX, ped, 0);
        if (weapEnt != 0) {
            uintptr_t objPtr = resolveEntityPtr(base, weapEnt);
            if (objPtr) {
                uintptr_t dh = *reinterpret_cast<const uintptr_t*>(objPtr + 0x48);
                uintptr_t drw = dh ? *reinterpret_cast<const uintptr_t*>(dh + 0x08) : 0;
                bool isFrag = ((*reinterpret_cast<const uint8_t*>(objPtr + 0xBC)) & 0x40U) != 0U;
                uintptr_t dynComp = *reinterpret_cast<const uintptr_t*>(objPtr + 0x50);
                uintptr_t skel = dynComp ? *reinterpret_cast<const uintptr_t*>(dynComp + 0x28) : 0;
                if (!dh || !drw || (needsSkel && !isFrag && !skel)) {
                    LOGI("Weapon post-equip guard stripped broken object: hash=0x%08X dh=0x%llx skel=0x%llx",
                         h, static_cast<unsigned long long>(dh), static_cast<unsigned long long>(skel));
                    callVoid(d4off::REMOVE_WEAPON_FROM_PED, ped, h);
                    callVoid(d4off::SET_CURRENT_PED_WEAPON, ped, 0xA2719263U, 1);
                    if (wModel != 0) callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, wModel);
                    if (h != 0) callVoid(d4off::REMOVE_WEAPON_ASSET, h);
                    return false;
                }
            }
        }
    }

    int clipSize = callInt(d4off::GET_WEAPON_CLIP_SIZE, h);
    if (clipSize > 0) {
        int fillClip = (ammo > 0 && ammo < clipSize) ? ammo : clipSize;
        callVoid(d4off::SET_AMMO_IN_CLIP, ped, h, fillClip);
    }
    if (forceInHand && !g_st.invisWeapOn) {
        callVoid(d4off::SET_PED_CURRENT_WEAPON_VISIBLE, ped, 1, 1, 1, 0);
    }
    if (g_st.infAmmoOn) {
        callVoid(d4off::SET_PED_INFINITE_AMMO, ped, 1, h);
    }
    if (wModel != 0) {
        callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, wModel);
    }
    if (g_st.releaseWeaponAssetHash != 0 && g_st.releaseWeaponAssetHash != h) {
        callVoid(d4off::REMOVE_WEAPON_ASSET, g_st.releaseWeaponAssetHash);
    }
    g_st.releaseWeaponAssetHash = h;
    g_st.releaseWeaponAssetTicks = 20;
    refreshContinuousFlag();
    return true;
}

static bool isPedVariationStructReady(int ped) {
    if (!ped) return false;
    if (!callBool(d4off::DOES_ENTITY_EXIST, ped)) return false;
    if (callBool(d4off::IS_ENTITY_DEAD, ped, 0)) return false;
    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    if (!base) return false;
    uintptr_t pedPtr = resolveEntityPtr(base, ped);
    if (!pedPtr) {
        // Safe native fallback if GUID pool lookup returned null
        return callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, 11) > 0 ||
               callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, 3) > 0 ||
               callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, 0) > 0;
    }
    uintptr_t pModelInfo = *reinterpret_cast<const uintptr_t*>(pedPtr + 0x20);
    uintptr_t pDrawHandler = *reinterpret_cast<const uintptr_t*>(pedPtr + 0x48);
    if (!pModelInfo || !pDrawHandler) return false;
    uintptr_t pVarCol = *reinterpret_cast<const uintptr_t*>(pModelInfo + 0x240);
    if (!pVarCol) return false;
    uint16_t varCount = *reinterpret_cast<const uint16_t*>(pVarCol + 0x08);
    return varCount > 0;
}

static bool isWardrobePedReady(int ped) {
    if (g_st.pendingSpawnHash != 0 && g_st.pendingSpawnType == 5) return false;
    if (g_st.pendingPedAppearFrames > 0) return false;
    return isPedVariationStructReady(ped);
}

static void getFreemodeModelHashes(uint32_t& outMpM, uint32_t& outMpF) {
    static uint32_t sMpM = 0, sMpF = 0;
    if (!sMpM) {
        sMpM = callU32(d4off::GET_HASH_KEY, ptrArg("mp_m_freemode_01"));
        sMpF = callU32(d4off::GET_HASH_KEY, ptrArg("mp_f_freemode_01"));
    }
    outMpM = sMpM;
    outMpF = sMpF;
}

static bool isFreemodePedModel(int ped, bool& isFemaleOut) {
    isFemaleOut = false;
    if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return false;
    uint32_t sMpM = 0, sMpF = 0;
    getFreemodeModelHashes(sMpM, sMpF);
    uint32_t h = callU32(d4off::GET_ENTITY_MODEL, ped);
    if (h == sMpM) { isFemaleOut = false; return true; }
    if (h == sMpF) { isFemaleOut = true;  return true; }
    return false;
}

static bool isSafeCompVariation(int ped, int comp, int d, int t) {
    if (comp < 0 || comp > 11 || d < 0 || t < 0) return false;
    if (d >= callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, comp)) return false;
    int maxT = callInt(d4off::GET_NUMBER_OF_PED_TEXTURE_VARIATIONS, ped, comp, d);
    if (maxT <= 0 || t >= maxT) return false;
    return callBool(d4off::IS_PED_COMPONENT_VARIATION_VALID, ped, comp, d, t);
}

// Bound work per input, not the number of installed variations. Direct indices
// remain addressable even with very large or sparse mod collections.
static constexpr int kWardProbeLimit = 32;
static int wardIndex(int start, int count, int delta) {
    int i = static_cast<int>((static_cast<int64_t>(start) + delta) % count);
    return i < 0 ? i + count : i;
}

static int findNearestValidDrawableWithTex(int ped, int comp, int startIdx, int maxD, int dir, int& outTex) {
    outTex = 0;
    if (maxD <= 0) return -1;
    int step = (dir < 0) ? -1 : 1;
    for (int i = 0; i < std::min(maxD, kWardProbeLimit); ++i) {
        int cand = wardIndex(startIdx, maxD, i * step);
        int maxT = callInt(d4off::GET_NUMBER_OF_PED_TEXTURE_VARIATIONS, ped, comp, cand);
        if (maxT <= 0) continue;
        if (callBool(d4off::IS_PED_COMPONENT_VARIATION_VALID, ped, comp, cand, 0)) {
            outTex = 0;
            return cand;
        }
        int probeCap = (maxT < 16) ? maxT : 16;
        for (int t = 1; t < probeCap; ++t) {
            if (callBool(d4off::IS_PED_COMPONENT_VARIATION_VALID, ped, comp, cand, t)) {
                outTex = t;
                return cand;
            }
        }
    }
    // A nonzero texture count alone does not validate an asset.
    return -1;
}

static int findNearestValidDrawable(int ped, int comp, int startIdx, int maxD, int dir) {
    int unusedTex = 0;
    return findNearestValidDrawableWithTex(ped, comp, startIdx, maxD, dir, unusedTex);
}

static int findNearestValidTexture(int ped, int comp, int d, int startIdx, int maxT, int dir) {
    if (maxT <= 0) return -1;
    int step = (dir < 0) ? -1 : 1;
    for (int i = 0; i < std::min(maxT, kWardProbeLimit); ++i) {
        int cand = wardIndex(startIdx, maxT, i * step);
        if (callBool(d4off::IS_PED_COMPONENT_VARIATION_VALID, ped, comp, d, cand)) return cand;
    }
    return -1;
}

static int findNearestValidProp(int ped, int prop, int startIdx, int maxP, int dir) {
    if (maxP <= 0) return -1;
    int step = (dir < 0) ? -1 : 1;
    for (int i = 0; i < std::min(maxP, kWardProbeLimit); ++i) {
        int cand = wardIndex(startIdx, maxP, i * step);
        if (callInt(d4off::GET_NUMBER_OF_PED_PROP_TEXTURE_VARIATIONS, ped, prop, cand) > 0) {
            return cand;
        }
    }
    return -1;
}

static bool hasAnyPedPropSlot(int ped) {
    static constexpr int kProps[5] = { 0, 1, 2, 6, 7 };
    for (int i = 0; i < 5; ++i) {
        if (callInt(d4off::GET_NUMBER_OF_PED_PROP_DRAWABLE_VARIATIONS, ped, kProps[i]) > 0) return true;
    }
    return false;
}

static bool isValidWardPropAnchor(int prop) {
    return prop == 0 || prop == 1 || prop == 2 || prop == 6 || prop == 7;
}

static int wardPropSlotIdx(int prop) {
    switch (prop) {
        case 0: return 0;
        case 1: return 1;
        case 2: return 2;
        case 6: return 3;
        case 7: return 4;
        default: return -1;
    }
}

static void recomputeWardPinSummary() {
    bool hasC = false, hasP = false;
    for (int c = 0; c < 12; ++c) {
        if (g_st.wardPinCompSet[c]) { hasC = true; break; }
    }
    for (int i = 0; i < 5; ++i) {
        if (g_st.wardPinPropSet[i]) { hasP = true; break; }
    }
    g_st.wardPinHasComp = hasC;
    g_st.wardPinHasProp = hasP;
    g_st.wardPinActive = hasC || hasP;
    if (!g_st.wardPinActive) {
        g_st.wardPinModelHash = 0;
        g_st.wardPinLastPed = 0;
    }
}

// Verified across both GTA V 1.61.1 (libgt61.so) and 1.73.0 (libgtav.so):
//   CPED_RESET_FLAG  177 = DisableTakeOffParachutePack  (CPed + 0x14d2 bit 1, CTaskPlayerOnFoot::PlayerIdles_OnUpdate)
//   CPED_RESET_FLAG  197 = DisableTakeOffScubaGear      (CPed + 0x14d4 bit 5, CTaskPlayerOnFoot::PlayerIdles_OnUpdate)
//   CPED_RESET_FLAG  337 = DontRemoveHatInVehicle       (CPed + 0x14e6 bit 1, CVehicleSeatInfo::ShouldRemoveHeadProp)
//   CPED_CONFIG_FLAG 34  = HasHelmet                    (CPed + 0x1468 bit 2, CPedHelmetComponent::UpdateInactive)
//   CPED_CONFIG_FLAG 228 = CanLosePropsOnDamage (head)  (CPed + 0x1480 bit 4, CPedPropsMgr::KnockOffProps)
//   CPED_CONFIG_FLAG 258 = CanLosePropsOnDamage (glass) (CPed + 0x1484 bit 2, CommandSetPedCanLosePropsOnDamage)
//   CPED_CONFIG_FLAG 380 = DisableAutoEquipHelmetsBike  (CPed + 0x1490 bit 28, CTaskMotionInAutomobile::WillPutOnHelmet)
//   CPED_CONFIG_FLAG 381 = DisableAutoEquipHelmetsAir   (CPed + 0x1490 bit 29, CTaskMotionInAutomobile::WillPutOnHelmet)
//   CPED_CONFIG_FLAG 409 = DisableTakeOffScubaGear      (CPed + 0x1497 bit 1, CTaskPlayerOnFoot::PlayerIdles_OnUpdate)
static void applyWardrobeRetentionFlags(int ped, bool applyConfigFlags) {
    if (!ped) return;
    if (g_st.wardPinHasComp) {
        callVoid(d4off::SET_PED_RESET_FLAG, ped, 177, 1);
        callVoid(d4off::SET_PED_RESET_FLAG, ped, 197, 1);
    }
    if (g_st.wardPinHasProp) {
        callVoid(d4off::SET_PED_RESET_FLAG, ped, 337, 1);
    }
    if (applyConfigFlags || ped != g_st.wardPinLastPed) {
        if (g_st.wardPinHasComp) {
            callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 409, 1);
        }
        if (g_st.wardPinHasProp) {
            callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 228, 0);
            callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 258, 0);
            if (g_st.wardPinPropSet[0]) {
                callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 380, 1);
                callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 381, 1);
                callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 34, 0);
            }
        }
        g_st.wardPinLastPed = ped;
    }
}

static void clearWardrobePropPins(int pedForRestore) {
    bool wasProp = g_st.wardPinHasProp;
    bool wasHat  = g_st.wardPinPropSet[0];
    for (int i = 0; i < 5; ++i) {
        g_st.wardPinPropSet[i] = false;
        g_st.wardPinPropD[i] = 0;
        g_st.wardPinPropT[i] = 0;
        g_st.wardPropWatch[i] = {};
    }
    recomputeWardPinSummary();
    if (pedForRestore && callBool(d4off::DOES_ENTITY_EXIST, pedForRestore)) {
        if (wasProp) {
            callVoid(d4off::SET_PED_CONFIG_FLAG, pedForRestore, 228, 1);
            callVoid(d4off::SET_PED_CONFIG_FLAG, pedForRestore, 258, 1);
        }
        if (wasHat) {
            callVoid(d4off::SET_PED_CONFIG_FLAG, pedForRestore, 380, 0);
            callVoid(d4off::SET_PED_CONFIG_FLAG, pedForRestore, 381, 0);
        }
    }
    refreshContinuousFlag();
}

static void clearWardrobePins(int pedForRestore) {
    bool wasComp = g_st.wardPinHasComp;
    bool wasProp = g_st.wardPinHasProp;
    bool wasHat  = g_st.wardPinPropSet[0];
    for (int c = 0; c < 12; ++c) {
        g_st.wardPinCompSet[c] = false;
        g_st.wardPinCompD[c] = 0;
        g_st.wardPinCompT[c] = 0;
        g_st.wardCompWatch[c] = {};
    }
    for (int i = 0; i < 5; ++i) {
        g_st.wardPinPropSet[i] = false;
        g_st.wardPinPropD[i] = 0;
        g_st.wardPinPropT[i] = 0;
        g_st.wardPropWatch[i] = {};
    }
    g_st.wardPinHasComp = false;
    g_st.wardPinHasProp = false;
    g_st.wardPinActive = false;
    g_st.wardPinModelHash = 0;
    g_st.wardPinLastPed = 0;
    g_st.wardPauseGuard = false;
    if (pedForRestore && callBool(d4off::DOES_ENTITY_EXIST, pedForRestore)) {
        if (wasComp) {
            callVoid(d4off::SET_PED_CONFIG_FLAG, pedForRestore, 409, 0);
        }
        if (wasProp) {
            callVoid(d4off::SET_PED_CONFIG_FLAG, pedForRestore, 228, 1);
            callVoid(d4off::SET_PED_CONFIG_FLAG, pedForRestore, 258, 1);
        }
        if (wasHat) {
            callVoid(d4off::SET_PED_CONFIG_FLAG, pedForRestore, 380, 0);
            callVoid(d4off::SET_PED_CONFIG_FLAG, pedForRestore, 381, 0);
        }
    }
    refreshContinuousFlag();
}

static void pinWardrobeComp(int ped, int comp, int d, int t) {
    if (!ped || comp < 0 || comp > 11 || d < 0 || t < 0) return;
    uint32_t curMdl = callU32(d4off::GET_ENTITY_MODEL, ped);
    if (!curMdl) return;
    if (g_st.wardPinActive && g_st.wardPinModelHash != curMdl) {
        clearWardrobePins(0);
    }
    g_st.wardPinModelHash = curMdl;
    g_st.wardPinCompSet[comp] = true;
    g_st.wardPinCompD[comp] = d;
    g_st.wardPinCompT[comp] = t;
    g_st.wardCompWatch[comp].select(LowMemoryEngine::nowMs());
    g_st.wardPinHasComp = true;
    g_st.wardPinActive = true;
    applyWardrobeRetentionFlags(ped, true);
    refreshContinuousFlag();
}

static void pinWardrobeProp(int ped, int prop, int d, int t) {
    int slot = wardPropSlotIdx(prop);
    if (!ped || slot < 0 || d < 0 || t < 0) return;
    uint32_t curMdl = callU32(d4off::GET_ENTITY_MODEL, ped);
    if (!curMdl) return;
    if (g_st.wardPinActive && g_st.wardPinModelHash != curMdl) {
        clearWardrobePins(0);
    }
    g_st.wardPinModelHash = curMdl;
    g_st.wardPinPropSet[slot] = true;
    g_st.wardPinPropD[slot] = d;
    g_st.wardPinPropT[slot] = t;
    g_st.wardPropWatch[slot].select(LowMemoryEngine::nowMs());
    g_st.wardPinHasProp = true;
    g_st.wardPinActive = true;
    applyWardrobeRetentionFlags(ped, true);
    refreshContinuousFlag();
}

static void unpinWardrobeProp(int ped, int prop) {
    int slot = wardPropSlotIdx(prop);
    if (slot < 0) return;
    bool wasProp = g_st.wardPinHasProp;
    bool wasHat  = (slot == 0 && g_st.wardPinPropSet[0]);
    g_st.wardPinPropSet[slot] = false;
    g_st.wardPinPropD[slot] = 0;
    g_st.wardPinPropT[slot] = 0;
    g_st.wardPropWatch[slot] = {};
    recomputeWardPinSummary();
    if (ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
        if (wasHat) {
            callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 380, 0);
            callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 381, 0);
        }
        if (wasProp && !g_st.wardPinHasProp) {
            callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 228, 1);
            callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 258, 1);
        }
    }
    refreshContinuousFlag();
}

// During a quick texture selection the game can still report the previous model.
static bool useRecentWardSelection(int ped, bool pinned, const WardWatch& watch) {
    return pinned && ped == g_st.wardPinLastPed && watch.pending(LowMemoryEngine::nowMs()) &&
           g_st.wardPinModelHash == callU32(d4off::GET_ENTITY_MODEL, ped);
}

static void tickWardrobeGuard(int frame, int ped) {
    if (!g_st.wardPinActive || !ped) return;
    // Pause guard while Wasted/Busted respawn guard temporarily swaps to a Story protagonist (states 1,2,3,5) or
    // while deferred ped appearance init is still waiting for pDrawHandler so pins survive respawn.
    if (isRespawnInProgress() || g_st.pendingPedAppearFrames > 0 ||
        g_st.tpState || g_st.cutState || (g_st.pendingSpawnHash && g_st.pendingSpawnType == 5)) return;
    bool slowCheck = ((frame % 15) == 0) || (ped != g_st.wardPinLastPed);
    if (slowCheck) {
        uint32_t curMdl = callU32(d4off::GET_ENTITY_MODEL, ped);
        if (!curMdl || curMdl != g_st.wardPinModelHash) {
            // Player switched character (e.g. Franklin -> Michael) or changed model: drop old pins cleanly
            clearWardrobePins(0);
            return;
        }
        if (callBool(d4off::GET_IS_LOADING_SCREEN_ACTIVE)) {
            // Drop stale wardrobe pins cleanly when loading another Save Game so its outfit is not overwritten
            clearWardrobePins(0);
            return;
        }
        g_st.wardPauseGuard = !callBool(d4off::IS_SCREEN_FADED_IN) ||
                              callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE) ||
                              callBool(d4off::IS_CUTSCENE_ACTIVE) ||
                              callBool(d4off::IS_PLAYER_SWITCH_IN_PROGRESS);
    }
    if (g_st.wardPauseGuard) {
        return;
    }
    // Per-frame reset flags (cheap bit-writes) prevent TakeOffParachutePack / TakeOffScubaGear /
    // SetPedInVehicle head-prop removal BEFORE GTA V can trigger any take-off animation!
    applyWardrobeRetentionFlags(ped, false);

    // No appearance reads between probes. Use elapsed time so high FPS cannot
    // accelerate repairs and a single delayed frame cannot trigger a rewrite.
    if (!slowCheck || !isWardrobePedReady(ped)) return;
    const uint32_t now = LowMemoryEngine::nowMs();
    bool changedAnyPin = false;
    if (g_st.wardPinHasComp) {
        bool isFemale = false;
        bool isFm = false;
        bool checkedFm = false;
        for (int comp = 0; comp < 12; ++comp) {
            if (!g_st.wardPinCompSet[comp]) continue;
            int wantD = g_st.wardPinCompD[comp];
            int wantT = g_st.wardPinCompT[comp];
            int curD  = callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, comp);
            int curT  = callInt(d4off::GET_PED_TEXTURE_VARIATION, ped, comp);
            auto& watch = g_st.wardCompWatch[comp];
            if (curD < 0 || curT < 0) { watch.sampled = false; continue; }
            if (!watch.repairDue(now, curD, curT, curD == wantD && curT == wantT)) continue;
            int maxD = callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, comp);
            int maxT = (wantD >= 0 && wantD < maxD)
                     ? callInt(d4off::GET_NUMBER_OF_PED_TEXTURE_VARIATIONS, ped, comp, wantD) : 0;
            if (wantD >= 0 && wantD < maxD && wantT >= 0 && wantT < maxT && watch.attempts < 2 &&
                callBool(d4off::IS_PED_COMPONENT_VARIATION_VALID, ped, comp, wantD, wantT)) {
                ++watch.attempts;
                callVoid(d4off::SET_PED_COMPONENT_VARIATION, ped, comp, wantD, wantT, 0);
                if (comp == 2) {
                    if (!checkedFm) { isFm = isFreemodePedModel(ped, isFemale); checkedFm = true; }
                    if (isFm) {
                        int ht = g_st.wardFreemodeHairTint;
                        if (ht < 0 || ht > 63) ht = isFemale ? 3 : 2;
                        callVoid(d4off::SET_PED_HAIR_TINT, ped, ht, ht);
                    }
                }
            } else {
                // Hard-rejected variation on this ped: unpin this slot to avoid endless retries
                g_st.wardPinCompSet[comp] = false;
                g_st.wardCompWatch[comp] = {};
                changedAnyPin = true;
            }
        }
    }
    if (g_st.wardPinHasProp && callBool(d4off::IS_PED_HUMAN, ped)) {
        static constexpr int kProps[5] = { 0, 1, 2, 6, 7 };
        for (int i = 0; i < 5; ++i) {
            if (!g_st.wardPinPropSet[i]) continue;
            int prop  = kProps[i];
            int wantP = g_st.wardPinPropD[i];
            int wantT = g_st.wardPinPropT[i];
            int curP  = callInt(d4off::GET_PED_PROP_INDEX, ped, prop);
            int curT  = callInt(d4off::GET_PED_PROP_TEXTURE_INDEX, ped, prop);
            auto& watch = g_st.wardPropWatch[i];
            // -1 is a real empty prop anchor. Its texture is unspecified.
            if (curP < -1 || (curP >= 0 && curT < 0)) { watch.sampled = false; continue; }
            if (!watch.repairDue(now, curP, curP == -1 ? -1 : curT,
                                 curP == wantP && curT == wantT)) continue;
            int maxP = callInt(d4off::GET_NUMBER_OF_PED_PROP_DRAWABLE_VARIATIONS, ped, prop);
            int maxT = (wantP >= 0 && wantP < maxP)
                     ? callInt(d4off::GET_NUMBER_OF_PED_PROP_TEXTURE_VARIATIONS, ped, prop, wantP) : 0;
            if (wantP >= 0 && wantP < maxP && wantT >= 0 && wantT < maxT && watch.attempts < 2) {
                ++watch.attempts;
                if (prop == 0) callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 34, 0);
                callVoid(d4off::SET_PED_PROP_INDEX, ped, prop, wantP, wantT, 1);
            } else {
                unpinWardrobeProp(ped, prop);
            }
        }
    }
    if (changedAnyPin) {
        recomputeWardPinSummary();
        if (!g_st.wardPinHasComp) callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 409, 0);
        refreshContinuousFlag();
    }
}

// ============================================================================
// Wardrobe Body-Integrity & Companion Compatibility Engine (0 idle overhead)
// Runs ONLY on Wardrobe item change / randomize (never per-frame):
//   Layer 1: Live Rockstar GET_FORCED_COMPONENT + GET_SHOP_PED_COMPONENT
//            (auto-pairs ~90% of DLC Freemode Tops & Story DLC outfits on 1.61.1 & 1.73.0)
//   Layer 2: Verified basegame Freemode Tops 0..15 -> Torso (comp 3) table +
//            stale DLC/hands-only Torso arm-safety guard for unforced DLC Tops
//   Layer 3: Live CPedVariationInfoCollection -> CComponentInfo inclusions/exclusions
//            conflict resolver for ALL peds (Story Mode, Freemode, NPCs, Mod peds)
// ============================================================================

static uintptr_t getPedVarCollection(int ped) {
    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    if (!base || !ped) return 0;
    uintptr_t pedPtr = resolveEntityPtr(base, ped);
    if (!pedPtr) return 0;
    uintptr_t pModelInfo = *reinterpret_cast<const uintptr_t*>(pedPtr + 0x20);
    if (!pModelInfo) return 0;
    return *reinterpret_cast<const uintptr_t*>(pModelInfo + 0x240);
}

static bool lookupPedCompMeta(uintptr_t pVarCol, int comp, int globalD,
                              uint32_t& outFlags, uint32_t& outInc, uint32_t& outExc) {
    outFlags = 0;
    outInc = 0;
    outExc = 0;
    if (!pVarCol || comp < 0 || comp > 11 || globalD < 0) return false;
    const uintptr_t* infos = *reinterpret_cast<const uintptr_t* const*>(pVarCol + 0x00);
    uint16_t infoCount = *reinterpret_cast<const uint16_t*>(pVarCol + 0x08);
    if (!infos || infoCount == 0 || infoCount > 512) return false;

    int remD = globalD;
    for (uint16_t k = 0; k < infoCount; ++k) {
        uintptr_t info = infos[k];
        if (!info) continue;
        uint8_t availIdx = *reinterpret_cast<const uint8_t*>(info + 0x04 + comp);
        if (availIdx == 0xFF) continue;
        uintptr_t compArr = *reinterpret_cast<const uintptr_t*>(info + 0x10);
        uint16_t compCnt  = *reinterpret_cast<const uint16_t*>(info + 0x18);
        if (!compArr || availIdx >= compCnt) continue;

        uintptr_t cData = compArr + static_cast<uintptr_t>(availIdx) * 0x18ULL;
        uint8_t localDrawCount = *reinterpret_cast<const uint8_t*>(cData + 0x10);
        if (remD >= static_cast<int>(localDrawCount)) {
            remD -= static_cast<int>(localDrawCount);
            continue;
        }
        uintptr_t ciArr = *reinterpret_cast<const uintptr_t*>(info + 0x30);
        uint16_t ciCnt  = *reinterpret_cast<const uint16_t*>(info + 0x38);
        if (!ciArr || ciCnt == 0 || ciCnt > 2048) return false;
        for (uint16_t j = 0; j < ciCnt; ++j) {
            uintptr_t ci = ciArr + static_cast<uintptr_t>(j) * 0x30ULL;
            uint8_t cId = *reinterpret_cast<const uint8_t*>(ci + 0x2C);
            uint8_t dId = *reinterpret_cast<const uint8_t*>(ci + 0x2D);
            if (static_cast<int>(cId) == comp && static_cast<int>(dId) == remD) {
                uint32_t fl = *reinterpret_cast<const uint32_t*>(ci + 0x1C);
                if (fl == 0) fl = static_cast<uint32_t>(*reinterpret_cast<const uint16_t*>(ci + 0x2A));
                outFlags = fl;
                outInc   = *reinterpret_cast<const uint32_t*>(ci + 0x20);
                outExc   = *reinterpret_cast<const uint32_t*>(ci + 0x24);
                return true;
            }
        }
        return false;
    }
    return false;
}

static bool applyCompanionCompIfValid(int ped, int changedComp, int targetComp,
                                      int targetD, int targetT, bool isFm,
                                      int outChangedD[12], int outChangedMax[12]) {
    if (targetComp < 0 || targetComp > 11 || targetComp == changedComp) return false;
    if (isFm && targetComp == 0) return false;
    if (targetD < 0) return false;
    int maxD = callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, targetComp);
    if (maxD <= 0 || targetD >= maxD) return false;
    if (targetT < 0) targetT = 0;
    if (!isSafeCompVariation(ped, targetComp, targetD, targetT)) {
        if (targetT != 0 && isSafeCompVariation(ped, targetComp, targetD, 0)) {
            targetT = 0;
        } else {
            return false;
        }
    }
    int curD = callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, targetComp);
    int curT = callInt(d4off::GET_PED_TEXTURE_VARIATION, ped, targetComp);
    if (curD == targetD && curT == targetT) return false;

    callVoid(d4off::SET_PED_COMPONENT_VARIATION, ped, targetComp, targetD, targetT, 0);
    pinWardrobeComp(ped, targetComp, targetD, targetT);
    if (outChangedD || outChangedMax) {
        int repCur = targetD;
        int repCnt = maxD;
        if (maxD == 1) {
            int maxT = callInt(d4off::GET_NUMBER_OF_PED_TEXTURE_VARIATIONS, ped, targetComp, 0);
            if (maxT > 1) {
                repCur = targetT;
                repCnt = maxT;
            }
        }
        if (outChangedD)   outChangedD[targetComp]   = repCur;
        if (outChangedMax) outChangedMax[targetComp] = repCnt;
    }
    return true;
}

static bool decodeBasegameForcedEnum(int ped, int targetComp, int fEnumVal,
                                     bool isFm, bool isFemale,
                                     int& outD, int& outT) {
    outD = -1;
    outT = 0;
    if (targetComp < 0 || targetComp > 11 || fEnumVal < 0) return false;
    if (isFm) {
        // Basegame comp 3 (UPPR: 16x1), comp 5 (BAGS: 9x1), comp 10 (DECL: 7/6x1) are 1:1 with drawable index
        if (targetComp == 3 || targetComp == 5 || targetComp == 10) {
            if (fEnumVal < 16) {
                outD = fEnumVal;
                outT = 0;
                return true;
            }
            return false;
        }
        // Basegame comp 8 (ACCS) & other multi-texture basegame slots use flat (d,t) enum indices (e.g. 240 -> 15,0)
        if (fEnumVal == 0) {
            outD = 0;
            outT = 0;
            return true;
        }
        if (targetComp == 8 && ((isFemale && fEnumVal == 14) || (!isFemale && fEnumVal == 15))) {
            outD = fEnumVal;
            outT = 0;
            return true;
        }
        if (fEnumVal >= 16 && fEnumVal < 260) {
            int maxD = callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, targetComp);
            int capD = (maxD < 16) ? maxD : 16;
            int rem = fEnumVal;
            for (int d = 0; d < capD; ++d) {
                int mt = callInt(d4off::GET_NUMBER_OF_PED_TEXTURE_VARIATIONS, ped, targetComp, d);
                if (mt <= 0) mt = 1;
                if (rem < mt) {
                    outD = d;
                    outT = rem;
                    return true;
                }
                rem -= mt;
            }
        }
        return false;
    }
    // Story Mode / non-Freemode basegame forced component: only trust small direct indices (0..31)
    if (fEnumVal < 32) {
        outD = fEnumVal;
        outT = 0;
        return true;
    }
    return false;
}

static bool applyWardrobeCompanionCompat(int ped, int changedComp, int changedDraw, int changedTex,
                                         bool isFm, bool isFemale,
                                         int outChangedD[12], int outChangedMax[12]) {
    if (outChangedD)   { for (int i = 0; i < 12; ++i) outChangedD[i]   = -1; }
    if (outChangedMax) { for (int i = 0; i < 12; ++i) outChangedMax[i] = 1;  }
    if (!ped || changedComp < 0 || changedComp > 11 || changedDraw < 0) return false;
    if (isFm && (changedComp == 0 || changedComp == 2)) return false;

    bool forcedMask[12] = {};
    forcedMask[changedComp] = true;
    bool anyChanged = false;

    // --- Layer 1: Official Rockstar Shop Ped Apparel Forced Components (1.61.1 & 1.73.0) ---
    uint32_t itemHash = callU32(d4off::GET_HASH_NAME_FOR_COMPONENT, ped, changedComp, changedDraw, changedTex);
    if (!itemHash && changedTex != 0) {
        itemHash = callU32(d4off::GET_HASH_NAME_FOR_COMPONENT, ped, changedComp, changedDraw, 0);
    }
    if (itemHash != 0) {
        int fCnt = callInt(d4off::GET_SHOP_PED_APPAREL_FORCED_COMPONENT_COUNT, itemHash);
        if (fCnt > 16) fCnt = 16;
        for (int i = 0; i < fCnt; ++i) {
            int32_t fNameHash = 0;
            int32_t fEnumVal  = -1;
            int32_t fCompType = -1;
            callVoid(d4off::GET_FORCED_COMPONENT, itemHash, i,
                     ptrArg(&fNameHash), ptrArg(&fEnumVal), ptrArg(&fCompType));

            int targetComp = -1, targetD = -1, targetT = 0;
            bool resolved = false;
            uint32_t uNameHash = static_cast<uint32_t>(fNameHash);
            if (uNameHash != 0 && uNameHash != 0x6E3C5C6BU) { // 0x6E3C5C6B == joaat("0")
                uint64_t shopBuf[32] = {};
                callVoid(d4off::INIT_SHOP_PED_COMPONENT, ptrArg(shopBuf));
                callVoid(d4off::GET_SHOP_PED_COMPONENT, uNameHash, ptrArg(shopBuf));
                if (static_cast<uint32_t>(shopBuf[1] & 0xFFFFFFFFULL) == uNameHash) {
                    targetD    = static_cast<int32_t>(shopBuf[3] & 0xFFFFFFFFULL);
                    targetT    = static_cast<int32_t>(shopBuf[4] & 0xFFFFFFFFULL);
                    targetComp = static_cast<int32_t>(shopBuf[6] & 0xFFFFFFFFULL);
                    if (targetComp < 0 || targetComp > 11) targetComp = fCompType;
                    resolved = (targetComp >= 0 && targetComp <= 11 && targetD >= 0);
                }
            }
            if (!resolved && fCompType >= 0 && fCompType <= 11 && fEnumVal >= 0) {
                targetComp = fCompType;
                resolved = decodeBasegameForcedEnum(ped, targetComp, fEnumVal, isFm, isFemale, targetD, targetT);
            }
            if (!resolved || targetComp == changedComp || (isFm && targetComp == 0)) continue;

            if (applyCompanionCompIfValid(ped, changedComp, targetComp, targetD, targetT,
                                          isFm, outChangedD, outChangedMax)) {
                anyChanged = true;
            }
            // Mark official forced slot so later layers do not override Rockstar's exact pairing
            if (targetComp >= 0 && targetComp <= 11) {
                forcedMask[targetComp] = true;
            }
        }
    }

    // --- Layer 2: Basegame Freemode Tops 0..15 Verified Table + Unforced DLC Arm Safety ---
    if (isFm && changedComp == 11) {
        static constexpr int kBaseFreemodeTorsoMale[16] = {
            0, 0, 2, 1, 1, 5, 1, 1, 0, 0, 1, 11, 12, 11, 12, 15
        };
        static constexpr int kBaseFreemodeTorsoFemale[16] = {
            0, 5, 2, 3, 4, 4, 5, 6, 5, 9, 3, 11, 12, 4, 14, 15
        };
        if (!forcedMask[3]) {
            if (changedDraw < 16) {
                int wantTorso = isFemale ? kBaseFreemodeTorsoFemale[changedDraw]
                                         : kBaseFreemodeTorsoMale[changedDraw];
                if (applyCompanionCompIfValid(ped, 11, 3, wantTorso, 0, true, outChangedD, outChangedMax)) {
                    anyChanged = true;
                }
                forcedMask[3] = true;
                // Shirtless (Male 15) / Bikini (Female 15): clear floating undershirt if not forced
                if (changedDraw == 15 && !forcedMask[8]) {
                    int emptyUnder = isFemale ? 14 : 15;
                    if (applyCompanionCompIfValid(ped, 11, 8, emptyUnder, 0, true, outChangedD, outChangedMax)) {
                        anyChanged = true;
                    }
                    forcedMask[8] = true;
                }
            } else {
                // Unforced DLC/special top (>= 16): guard against leftover DLC glove/cutout (>= 16),
                // bare chest (15), or hands-only sleeve cuts that make arms disappear!
                int curTorso = callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, 3);
                bool riskyTorso = (curTorso >= 16 || curTorso == 15);
                if (!riskyTorso) {
                    if (!isFemale) {
                        riskyTorso = (curTorso == 1 || curTorso == 4 || curTorso == 6 ||
                                      curTorso == 12 || curTorso == 14);
                    } else {
                        riskyTorso = (curTorso == 1 || curTorso == 3 || curTorso == 5 ||
                                      curTorso == 6 || curTorso == 7);
                    }
                }
                if (riskyTorso) {
                    if (applyCompanionCompIfValid(ped, 11, 3, 0, 0, true, outChangedD, outChangedMax)) {
                        anyChanged = true;
                    } else if (isFemale &&
                               applyCompanionCompIfValid(ped, 11, 3, 14, 0, true, outChangedD, outChangedMax)) {
                        anyChanged = true;
                    }
                }
            }
        }
    }

    // --- Layer 3: Live CComponentInfo inclusions/exclusions Conflict Resolver (All Peds) ---
    uintptr_t pVarCol = getPedVarCollection(ped);
    if (pVarCol) {
        uint32_t selFlags = 0, selInc = 0, selExc = 0;
        if (lookupPedCompMeta(pVarCol, changedComp, changedDraw, selFlags, selInc, selExc) &&
            (selInc != 0 || selExc != 0)) {
            int checkSlots[6] = { -1, -1, -1, -1, -1, -1 };
            int checkCount = 0;
            switch (changedComp) {
                case 11: checkSlots[0] = 3; checkSlots[1] = 8; checkSlots[2] = 9; checkSlots[3] = 5; checkSlots[4] = 10; checkCount = 5; break;
                case 3:  checkSlots[0] = 11; checkSlots[1] = 8; checkSlots[2] = 9; checkSlots[3] = 5; checkCount = 4; break;
                case 8:  checkSlots[0] = 11; checkSlots[1] = 3; checkSlots[2] = 9; checkCount = 3; break;
                case 9:  checkSlots[0] = 11; checkSlots[1] = 8; checkSlots[2] = 3; checkCount = 3; break;
                case 5:  checkSlots[0] = 11; checkSlots[1] = 3; checkCount = 2; break;
                case 7:  checkSlots[0] = 11; checkSlots[1] = 8; checkSlots[2] = 3; checkCount = 3; break;
                case 4:  checkSlots[0] = 6;  checkCount = 1; break;
                case 6:  checkSlots[0] = 4;  checkCount = 1; break;
                default: break;
            }
            for (int si = 0; si < checkCount; ++si) {
                int oc = checkSlots[si];
                if (oc < 0 || oc > 11 || forcedMask[oc] || (isFm && oc == 0)) continue;
                int maxOD = callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, oc);
                if (maxOD <= 1) continue;
                int curOD = callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, oc);
                if (curOD < 0 || curOD >= maxOD) continue;

                uint32_t oFlags = 0, oInc = 0, oExc = 0;
                if (!lookupPedCompMeta(pVarCol, oc, curOD, oFlags, oInc, oExc)) continue;
                if (((selExc & oInc) == 0) && ((oExc & selInc) == 0)) continue;

                // Conflict detected! Find best valid non-conflicting replacement for slot oc.
                int bestD = -1;
                int bestT = 0;
                int bestScore = -1;

                // Fast-path preferred neutral defaults (Freemode blank undershirt or slot 0)
                int prefOrder[2] = { 0, -1 };
                int prefCnt = 1;
                if (isFm && oc == 8) {
                    prefOrder[0] = isFemale ? 14 : 15;
                    prefOrder[1] = 0;
                    prefCnt = 2;
                }
                for (int pi = 0; pi < prefCnt; ++pi) {
                    int pd = prefOrder[pi];
                    if (pd < 0 || pd >= maxOD || pd == curOD) continue;
                    uint32_t cf = 0, ci = 0, ce = 0;
                    lookupPedCompMeta(pVarCol, oc, pd, cf, ci, ce);
                    if (((selExc & ci) == 0) && ((ce & selInc) == 0) &&
                        isSafeCompVariation(ped, oc, pd, 0)) {
                        bestD = pd;
                        bestT = 0;
                        bestScore = 10;
                        break;
                    }
                }
                if (bestD < 0) {
                    int scanCap = (maxOD < 128) ? maxOD : 128;
                    for (int candD = 0; candD < scanCap; ++candD) {
                        if (candD == curOD) continue;
                        uint32_t cf = 0, ci = 0, ce = 0;
                        lookupPedCompMeta(pVarCol, oc, candD, cf, ci, ce);
                        if (((selExc & ci) != 0) || ((ce & selInc) != 0)) continue;
                        int score = ((selInc & ci) != 0) ? 2 : ((candD == 0) ? 1 : 0);
                        if (score <= bestScore) continue;
                        int maxT = callInt(d4off::GET_NUMBER_OF_PED_TEXTURE_VARIATIONS, ped, oc, candD);
                        if (maxT <= 0) continue;
                        int validT = -1;
                        if (callBool(d4off::IS_PED_COMPONENT_VARIATION_VALID, ped, oc, candD, 0)) {
                            validT = 0;
                        } else {
                            int tCap = (maxT < 8) ? maxT : 8;
                            for (int t = 1; t < tCap; ++t) {
                                if (callBool(d4off::IS_PED_COMPONENT_VARIATION_VALID, ped, oc, candD, t)) {
                                    validT = t;
                                    break;
                                }
                            }
                        }
                        if (validT < 0) continue;
                        bestD = candD;
                        bestT = validT;
                        bestScore = score;
                        if (bestScore >= 2) break;
                    }
                }
                if (bestD >= 0 &&
                    applyCompanionCompIfValid(ped, changedComp, oc, bestD, bestT,
                                              isFm, outChangedD, outChangedMax)) {
                    anyChanged = true;
                }
            }
        }
    }
    return anyChanged;
}

static void appendWardrobeCompanionUpdates(std::string& reply,
                                           const int changedD[12],
                                           const int changedMax[12]) {
    bool first = true;
    for (int c = 0; c < 12; ++c) {
        if (changedD[c] < 0) continue;
        if (first) {
            reply += ":U:";
            first = false;
        } else {
            reply += ",";
        }
        reply += std::to_string(c);
        reply += "=";
        reply += std::to_string(changedD[c]);
        reply += "/";
        reply += std::to_string(changedMax[c] > 0 ? changedMax[c] : 1);
    }
}

// Vanilla mp_m_claude_01, mp_m_niko_01, mp_m_marston_01, mp_f_misty_01 are incomplete
// GTA Online Character Creator portrait busts (missing hands/limbs/lower body in stock RPF).
// Map them seamlessly onto full-body mp_m_freemode_01 / mp_f_freemode_01 with Rockstar's
// official Heritage Head Blend IDs (42=Claude, 43=Niko, 44=John, 45=Misty) + verified outfits.
static bool resolveHeritagePedModel(uint32_t rawHash, uint32_t& outModelHash, int& outPreset) {
    static uint32_t sClaude = 0, sNiko = 0, sMarston = 0, sMisty = 0;
    if (!sClaude) {
        sClaude  = callU32(d4off::GET_HASH_KEY, ptrArg("mp_m_claude_01"));
        sNiko    = callU32(d4off::GET_HASH_KEY, ptrArg("mp_m_niko_01"));
        sMarston = callU32(d4off::GET_HASH_KEY, ptrArg("mp_m_marston_01"));
        sMisty   = callU32(d4off::GET_HASH_KEY, ptrArg("mp_f_misty_01"));
    }
    uint32_t sMpM = 0, sMpF = 0;
    if (rawHash == sClaude)  { getFreemodeModelHashes(sMpM, sMpF); outModelHash = sMpM; outPreset = 1; return true; }
    if (rawHash == sNiko)    { getFreemodeModelHashes(sMpM, sMpF); outModelHash = sMpM; outPreset = 2; return true; }
    if (rawHash == sMarston) { getFreemodeModelHashes(sMpM, sMpF); outModelHash = sMpM; outPreset = 3; return true; }
    if (rawHash == sMisty)   { getFreemodeModelHashes(sMpM, sMpF); outModelHash = sMpF; outPreset = 4; return true; }
    outModelHash = rawHash;
    outPreset = 0;
    return false;
}

static void repairInvalidPedComponents(int ped) {
    for (int comp = 0; comp < 12; ++comp) {
        int maxD = callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, comp);
        if (maxD <= 0) continue;
        int curD = callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, comp);
        int curT = callInt(d4off::GET_PED_TEXTURE_VARIATION, ped, comp);
        if (isSafeCompVariation(ped, comp, curD, curT)) continue;
        int startD = (curD >= 0 && curD < maxD) ? curD : 0;
        int safeD = findNearestValidDrawable(ped, comp, startD, maxD, 1);
        if (safeD < 0) continue;
        int maxT = callInt(d4off::GET_NUMBER_OF_PED_TEXTURE_VARIATIONS, ped, comp, safeD);
        int safeT = findNearestValidTexture(ped, comp, safeD, 0, maxT, 1);
        if (safeT < 0) safeT = 0;
        callVoid(d4off::SET_PED_COMPONENT_VARIATION, ped, comp, safeD, safeT, 0);
    }
}

static bool applyPedAppearanceInternal(int targetPed, uint32_t modelHash, int heritagePreset,
                                       bool isPlayerPed, bool preserveWardrobe = false) {
    if (isPlayerPed && !preserveWardrobe) {
        clearWardrobePins(0);
        g_st.wardActiveComp = 11;
        g_st.wardActiveProp = 0;
        g_st.wardFreemodeHead = 0;
    }
    if (!isPedVariationStructReady(targetPed)) return false;
    callVoid(d4off::SET_PED_DEFAULT_COMPONENT_VARIATION, targetPed);

    uint32_t sMpM = 0, sMpF = 0;
    getFreemodeModelHashes(sMpM, sMpF);
    if (modelHash == sMpM || modelHash == sMpF) {
        bool isFemale = (modelHash == sMpF);
        int headId = isFemale ? 21 : 0; // 0=Benjamin, 21=Hannah
        int hairD = 2, hairTint = isFemale ? 3 : 2;
        int beardIdx = -1;
        float beardOp = 0.0f;
        // Exact closed-front outfits with Rockstar-verified BestTorsoDrawable pairings
        // (present in both v1.61.1 & v1.73.0) + basegame fallback if DLC absent.
        int topD = 0, topT = 0, torsoD = 0;
        int fbTopD = 0, fbTopT = 0, fbTorsoD = 0;
        int underD = isFemale ? 14 : 15;
        int legsD = 1, legsT = 0;
        int shoesD = 1, shoesT = 0;

        if (!isFemale && heritagePreset == 1) {
            // Claude Speed (GTA III): Heritage 42, Full Black Leather Jacket + Olive Cargo + Blue Skate Shoes
            headId = 42; hairD = 10; hairTint = 2; beardIdx = -1;
            topD = 64; topT = 0; torsoD = 12;
            fbTopD = 0; fbTopT = 2; fbTorsoD = 0;
            legsD = 9; legsT = 0; shoesD = 1; shoesT = 5;
        } else if (!isFemale && heritagePreset == 2) {
            // Niko Bellic (GTA IV): Heritage 43, Buzzcut + Stubble + Green Stealth Jacket + Work Pants & Boots
            headId = 43; hairD = 1; hairTint = 2; beardIdx = 11; beardOp = 0.85f;
            topD = 61; topT = 2; torsoD = 4;
            fbTopD = 0; fbTopT = 2; fbTorsoD = 0;
            legsD = 7; legsT = 0; shoesD = 12; shoesT = 6;
        } else if (!isFemale && heritagePreset == 3) {
            // John Marston (RDR): Heritage 44, Long Hair + Scruffy Beard + Black Flight Jacket + Jeans + Work Boots
            headId = 44; hairD = 15; hairTint = 3; beardIdx = 18; beardOp = 0.95f;
            topD = 54; topT = 0; torsoD = 4;
            fbTopD = 0; fbTopT = 2; fbTorsoD = 0;
            legsD = 0; legsT = 4; shoesD = 12; shoesT = 8;
        } else if (isFemale && heritagePreset == 4) {
            // Misty (GTA III): Heritage 45, Bob + Leopard Tank + Black Skinny + Black Ankle Boots
            headId = 45; hairD = 7; hairTint = 3; beardIdx = -1;
            topD = 32; topT = 0; torsoD = 4;
            fbTopD = 0; fbTopT = 0; fbTorsoD = 0;
            legsD = 0; legsT = 1; shoesD = 8; shoesT = 0;
        }

        if (isPlayerPed && preserveWardrobe) {
            if (g_st.wardFreemodeHead >= 0 && g_st.wardFreemodeHead <= 45) {
                headId = g_st.wardFreemodeHead;
            }
            if (g_st.wardFreemodeHairTint >= 0 && g_st.wardFreemodeHairTint <= 63) {
                hairTint = g_st.wardFreemodeHairTint;
            }
        }
        if (isPlayerPed) {
            g_st.wardFreemodeHead = headId;
            g_st.wardFreemodeHairTint = hairTint;
            g_st.wardHeadBlendPed = targetPed;
        }
        // Ensure Head (comp 0) is drawable 0 before HeadBlend so MP Freemode head never stays blank/invisible
        // (SET_PED_DEFAULT_COMPONENT_VARIATION is a no-op on streamed Freemode peds when pVarCol+0x12 bit 0 is set!)
        callVoid(d4off::SET_PED_COMPONENT_VARIATION, targetPed, 0, 0, 0, 0);
        callVoid(d4off::SET_PED_HEAD_BLEND_DATA, targetPed,
                 headId, headId, 0, headId, headId, 0,
                 f2u(0.0f), f2u(0.0f), f2u(0.0f), 0);

        // Explicitly clear auxiliary components (mask, bag, accessories, armor, decals) to clean defaults
        static constexpr int kClearComps[5] = { 1, 5, 7, 9, 10 };
        for (int i = 0; i < 5; ++i) {
            int c = kClearComps[i];
            if (callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, targetPed, c) > 0) {
                callVoid(d4off::SET_PED_COMPONENT_VARIATION, targetPed, c, 0, 0, 0);
            }
        }

        if (isSafeCompVariation(targetPed, 2, hairD, 0)) {
            callVoid(d4off::SET_PED_COMPONENT_VARIATION, targetPed, 2, hairD, 0, 0);
        }
        callVoid(d4off::SET_PED_HAIR_TINT, targetPed, hairTint, hairTint);
        if (beardIdx >= 0) {
            callVoid(d4off::SET_PED_HEAD_OVERLAY, targetPed, 1, beardIdx, f2u(beardOp));
            callVoid(d4off::SET_PED_HEAD_OVERLAY_TINT, targetPed, 1, 1, hairTint, hairTint);
        } else {
            callVoid(d4off::SET_PED_HEAD_OVERLAY, targetPed, 1, 255, f2u(0.0f));
        }

        bool topReady = isSafeCompVariation(targetPed, 11, topD, topT) &&
                        isSafeCompVariation(targetPed, 3, torsoD, 0);
        int useTopD   = topReady ? topD   : fbTopD;
        int useTopT   = topReady ? topT   : fbTopT;
        int useTorsoD = topReady ? torsoD : fbTorsoD;

        const int comps[5][3] = {
            { 8,  underD,   0      },
            { 3,  useTorsoD, 0     },
            { 11, useTopD,  useTopT},
            { 4,  legsD,    legsT  },
            { 6,  shoesD,   shoesT },
        };
        for (int i = 0; i < 5; ++i) {
            int c = comps[i][0], d = comps[i][1], t = comps[i][2];
            if (isSafeCompVariation(targetPed, c, d, t)) {
                callVoid(d4off::SET_PED_COMPONENT_VARIATION, targetPed, c, d, t, 0);
            } else if (isSafeCompVariation(targetPed, c, d, 0)) {
                callVoid(d4off::SET_PED_COMPONENT_VARIATION, targetPed, c, d, 0, 0);
            } else {
                int maxD = callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, targetPed, c);
                int safeT = 0;
                int safeD = findNearestValidDrawableWithTex(targetPed, c, 0, maxD, 1, safeT);
                if (safeD >= 0) {
                    callVoid(d4off::SET_PED_COMPONENT_VARIATION, targetPed, c, safeD, safeT, 0);
                }
            }
        }
        return true;
    }

    // All non-freemode peds: repair any component slot where SetVarDefault's (0, 0) is invalid/empty
    repairInvalidPedComponents(targetPed);
    return true;
}

static void initAppliedPlayerPedAppearance(int newPed, uint32_t modelHash, int heritagePreset = 0,
                                           bool preserveWardrobe = false) {
    if (applyPedAppearanceInternal(newPed, modelHash, heritagePreset, true, preserveWardrobe)) {
        g_st.pendingPedAppearFrames = 0;
        g_st.pendingPedAppearHash = 0;
        g_st.pendingPedAppearPreset = 0;
        g_st.pendingPedAppearKeepWard = false;
        if (preserveWardrobe && g_st.wardPinActive && g_st.wardPinModelHash == modelHash) {
            g_st.wardPinLastPed = 0;
            for (int c = 0; c < 12; ++c) g_st.wardCompWatch[c] = {};
            for (int p = 0; p < 5; ++p) g_st.wardPropWatch[p] = {};
        }
    } else {
        // Streamed ped (e.g. mp_m_freemode_01 / mp_f_freemode_01) drawHandler not ready on frame 0:
        // retry automatically on subsequent game frames until ready so ped never stays blank/empty!
        g_st.pendingPedAppearHash = modelHash;
        g_st.pendingPedAppearPreset = heritagePreset;
        g_st.pendingPedAppearKeepWard = preserveWardrobe;
        g_st.pendingPedAppearFrames = 60;
        refreshContinuousFlag();
    }
}

static bool findSafeGroundZ(float x, float y, float refZ, float& outGz) {
    // Probe just above the ped first so hospital awnings/overhangs (~4-6m above sidewalk) are never hit!
    const float offsets[2] = { 1.5f, 3.2f };
    for (int i = 0; i < 2; ++i) {
        float gz = 0.0f;
        if (callBool(d4off::GET_GROUND_Z_FOR_3D_COORD,
                     f2u(x), f2u(y), f2u(refZ + offsets[i]), ptrArg(&gz), 0, 0)) {
            if (std::isfinite(gz) && gz > -150.0f && gz <= refZ + 1.25f) {
                outGz = gz;
                return true;
            }
        }
    }
    return false;
}

static float computePedFootToRootOffset(uintptr_t base, int ped, uint32_t modelHash) {
    float gtr = 0.0f;
    if (base && ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
        uintptr_t pedPtr = resolveEntityPtr(base, ped);
        if (pedPtr) {
            uintptr_t capPtr = *reinterpret_cast<const uintptr_t*>(pedPtr + 0x12b8);
            if (capPtr > 0x10000ULL) {
                float rawGtr = *reinterpret_cast<const float*>(capPtr + 0x1c);
                if (std::isfinite(rawGtr) && rawGtr >= 0.15f && rawGtr <= 2.50f) {
                    gtr = rawGtr;
                }
            }
        }
    }
    if (g_st.tinyPedOn && gtr >= 0.15f) {
        return gtr;
    }
    float dimFoot = 0.0f;
    if (modelHash) {
        ScrVec3 mn{}, mx{};
        callVoid(d4off::GET_MODEL_DIMENSIONS, modelHash, ptrArg(&mn), ptrArg(&mx));
        float rawDim = -mn.z;
        if (std::isfinite(rawDim) && rawDim >= 0.15f && rawDim <= 2.50f) {
            dimFoot = rawDim;
        }
    }
    float best = (gtr > dimFoot) ? gtr : dimFoot;
    if (best < 0.25f) best = 1.0f;
    if (best > 2.50f) best = 2.50f;
    return best;
}

static void stabilizeAppliedPlayerPed(uintptr_t base, int player, int newPed, uint32_t modelHash,
                                      const ScrVec3& refPos, float refHdg, bool forceGroundSnap,
                                      float& outGroundZ, float& outFootOff) {
    outFootOff = computePedFootToRootOffset(base, newPed, modelHash);
    outGroundZ = refPos.z - outFootOff;
    if (!newPed || !callBool(d4off::DOES_ENTITY_EXIST, newPed)) return;

    // Guarantee CGameWorld::ChangePedModel never leaves collision disabled, collision-streaming off, or entity frozen
    callVoid(d4off::SET_ENTITY_LOAD_COLLISION_FLAG, newPed, 1);
    callVoid(d4off::SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION, newPed, 1);
    if (!g_st.noClipOn) {
        callVoid(d4off::SET_ENTITY_COLLISION, newPed, 1, 1);
        callVoid(d4off::SET_ENTITY_HAS_GRAVITY, newPed, 1);
    }
    callVoid(d4off::SET_ENTITY_DYNAMIC, newPed, 1);
    callVoid(d4off::FREEZE_ENTITY_POSITION, newPed, g_st.freezePlayerOn ? 1 : 0);

    bool inVeh   = callBool(d4off::IS_PED_IN_ANY_VEHICLE, newPed, 0);
    bool inWater = callBool(d4off::IS_ENTITY_IN_WATER, newPed);
    if (!inVeh && !inWater && !g_st.noClipOn && !g_st.supermanOn) {
        float gz = 0.0f;
        bool hasGz = findSafeGroundZ(refPos.x, refPos.y, refPos.z, gz);
        if (hasGz) outGroundZ = gz;
        bool feetClip = hasGz && (refPos.z < gz + outFootOff + 0.04f);
        if (forceGroundSnap || feetClip) {
            float safeZ = hasGz
                ? (gz + outFootOff + 0.12f)
                : std::max(refPos.z + 0.15f, refPos.z + (outFootOff - 1.0f) + 0.15f);
            callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(refPos.x), f2u(refPos.y), f2u(safeZ));
            if (forceGroundSnap) {
                callVoid(d4off::CLEAR_PED_TASKS_IMMEDIATELY, newPed);
            }
            callVoid(d4off::SET_ENTITY_VELOCITY, newPed, f2u(0.0f), f2u(0.0f), f2u(0.0f));
            callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, newPed,
                     f2u(refPos.x), f2u(refPos.y), f2u(safeZ), 0, 0, 0);
            callVoid(d4off::SET_ENTITY_HEADING, newPed, f2u(refHdg));
        }
    }
    if (forceGroundSnap) {
        callVoid(d4off::SET_PLAYER_CONTROL, player, 1, 0);
    }
}

static void recordPlayerModelChange(int prevPed, uint32_t newHash, int heritagePreset = 0) {
    // Release any in-flight RespawnGuard model requests before overwriting model tracking state
    if (g_st.respawnGuardState == 1 && g_st.savedStoryModel != 0 && g_st.savedStoryModel != newHash) {
        callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.savedStoryModel);
    }
    if (g_st.respawnPreRequested && g_st.activeCustomModel != 0 && g_st.activeCustomModel != newHash) {
        callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.activeCustomModel);
    }
    uint32_t hM = 0, hF = 0, hT = 0;
    ensureStoryProtagonistHashes(hM, hF, hT);
    if (prevPed && callBool(d4off::DOES_ENTITY_EXIST, prevPed)) {
        uint32_t prevHash = callU32(d4off::GET_ENTITY_MODEL, prevPed);
        if (prevHash == hM || prevHash == hF || prevHash == hT) {
            g_st.savedStoryModel = prevHash;
        }
    }
    if (!g_st.savedStoryModel) g_st.savedStoryModel = hM;
    if (newHash == hM || newHash == hF || newHash == hT) {
        g_st.savedStoryModel = newHash;
        g_st.activeCustomModel = 0;
        g_st.activeHeritagePreset = 0;
    } else {
        g_st.activeCustomModel = newHash;
        g_st.activeHeritagePreset = heritagePreset;
    }
    if (g_st.respawnLayer2LoadScene && callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) {
        callVoid(d4off::NEW_LOAD_SCENE_STOP);
    }
    if (g_st.respawnLayer2Frozen || g_st.respawnFrozenWait > 0) {
        if (prevPed && callBool(d4off::DOES_ENTITY_EXIST, prevPed)) {
            callVoid(d4off::FREEZE_ENTITY_POSITION, prevPed, g_st.freezePlayerOn ? 1 : 0);
            callVoid(d4off::SET_ENTITY_COLLISION, prevPed, 1, 1);
        }
        if (callBool(d4off::IS_SCREEN_FADED_OUT) || callBool(d4off::IS_SCREEN_FADING_OUT)) {
            callVoid(d4off::DO_SCREEN_FADE_IN, 500);
        }
    }
    g_st.respawnGuardState = 0;
    g_st.respawnStateTicks = 0;
    g_st.respawnFadedInTicks = 0;
    g_st.respawnStableTicks = 0;
    g_st.respawnStateStartMs = 0;
    g_st.respawnNoSceneStartMs = 0;
    g_st.respawnFadedInStartMs = 0;
    g_st.respawnWasBusted = false;
    g_st.respawnSawFadedOut = false;
    g_st.respawnLayer2Frozen = false;
    g_st.respawnLayer2LoadScene = false;
    g_st.respawnPreRequested = false;
    g_st.respawnRescues = 0;
    g_st.respawnFrozenWait = 0;
    g_st.lastPedStateApplied = 0;
    if (g_st.tpState != 0) {
        abortSafeTeleport(true);
    }
}

// ============================================================================
// Unified Non-Blocking Multi-Frame Streaming Teleport Engine
// Eliminates blurry LOD textures & streaming crashes across all teleport modes
// (Waypoint, Mission Objective, Landmarks, Custom Coords, Safehouses, Shops,
//  IPLs/Interiors, FreeCam TP, Spooner TP, Teleport Gun, Forward/Up/Ground).
// ============================================================================
static inline bool isCutsceneOrSwitchActive() {
    return g_st.cutState != 0 ||
           callBool(d4off::IS_CUTSCENE_ACTIVE) ||
           callBool(d4off::IS_CUTSCENE_PLAYING) ||
           callBool(d4off::IS_PLAYER_SWITCH_IN_PROGRESS);
}

static void abortSafeTeleport(bool fadeInIfNeeded, bool sceneTakeover) {
    if (!sceneTakeover && g_st.tpStartedLoadScene && callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) {
        callVoid(d4off::NEW_LOAD_SCENE_STOP);
    }
    if (g_st.tpSetHdArea) {
        callVoid(d4off::CLEAR_HD_AREA);
    }
    if (!sceneTakeover && !isAnyFreeCamActive() && g_st.cutState == 0) {
        callVoid(d4off::CLEAR_FOCUS);
    }
    if (g_st.tpPinnedInterior != 0 && callBool(d4off::IS_VALID_INTERIOR, g_st.tpPinnedInterior)) {
        callVoid(d4off::UNPIN_INTERIOR, g_st.tpPinnedInterior);
    }
    bool weFrozeTarget = (g_st.tpState == 2 || g_st.tpState == 3 ||
                          (g_st.tpState == 1 && !g_st.tpWaitingUnpause)) ||
                         (g_st.tpShieldFreezeFrames > 0);
    if (g_st.tpTargetEnt != 0 && callBool(d4off::DOES_ENTITY_EXIST, g_st.tpTargetEnt)) {
        if (!g_st.freezePlayerOn && !g_st.noClipOn && (!sceneTakeover || weFrozeTarget)) {
            callVoid(d4off::FREEZE_ENTITY_POSITION, g_st.tpTargetEnt, 0);
        }
    }
    if (fadeInIfNeeded && (g_st.tpDidFade || (!sceneTakeover && g_st.tpFadeInGuard)) &&
        !callBool(d4off::IS_SCREEN_FADED_IN) && !callBool(d4off::IS_SCREEN_FADING_IN)) {
        callVoid(d4off::DO_SCREEN_FADE_IN, 250);
    }
    g_st.tpState = 0;
    g_st.tpTargetEnt = 0;
    g_st.tpTargetPed = 0;
    g_st.tpFindGround = false;
    g_st.tpIsIpl = false;
    g_st.tpIsSkyOrWater = false;
    g_st.tpDidFade = false;
    g_st.tpWaitingUnpause = false;
    g_st.tpFadeInGuard = false;
    g_st.tpFadeInRetryFrames = 0;
    g_st.tpStartedLoadScene = false;
    g_st.tpSetHdArea = false;
    g_st.tpWasFrozen = false;
    g_st.tpGroundResolved = false;
    g_st.tpLandedOnWater = false;
    g_st.tpProbeIdx = 0;
    g_st.tpProbeCooldown = 0;
    g_st.tpSettleFrames = 0;
    g_st.tpShieldFrames = 0;
    g_st.tpShieldFreezeFrames = 0;
    g_st.tpPinnedInterior = 0;
    g_st.tpWaitInteriorId = 0;
    g_st.tpStartMs = 0;
    g_st.tpStageMs = 0;
    g_st.tpLastTickMs = 0;
    refreshContinuousFlag();
}

static void tpPlaceEntity(int ped, int activeVeh, float x, float y, float z, float heading) {
    int tgt = (activeVeh && callBool(d4off::DOES_ENTITY_EXIST, activeVeh)) ? activeVeh : ped;
    if (!tgt || !callBool(d4off::DOES_ENTITY_EXIST, tgt)) return;
    callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(x), f2u(y), f2u(z));
    callVoid(d4off::SET_ENTITY_LOAD_COLLISION_FLAG, tgt, 1);
    callVoid(d4off::SET_ENTITY_VELOCITY, tgt, f2u(0.0f), f2u(0.0f), f2u(0.0f));
    callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, tgt, f2u(x), f2u(y), f2u(z), 0, 0, 0);
    if (heading >= 0.0f) {
        callVoid(d4off::SET_ENTITY_HEADING, tgt, f2u(heading));
    }
    if (g_st.noClipOn) {
        g_st.noClipPos = ScrVec3(x, y, z);
    }
    if (isAnyFreeCamActive()) {
        float fdx = x - g_st.freeCamPos.x;
        float fdy = y - g_st.freeCamPos.y;
        float fdz = z - g_st.freeCamPos.z;
        if ((fdx * fdx + fdy * fdy + fdz * fdz) > 225.0f) {
            g_st.freeCamPos = ScrVec3(x, y, z + 1.5f);
            callVoid(d4off::SET_CAM_COORD, g_st.freeCamHandle,
                     f2u(g_st.freeCamPos.x), f2u(g_st.freeCamPos.y), f2u(g_st.freeCamPos.z));
        }
    }
}

static bool tpTryResolveGround(float tx, float ty, float& outZ, bool& outWater) {
    static constexpr float kProbeHeights[13] = {
        1000.0f, 820.0f, 660.0f, 520.0f, 400.0f, 300.0f, 220.0f,
        160.0f, 110.0f, 70.0f, 40.0f, 20.0f, 5.0f
    };
    float gz = 0.0f;
    for (int i = 0; i < 13; ++i) {
        if (callBool(d4off::GET_GROUND_Z_FOR_3D_COORD, f2u(tx), f2u(ty), f2u(kProbeHeights[i]), ptrArg(&gz), 0, 0) &&
            gz > -190.0f) {
            float wz = 0.0f;
            if (callBool(d4off::GET_WATER_HEIGHT, f2u(tx), f2u(ty), f2u(200.0f), ptrArg(&wz)) &&
                wz > gz + 1.5f && gz < -2.0f) {
                outZ = wz;
                outWater = true;
                return true;
            }
            outZ = gz;
            outWater = false;
            return true;
        }
    }
    return false;
}

static void tpBeginStreamPhase(int ped, int activeVeh) {
    int tgt = (activeVeh && callBool(d4off::DOES_ENTITY_EXIST, activeVeh)) ? activeVeh : ped;
    if (!tgt || !callBool(d4off::DOES_ENTITY_EXIST, tgt)) {
        abortSafeTeleport(true);
        return;
    }
    g_st.tpTargetEnt = tgt;
    g_st.tpTargetPed = ped;
    g_st.tpState = 2;
    g_st.tpStageMs = gpNowMs();
    g_st.tpProbeIdx = 0;
    g_st.tpProbeCooldown = 0;

    // Flush stale origin HD area & focus so streaming budget goes 100% to destination
    callVoid(d4off::CLEAR_HD_AREA);
    if (g_st.cutState == 0) {
        callVoid(d4off::CLEAR_FOCUS);
    }

    callVoid(d4off::FREEZE_ENTITY_POSITION, tgt, 1);
    callVoid(d4off::SET_ENTITY_VELOCITY, tgt, f2u(0.0f), f2u(0.0f), f2u(0.0f));
    callVoid(d4off::SET_ENTITY_LOAD_COLLISION_FLAG, tgt, 1);
    callVoid(d4off::SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION, tgt, 1);
    if (!g_st.noClipOn) {
        callVoid(d4off::SET_ENTITY_COLLISION, tgt, 1, 1);
    }

    float initEntityZ = g_st.tpFindGround ? 200.0f : g_st.tpZ;
    float loadZ = g_st.tpFindGround ? 80.0f : g_st.tpZ;
    float radius = g_st.tpIsIpl ? 180.0f : (g_st.tpIsSkyOrWater ? 120.0f : 150.0f);

    tpPlaceEntity(ped, activeVeh, g_st.tpX, g_st.tpY, initEntityZ, g_st.tpHeading);

    if (callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) {
        callVoid(d4off::NEW_LOAD_SCENE_STOP);
    }
    bool started = callBool(d4off::NEW_LOAD_SCENE_START_SPHERE,
                            f2u(g_st.tpX), f2u(g_st.tpY), f2u(loadZ), f2u(radius), 0);
    g_st.tpStartedLoadScene = started;
    g_st.tpLoadZ = loadZ;

    callVoid(d4off::SET_HD_AREA, f2u(g_st.tpX), f2u(g_st.tpY), f2u(loadZ), f2u(30.0f));
    g_st.tpSetHdArea = true;
    callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(g_st.tpX), f2u(g_st.tpY), f2u(loadZ));
}

static bool startSafeTeleport(int ped, float tx, float ty, float tz, float heading, bool findGround, bool isIpl) {
    if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return false;
    if (isRespawnInProgress() || isCutsceneOrSwitchActive() ||
        callBool(d4off::IS_ENTITY_DEAD, ped, 0) ||
        callBool(d4off::IS_PED_FATALLY_INJURED, ped)) {
        return false;
    }
    if (!std::isfinite(tx) || !std::isfinite(ty) || !std::isfinite(tz)) return false;

    bool screenFaded = callBool(d4off::IS_SCREEN_FADED_OUT) || callBool(d4off::IS_SCREEN_FADING_OUT);
    bool prevWasFaded = (g_st.tpDidFade || g_st.tpFadeInGuard) && screenFaded;
    if (g_st.tpState != 0) {
        abortSafeTeleport(false);
    }

    int activeVeh = getCurrentDrivenVeh(ped);
    int tgt = activeVeh ? activeVeh : ped;
    ScrVec3 cur = callVec3(d4off::GET_ENTITY_COORDS, tgt, 1);
    float dx = tx - cur.x;
    float dy = ty - cur.y;
    float dz = findGround ? 0.0f : (tz - cur.z);
    float dist2D = std::sqrt(dx * dx + dy * dy);
    float dist = std::sqrt(dx * dx + dy * dy + dz * dz);
    bool isSkyOrWater = (!findGround && (tz >= 900.0f || tz <= -15.0f || (dz > 15.0f && dist2D < 5.0f)));

    // Fast path for short same-cell teleports (e.g. Forward 5m, Teleport Up 50m, nearby Spooner/TP Gun)
    // No fade stall or mid-air freeze; still guarantees collision load + brief post-landing shield.
    if (!findGround && !isIpl && dist2D < 60.0f && std::fabs(dz) < 80.0f && !prevWasFaded) {
        tpPlaceEntity(ped, activeVeh, tx, ty, tz, heading);
        callVoid(d4off::SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION, tgt, 1);
        g_st.tpState = 4;
        g_st.tpTargetEnt = tgt;
        g_st.tpTargetPed = ped;
        g_st.tpX = tx;
        g_st.tpY = ty;
        g_st.tpZ = tz;
        g_st.tpIsSkyOrWater = isSkyOrWater;
        g_st.tpLandedOnWater = false;
        g_st.tpWasFrozen = g_st.freezePlayerOn || g_st.noClipOn;
        g_st.tpShieldFrames = 18;
        g_st.tpShieldFreezeFrames = 0;
        g_st.tpStartMs = gpNowMs();
        refreshContinuousFlag();
        return true;
    }

    g_st.tpTargetEnt = tgt;
    g_st.tpTargetPed = ped;
    g_st.tpX = tx;
    g_st.tpY = ty;
    g_st.tpZ = tz;
    g_st.tpHeading = heading;
    g_st.tpFindGround = findGround;
    g_st.tpIsIpl = isIpl;
    g_st.tpIsSkyOrWater = isSkyOrWater;
    g_st.tpWasFrozen = g_st.freezePlayerOn || g_st.noClipOn;
    g_st.tpGroundResolved = !findGround;
    g_st.tpLandedOnWater = false;
    g_st.tpWaitInteriorId = 0;
    g_st.tpPinnedInterior = 0;
    g_st.tpStartMs = gpNowMs();
    g_st.tpStageMs = g_st.tpStartMs;
    g_st.tpLastTickMs = g_st.tpStartMs;
    g_st.tpMaxWaitMs = isIpl ? 5500 : 4000;
    g_st.tpWaitingUnpause = false;
    g_st.tpFadeInGuard = false;
    g_st.tpFadeInRetryFrames = 0;

    bool pausedNow = callBool(d4off::IS_PAUSE_MENU_ACTIVE);
    bool wantFade = (!isAnyFreeCamActive() && g_st.cutState == 0 && (dist >= 120.0f || isIpl || findGround));
    if (prevWasFaded) {
        g_st.tpDidFade = true;
        if (pausedNow) {
            g_st.tpState = 1;
            g_st.tpWaitingUnpause = true;
        } else {
            tpBeginStreamPhase(ped, activeVeh);
        }
    } else if (wantFade) {
        if (pausedNow) {
            // Defer DO_SCREEN_FADE_OUT until Pause Menu/Map closes so game fade timer isn't paused
            g_st.tpDidFade = screenFaded;
            g_st.tpWaitingUnpause = true;
            g_st.tpState = 1;
        } else if (!screenFaded) {
            callVoid(d4off::FREEZE_ENTITY_POSITION, tgt, 1);
            callVoid(d4off::SET_ENTITY_VELOCITY, tgt, f2u(0.0f), f2u(0.0f), f2u(0.0f));
            callVoid(d4off::DO_SCREEN_FADE_OUT, 150);
            g_st.tpDidFade = true;
            g_st.tpState = 1;
            g_st.tpStageMs = gpNowMs();
        } else {
            // Screen already faded out with no respawn/cutscene owning it: keep fade ownership so we ALWAYS fade back in
            g_st.tpDidFade = true;
            tpBeginStreamPhase(ped, activeVeh);
        }
    } else {
        g_st.tpDidFade = false;
        tpBeginStreamPhase(ped, activeVeh);
    }
    refreshContinuousFlag();
    return true;
}

static void tickSafeTeleport(int frame, int ped, int veh, int player) {
    if (g_st.tpState == 0) return;

    bool respawnActive = isRespawnInProgress();
    bool sceneActive = isCutsceneOrSwitchActive();
    if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped) || respawnActive || sceneActive ||
        callBool(d4off::IS_PLAYER_DEAD, player) || callBool(d4off::IS_ENTITY_DEAD, ped, 0) ||
        callBool(d4off::IS_PED_FATALLY_INJURED, ped) || callBool(d4off::IS_PLAYER_BEING_ARRESTED, player, 1)) {
        bool takeover = respawnActive || sceneActive;
        bool fadeIn = !respawnActive && (g_st.tpDidFade || !sceneActive);
        abortSafeTeleport(fadeIn, takeover);
        return;
    }

    int activeVeh = (veh && callBool(d4off::DOES_ENTITY_EXIST, veh)) ? veh : getCurrentDrivenVeh(ped);
    int tgt = activeVeh ? activeVeh : ped;
    if (g_st.tpTargetEnt && g_st.tpTargetEnt != tgt && callBool(d4off::DOES_ENTITY_EXIST, g_st.tpTargetEnt)) {
        if (!g_st.freezePlayerOn && !g_st.noClipOn) {
            callVoid(d4off::FREEZE_ENTITY_POSITION, g_st.tpTargetEnt, 0);
        }
    }
    g_st.tpTargetEnt = tgt;
    g_st.tpTargetPed = ped;

    int64_t now = gpNowMs();
    int64_t dt = (g_st.tpLastTickMs > 0 && now > g_st.tpLastTickMs) ? (now - g_st.tpLastTickMs) : 0;
    if (dt > 500) dt = 500;
    g_st.tpLastTickMs = now;

    // Pause-safe guard: while Pause Menu / Map is open, GTA V pauses camInterface fade timer and streaming.
    // Freeze our teleport wall-clock timers until unpaused so timeouts never expire blindly behind the map.
    bool paused = callBool(d4off::IS_PAUSE_MENU_ACTIVE);
    if (paused && (g_st.tpState == 1 || g_st.tpState == 2 || g_st.tpState == 3)) {
        g_st.tpStartMs += dt;
        g_st.tpStageMs += dt;
        return;
    }

    // State 1: Brief smooth fade-out (max 220ms) before scene stream
    if (g_st.tpState == 1) {
        if (g_st.tpWaitingUnpause) {
            g_st.tpWaitingUnpause = false;
            g_st.tpStartMs = now;
            g_st.tpStageMs = now;
            callVoid(d4off::FREEZE_ENTITY_POSITION, tgt, 1);
            callVoid(d4off::SET_ENTITY_VELOCITY, tgt, f2u(0.0f), f2u(0.0f), f2u(0.0f));
            if (callBool(d4off::IS_SCREEN_FADED_OUT) || callBool(d4off::IS_SCREEN_FADING_OUT)) {
                g_st.tpDidFade = true;
                tpBeginStreamPhase(ped, activeVeh);
            } else {
                callVoid(d4off::DO_SCREEN_FADE_OUT, 150);
                g_st.tpDidFade = true;
            }
            return;
        }
        callVoid(d4off::FREEZE_ENTITY_POSITION, tgt, 1);
        callVoid(d4off::SET_ENTITY_VELOCITY, tgt, f2u(0.0f), f2u(0.0f), f2u(0.0f));
        if (callBool(d4off::IS_SCREEN_FADED_OUT) || (now - g_st.tpStageMs) >= 220) {
            tpBeginStreamPhase(ped, activeVeh);
        }
        return;
    }

    // State 2: Non-blocking multi-frame scene, collision, progressive ground-Z & interior streaming
    if (g_st.tpState == 2) {
        callVoid(d4off::FREEZE_ENTITY_POSITION, tgt, 1);
        callVoid(d4off::SET_ENTITY_VELOCITY, tgt, f2u(0.0f), f2u(0.0f), f2u(0.0f));
        callVoid(d4off::SET_ENTITY_LOAD_COLLISION_FLAG, tgt, 1);
        float curZ = g_st.tpGroundResolved ? g_st.tpZ : g_st.tpLoadZ;
        callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(g_st.tpX), f2u(g_st.tpY), f2u(curZ));

        if (g_st.tpFindGround && !g_st.tpGroundResolved) {
            if (++g_st.tpProbeCooldown >= 2) {
                g_st.tpProbeCooldown = 0;
                float gz = 0.0f;
                bool onWater = false;
                if (tpTryResolveGround(g_st.tpX, g_st.tpY, gz, onWater)) {
                    g_st.tpLandedOnWater = onWater;
                    g_st.tpZ = gz + (onWater ? 1.5f : (activeVeh ? 0.65f : 1.0f));
                    g_st.tpGroundResolved = true;
                    tpPlaceEntity(ped, activeVeh, g_st.tpX, g_st.tpY, g_st.tpZ, g_st.tpHeading);
                    callVoid(d4off::SET_HD_AREA, f2u(g_st.tpX), f2u(g_st.tpY), f2u(g_st.tpZ), f2u(30.0f));
                    g_st.tpSetHdArea = true;
                    if (std::fabs(g_st.tpZ - g_st.tpLoadZ) > 90.0f) {
                        if (callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) {
                            callVoid(d4off::NEW_LOAD_SCENE_STOP);
                        }
                        g_st.tpStartedLoadScene = callBool(d4off::NEW_LOAD_SCENE_START_SPHERE,
                                                           f2u(g_st.tpX), f2u(g_st.tpY), f2u(g_st.tpZ),
                                                           f2u(150.0f), 0);
                        g_st.tpLoadZ = g_st.tpZ;
                    }
                } else if ((now - g_st.tpStageMs) >= 450 && g_st.tpProbeIdx < 4) {
                    static constexpr float kBandZ[4] = { 320.0f, 620.0f, 880.0f, 20.0f };
                    float bandZ = kBandZ[g_st.tpProbeIdx++];
                    g_st.tpStageMs = now;
                    tpPlaceEntity(ped, activeVeh, g_st.tpX, g_st.tpY, bandZ, g_st.tpHeading);
                    if (callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) {
                        callVoid(d4off::NEW_LOAD_SCENE_STOP);
                    }
                    g_st.tpStartedLoadScene = callBool(d4off::NEW_LOAD_SCENE_START_SPHERE,
                                                       f2u(g_st.tpX), f2u(g_st.tpY), f2u(bandZ),
                                                       f2u(180.0f), 0);
                    g_st.tpLoadZ = bandZ;
                    callVoid(d4off::SET_HD_AREA, f2u(g_st.tpX), f2u(g_st.tpY), f2u(bandZ), f2u(30.0f));
                    g_st.tpSetHdArea = true;
                } else if (g_st.tpProbeIdx >= 4 && (now - g_st.tpStageMs) >= 350) {
                    float wz = 0.0f;
                    if (callBool(d4off::GET_WATER_HEIGHT, f2u(g_st.tpX), f2u(g_st.tpY), f2u(200.0f), ptrArg(&wz))) {
                        g_st.tpZ = wz + 1.5f;
                        g_st.tpLandedOnWater = true;
                        g_st.tpGroundResolved = true;
                        tpPlaceEntity(ped, activeVeh, g_st.tpX, g_st.tpY, g_st.tpZ, g_st.tpHeading);
                        callVoid(d4off::SET_HD_AREA, f2u(g_st.tpX), f2u(g_st.tpY), f2u(g_st.tpZ), f2u(30.0f));
                        g_st.tpSetHdArea = true;
                    }
                }
            }
        }

        int64_t totalElapsed = now - g_st.tpStartMs;
        bool minMet = (totalElapsed >= 250);
        bool sceneReady = (!g_st.tpStartedLoadScene || !callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE) ||
                           callBool(d4off::IS_NEW_LOAD_SCENE_LOADED));
        if (g_st.tpGroundResolved && !g_st.tpIsSkyOrWater && !g_st.tpLandedOnWater &&
            g_st.tpWaitInteriorId == 0 && (((frame & 3) == 0) || (minMet && sceneReady))) {
            int intr = callInt(d4off::GET_INTERIOR_AT_COORDS, f2u(g_st.tpX), f2u(g_st.tpY), f2u(g_st.tpZ));
            if (!intr || !callBool(d4off::IS_VALID_INTERIOR, intr)) {
                intr = callInt(d4off::GET_INTERIOR_AT_COORDS, f2u(g_st.tpX), f2u(g_st.tpY), f2u(g_st.tpZ + 1.0f));
            }
            if (intr && callBool(d4off::IS_VALID_INTERIOR, intr)) {
                callVoid(d4off::CAP_INTERIOR, intr, 0);
                callVoid(d4off::PIN_INTERIOR_IN_MEMORY, intr);
                callVoid(d4off::REFRESH_INTERIOR, intr);
                g_st.tpWaitInteriorId = intr;
                g_st.tpPinnedInterior = intr;
            }
        }

        bool colReady = (g_st.tpIsSkyOrWater || g_st.tpLandedOnWater ||
                         callBool(d4off::HAS_COLLISION_LOADED_AROUND_ENTITY, tgt));
        bool intReady = (g_st.tpWaitInteriorId == 0 ||
                         !callBool(d4off::IS_VALID_INTERIOR, g_st.tpWaitInteriorId) ||
                         callBool(d4off::IS_INTERIOR_READY, g_st.tpWaitInteriorId));
        bool timedOut = (totalElapsed >= g_st.tpMaxWaitMs);

        if ((minMet && g_st.tpGroundResolved && sceneReady && colReady && intReady) || timedOut) {
            if (g_st.tpFindGround && !g_st.tpGroundResolved) {
                float wz = 0.0f;
                if (callBool(d4off::GET_WATER_HEIGHT, f2u(g_st.tpX), f2u(g_st.tpY), f2u(200.0f), ptrArg(&wz))) {
                    g_st.tpZ = wz + 1.5f;
                    g_st.tpLandedOnWater = true;
                } else {
                    g_st.tpZ = 50.0f;
                }
                g_st.tpGroundResolved = true;
            }
            tpPlaceEntity(ped, activeVeh, g_st.tpX, g_st.tpY, g_st.tpZ, g_st.tpHeading);
            callVoid(d4off::SET_HD_AREA, f2u(g_st.tpX), f2u(g_st.tpY), f2u(g_st.tpZ), f2u(30.0f));
            g_st.tpSetHdArea = true;
            g_st.tpState = 3;
            g_st.tpSettleFrames = timedOut ? 4 : 10;
            g_st.tpStageMs = now;
            LOGI("SafeTP ready (timedOut=%d scene=%d col=%d intr=%d elapsed=%lldms) -> (%.1f, %.1f, %.1f)",
                 timedOut ? 1 : 0, sceneReady ? 1 : 0, colReady ? 1 : 0, intReady ? 1 : 0,
                 static_cast<long long>(totalElapsed), g_st.tpX, g_st.tpY, g_st.tpZ);
        }
        return;
    }

    // State 3: Brief HD texture / Vulkan upload settle behind fade before revealing
    if (g_st.tpState == 3) {
        callVoid(d4off::FREEZE_ENTITY_POSITION, tgt, 1);
        callVoid(d4off::SET_ENTITY_VELOCITY, tgt, f2u(0.0f), f2u(0.0f), f2u(0.0f));
        callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(g_st.tpX), f2u(g_st.tpY), f2u(g_st.tpZ));
        if (--g_st.tpSettleFrames <= 0) {
            if (g_st.tpStartedLoadScene && callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) {
                callVoid(d4off::NEW_LOAD_SCENE_STOP);
            }
            g_st.tpStartedLoadScene = false;
            if (g_st.tpSetHdArea) {
                callVoid(d4off::CLEAR_HD_AREA);
                g_st.tpSetHdArea = false;
            }
            if (!isAnyFreeCamActive() && g_st.cutState == 0) {
                callVoid(d4off::CLEAR_FOCUS);
            }
            if (activeVeh && g_st.tpFindGround && !g_st.tpIsIpl && !g_st.tpIsSkyOrWater &&
                !g_st.tpLandedOnWater && g_st.tpWaitInteriorId == 0) {
                uint32_t vm = callU32(d4off::GET_ENTITY_MODEL, activeVeh);
                if (!callBool(d4off::IS_THIS_MODEL_A_BOAT, vm) &&
                    !callBool(d4off::IS_THIS_MODEL_A_HELI, vm) &&
                    !callBool(d4off::IS_THIS_MODEL_A_PLANE, vm)) {
                    callVoid(d4off::SET_VEHICLE_ON_GROUND_PROPERLY, activeVeh, f2u(2.0f));
                }
            }
            if (!g_st.freezePlayerOn && !g_st.noClipOn) {
                callVoid(d4off::FREEZE_ENTITY_POSITION, tgt, 0);
                callVoid(d4off::SET_ENTITY_VELOCITY, tgt, f2u(0.0f), f2u(0.0f), f2u(0.0f));
            }
            callVoid(d4off::SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION, tgt, 1);
            if (g_st.tpDidFade) {
                callVoid(d4off::DO_SCREEN_FADE_IN, 250);
                g_st.tpDidFade = false;
                g_st.tpFadeInGuard = true;
                g_st.tpFadeInRetryFrames = 0;
            }
            g_st.tpState = 4;
            g_st.tpShieldFrames = 45;
            g_st.tpShieldFreezeFrames = 0;
        }
        return;
    }

    // State 4: Lightweight 45-frame post-landing collision safety shield + guaranteed fade-in watchdog
    if (g_st.tpState == 4) {
        if (paused && g_st.tpFadeInGuard) return;
        if (g_st.tpFadeInGuard) {
            if (callBool(d4off::IS_SCREEN_FADED_IN)) {
                g_st.tpFadeInGuard = false;
                g_st.tpFadeInRetryFrames = 0;
            } else if (!callBool(d4off::IS_SCREEN_FADING_IN)) {
                if (++g_st.tpFadeInRetryFrames >= 8) {
                    g_st.tpFadeInRetryFrames = 0;
                    callVoid(d4off::DO_SCREEN_FADE_IN, 250);
                }
            } else {
                g_st.tpFadeInRetryFrames = 0;
            }
        }
        if (!g_st.tpIsSkyOrWater && !g_st.tpLandedOnWater && !g_st.freezePlayerOn && !g_st.noClipOn) {
            if (!callBool(d4off::HAS_COLLISION_LOADED_AROUND_ENTITY, tgt)) {
                ScrVec3 cur = callVec3(d4off::GET_ENTITY_COORDS, tgt, 1);
                callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(cur.x), f2u(cur.y), f2u(cur.z));
                if (g_st.tpShieldFreezeFrames < 35) {
                    callVoid(d4off::FREEZE_ENTITY_POSITION, tgt, 1);
                    callVoid(d4off::SET_ENTITY_VELOCITY, tgt, f2u(0.0f), f2u(0.0f), f2u(0.0f));
                    ++g_st.tpShieldFreezeFrames;
                } else {
                    callVoid(d4off::FREEZE_ENTITY_POSITION, tgt, 0);
                }
            } else if (g_st.tpShieldFreezeFrames > 0) {
                callVoid(d4off::FREEZE_ENTITY_POSITION, tgt, 0);
                g_st.tpShieldFreezeFrames = 0;
            }
        }
        if (--g_st.tpShieldFrames <= 0) {
            if (g_st.tpFadeInGuard) {
                if (!callBool(d4off::IS_SCREEN_FADED_IN) && !callBool(d4off::IS_SCREEN_FADING_IN)) {
                    callVoid(d4off::DO_SCREEN_FADE_IN, 250);
                }
                g_st.tpFadeInGuard = false;
                g_st.tpFadeInRetryFrames = 0;
            }
            if (g_st.tpShieldFreezeFrames > 0 && !g_st.freezePlayerOn && !g_st.noClipOn) {
                callVoid(d4off::FREEZE_ENTITY_POSITION, tgt, 0);
            }
            if (g_st.tpPinnedInterior != 0 && callBool(d4off::IS_VALID_INTERIOR, g_st.tpPinnedInterior)) {
                callVoid(d4off::UNPIN_INTERIOR, g_st.tpPinnedInterior);
            }
            g_st.tpPinnedInterior = 0;
            g_st.tpWaitInteriorId = 0;
            g_st.tpShieldFreezeFrames = 0;
            g_st.tpTargetEnt = 0;
            g_st.tpTargetPed = 0;
            g_st.tpState = 0;
            g_st.tpLastTickMs = 0;
            refreshContinuousFlag();
        }
    }
}

// ============================================================================
// Persistent Personal Vehicle Engine (PV Options: Remember / TP Into / Bring)
// Full property serialization to disk (atomic .tmp + fsync + rename + FNV-1a).
// Survives character switches, world streaming purges, and full game restarts.
// ============================================================================

static std::string getPvFilePath() {
    if (!g_st.pvDirPath.empty()) {
        std::string d = g_st.pvDirPath;
        while (d.size() > 1 && d.back() == '/') d.pop_back();
        return d + "/d4t_saved_pv.dat";
    }
    return std::string("/data/user/0/") + getAppPackageName() + "/files/d4t_saved_pv.dat";
}

static void ensurePvLoaded() {
    if (g_st.pvLoadedOnce) return;
    g_st.pvLoadedOnce = true;
    d4persist::SavedPersonalVehicleV1 loaded{};
    if (d4persist::pvLoadValidated(getPvFilePath(), loaded)) {
        g_st.pvRec = loaded;
        g_st.pvHasSaved = true;
        LOGI("PV: loaded persistent vehicle model=0x%08x plate='%s' hasPos=%d",
             loaded.modelHash, loaded.plateText, loaded.hasPos ? 1 : 0);
    } else {
        g_st.pvHasSaved = false;
    }
}

// Coalescing background I/O worker: pvSaveAtomic (open/write/fsync/close/rename) never blocks the
// :game main script thread. Latest snapshot wins; binary format is unchanged (pvSaveAtomic).
struct PvSaveWorker {
    std::mutex mu;
    std::condition_variable cv;
    bool pending = false;
    bool threadStarted = false;
    bool threadFailed = false;
    d4persist::SavedPersonalVehicleV1 rec{};
    std::string path;
};
static PvSaveWorker* g_pvSaveWorker = new PvSaveWorker();  // intentionally leaked (outlives detached thread)

static void* pvSaveWorkerThread(void*) {
    PvSaveWorker* w = g_pvSaveWorker;
    for (;;) {
        d4persist::SavedPersonalVehicleV1 local{};
        std::string localPath;
        {
            std::unique_lock<std::mutex> lk(w->mu);
            w->cv.wait(lk, [w]() { return w->pending; });
            local = w->rec;
            localPath = w->path;
            w->pending = false;
        }
        if (!d4persist::pvSaveAtomic(localPath, local)) {
            LOGE("PV: failed to persist vehicle to %s", localPath.c_str());
        }
    }
    return nullptr;
}

static bool savePvRecordToDisk() {
    if (!g_st.pvHasSaved || g_st.pvRec.modelHash == 0U) return false;
    d4persist::pvFinalize(g_st.pvRec);
    std::string path = getPvFilePath();
    PvSaveWorker* w = g_pvSaveWorker;
    {
        std::lock_guard<std::mutex> lk(w->mu);
        if (!w->threadStarted && !w->threadFailed) {
            pthread_t th;
            if (pthread_create(&th, nullptr, pvSaveWorkerThread, nullptr) == 0) {
                pthread_detach(th);
                w->threadStarted = true;
            } else {
                w->threadFailed = true;
            }
        }
        if (w->threadStarted) {
            w->rec = g_st.pvRec;
            w->path = std::move(path);
            w->pending = true;
            w->cv.notify_one();
            return true;
        }
    }
    // Fallback: worker thread unavailable -> synchronous save
    bool ok = d4persist::pvSaveAtomic(path, g_st.pvRec);
    if (!ok) {
        LOGE("PV: failed to persist vehicle to %s", path.c_str());
    }
    return ok;
}

static int resolveLivePvHandle() {
    int h = g_st.pvLiveHandle;
    if (h == 0) return 0;
    bool exists  = callBool(d4off::DOES_ENTITY_EXIST, h);
    bool isVeh   = exists && callBool(d4off::IS_ENTITY_A_VEHICLE, h);
    bool modelOk = isVeh && (!g_st.pvHasSaved || callU32(d4off::GET_ENTITY_MODEL, h) == g_st.pvRec.modelHash);
    if (!modelOk ||
        callBool(d4off::IS_ENTITY_DEAD, h, 0) ||
        !callBool(d4off::IS_VEHICLE_DRIVEABLE, h, 0)) {
        if (modelOk) {
            int32_t oldH = h;
            callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, oldH, 0, 1);
            callVoid(d4off::SET_VEHICLE_AS_NO_LONGER_NEEDED, ptrArg(&oldH));
        }
        g_st.pvLiveHandle = 0;
        g_st.pvWasInLiveVeh = false;
        refreshContinuousFlag();
        return 0;
    }
    return h;
}

static void cancelPendingPvAction() {
    if (g_st.pvPendingAction != 0 && g_st.pvHasSaved && g_st.pvRec.modelHash != 0U) {
        callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.pvRec.modelHash);
    }
    g_st.pvPendingAction = 0;
    g_st.pvPendingTicks = 0;
    g_st.pvPendingWaitTp = false;
    g_st.pvPendingSeatAfterTp = false;
    refreshContinuousFlag();
}

// Rainbow is temporary. Snapshot each car once, including partial side masks.
static int readNeonMask(int veh) {
    int mask=0;
    for (int i=0;i<4;++i)
        if (callBool(d4off::GET_VEHICLE_NEON_ENABLED,veh,i)) mask|=1<<i;
    return mask;
}
static void writeNeonMask(int veh,int mask) {
    for (int i=0;i<4;++i) callVoid(d4off::SET_VEHICLE_NEON_ENABLED,veh,i,(mask>>i)&1);
}
static bool applyNeonMask(int veh,int mask) {
    writeNeonMask(veh,mask);
    if (readNeonMask(veh)==mask) return true;
    if (!mask) return false;
    // Some stock vehicles do not have a mod kit initialized yet.
    callVoid(d4off::SET_VEHICLE_MOD_KIT,veh,0);
    writeNeonMask(veh,mask);
    return readNeonMask(veh)==mask;
}
static void restoreNeon() {
    int veh=g_st.neonVehicle;
    if (veh && g_st.neonSupported && callBool(d4off::DOES_ENTITY_EXIST,veh) &&
        callBool(d4off::IS_ENTITY_A_VEHICLE,veh) &&
        callU32(d4off::GET_ENTITY_MODEL,veh)==g_st.neonModel) {
        callVoid(d4off::SET_VEHICLE_NEON_COLOUR,veh,g_st.neonR,g_st.neonG,g_st.neonB);
        writeNeonMask(veh,g_st.neonMask);
    }
    g_st.neonVehicle=0;
    g_st.neonSupported=false;
}
static void tickRainbowNeon(int veh,int frame) {
    const bool changed=veh!=g_st.neonVehicle;
    if (changed) {
        restoreNeon();
        if (!veh || !callBool(d4off::DOES_ENTITY_EXIST,veh) ||
            !callBool(d4off::IS_ENTITY_A_VEHICLE,veh)) return;
        g_st.neonModel=callU32(d4off::GET_ENTITY_MODEL,veh);
        if (!g_st.neonModel) return;
        g_st.neonVehicle=veh;
        g_st.neonMask=readNeonMask(veh);
        int32_t r=0,g=0,b=0;
        callVoid(d4off::GET_VEHICLE_NEON_COLOUR,veh,ptrArg(&r),ptrArg(&g),ptrArg(&b));
        g_st.neonR=std::clamp(r,0,255);
        g_st.neonG=std::clamp(g,0,255);
        g_st.neonB=std::clamp(b,0,255);
        g_st.neonSupported=applyNeonMask(veh,15);
        if (!g_st.neonSupported) writeNeonMask(veh,g_st.neonMask);
    }
    if (!veh || !g_st.neonSupported || (!changed && frame%3)) return;
    g_st.neonHueTick = (g_st.neonHueTick + 6) % 360;
    float h = static_cast<float>(g_st.neonHueTick) / 60.0f;
    int hi = static_cast<int>(h) % 6;
    float f = h - static_cast<float>(static_cast<int>(h));
    int q = static_cast<int>((1.0f - f) * 255.0f);
    int t = static_cast<int>(f * 255.0f);
    int r = 0, g = 0, b = 0;
    switch (hi) {
        case 0: r = 255; g = t;   b = 0;   break;
        case 1: r = q;   g = 255; b = 0;   break;
        case 2: r = 0;   g = 255; b = t;   break;
        case 3: r = 0;   g = q;   b = 255; break;
        case 4: r = t;   g = 0;   b = 255; break;
        default:r = 255; g = 0;   b = q;   break;
    }
    callVoid(d4off::SET_VEHICLE_NEON_COLOUR, veh, r, g, b);
}

static bool capturePersonalVehicle(int veh, d4persist::SavedPersonalVehicleV1& out) {
    if (!veh || !callBool(d4off::DOES_ENTITY_EXIST, veh) || !callBool(d4off::IS_ENTITY_A_VEHICLE, veh)) {
        return false;
    }
    uint32_t mh = callU32(d4off::GET_ENTITY_MODEL, veh);
    if (mh == 0U) return false;

    d4persist::pvInitDefaults(out);
    out.modelHash = mh;

    ScrVec3 pos = callVec3(d4off::GET_ENTITY_COORDS, veh, 1);
    float hdg = callFloat(d4off::GET_ENTITY_HEADING, veh);
    if (std::isfinite(pos.x) && std::isfinite(pos.y) && std::isfinite(pos.z) && std::isfinite(hdg)) {
        out.posX = pos.x;
        out.posY = pos.y;
        out.posZ = pos.z;
        out.heading = hdg;
        out.hasPos = 1;
    }

    int32_t pri = 0, sec = 0, pearl = 0, whl = 0;
    callVoid(d4off::GET_VEHICLE_COLOURS, veh, ptrArg(&pri), ptrArg(&sec));
    callVoid(d4off::GET_VEHICLE_EXTRA_COLOURS, veh, ptrArg(&pearl), ptrArg(&whl));
    out.primaryColor = pri;
    out.secondaryColor = sec;
    out.pearlColor = pearl;
    out.wheelColor = whl;

    if (callBool(d4off::GET_IS_VEHICLE_PRIMARY_COLOUR_CUSTOM, veh)) {
        int32_t r = 0, g = 0, b = 0;
        callVoid(d4off::GET_VEHICLE_CUSTOM_PRIMARY_COLOUR, veh, ptrArg(&r), ptrArg(&g), ptrArg(&b));
        out.hasCustomPrimary = 1;
        out.customPriR = static_cast<uint8_t>(std::clamp(r, 0, 255));
        out.customPriG = static_cast<uint8_t>(std::clamp(g, 0, 255));
        out.customPriB = static_cast<uint8_t>(std::clamp(b, 0, 255));
    }
    if (callBool(d4off::GET_IS_VEHICLE_SECONDARY_COLOUR_CUSTOM, veh)) {
        int32_t r = 0, g = 0, b = 0;
        callVoid(d4off::GET_VEHICLE_CUSTOM_SECONDARY_COLOUR, veh, ptrArg(&r), ptrArg(&g), ptrArg(&b));
        out.hasCustomSecondary = 1;
        out.customSecR = static_cast<uint8_t>(std::clamp(r, 0, 255));
        out.customSecG = static_cast<uint8_t>(std::clamp(g, 0, 255));
        out.customSecB = static_cast<uint8_t>(std::clamp(b, 0, 255));
    }

    int32_t mc1Type = -1, mc1Col = -1, mc1Prl = -1;
    callVoid(d4off::GET_VEHICLE_MOD_COLOR_1, veh, ptrArg(&mc1Type), ptrArg(&mc1Col), ptrArg(&mc1Prl));
    if (mc1Type >= 0 && mc1Type <= 6 && mc1Col >= 0) {
        out.hasModColor1 = 1;
        out.modColor1PaintType = mc1Type;
        out.modColor1Color = mc1Col;
        out.modColor1Pearl = mc1Prl;
    }
    int32_t mc2Type = -1, mc2Col = -1;
    callVoid(d4off::GET_VEHICLE_MOD_COLOR_2, veh, ptrArg(&mc2Type), ptrArg(&mc2Col));
    if (mc2Type >= 0 && mc2Type <= 6 && mc2Col >= 0) {
        out.hasModColor2 = 1;
        out.modColor2PaintType = mc2Type;
        out.modColor2Color = mc2Col;
    }

    int32_t ext5 = -1, ext6 = -1;
    callVoid(d4off::GET_VEHICLE_EXTRA_COLOUR_5, veh, ptrArg(&ext5));
    callVoid(d4off::GET_VEHICLE_EXTRA_COLOUR_6, veh, ptrArg(&ext6));
    out.interiorColor = (ext5 >= 0 && ext5 <= 255) ? ext5 : -1;
    out.dashboardColor = (ext6 >= 0 && ext6 <= 255) ? ext6 : -1;

    out.wheelType = callInt(d4off::GET_VEHICLE_WHEEL_TYPE, veh);
    out.windowTint = callInt(d4off::GET_VEHICLE_WINDOW_TINT, veh);
    out.livery = callInt(d4off::GET_VEHICLE_LIVERY, veh);
    out.livery2 = callInt(d4off::GET_VEHICLE_LIVERY2, veh);
    out.plateIndex = callInt(d4off::GET_VEHICLE_NUMBER_PLATE_TEXT_INDEX, veh);
    const char* ptxt = reinterpret_cast<const char*>(callPtr(d4off::GET_VEHICLE_NUMBER_PLATE_TEXT, veh));
    if (isValidUserPtr(reinterpret_cast<uintptr_t>(ptxt))) {
        d4persist::pvSanitizePlate(out.plateText, ptxt);
    }

    uint8_t nMask = 0;
    for (int i = 0; i < 4; ++i) {
        if (callBool(d4off::GET_VEHICLE_NEON_ENABLED, veh, i)) nMask |= static_cast<uint8_t>(1U << i);
    }
    out.neonMask = nMask;
    int32_t nr = 0, ng = 0, nb = 0;
    callVoid(d4off::GET_VEHICLE_NEON_COLOUR, veh, ptrArg(&nr), ptrArg(&ng), ptrArg(&nb));
    out.neonR = static_cast<uint8_t>(std::clamp(nr, 0, 255));
    out.neonG = static_cast<uint8_t>(std::clamp(ng, 0, 255));
    out.neonB = static_cast<uint8_t>(std::clamp(nb, 0, 255));
    if (g_st.neonSupported && veh==g_st.neonVehicle && mh==g_st.neonModel) {
        out.neonMask=g_st.neonMask;
        out.neonR=g_st.neonR;
        out.neonG=g_st.neonG;
        out.neonB=g_st.neonB;
    }

    int32_t tr = 0, tg = 0, tb = 0;
    callVoid(d4off::GET_VEHICLE_TYRE_SMOKE_COLOR, veh, ptrArg(&tr), ptrArg(&tg), ptrArg(&tb));
    out.tyreSmokeR = static_cast<uint8_t>(std::clamp(tr, 0, 255));
    out.tyreSmokeG = static_cast<uint8_t>(std::clamp(tg, 0, 255));
    out.tyreSmokeB = static_cast<uint8_t>(std::clamp(tb, 0, 255));

    int32_t xc = callInt(d4off::GET_VEHICLE_XENON_LIGHT_COLOR_INDEX, veh);
    out.xenonColor = (xc >= 0 && xc < 255) ? static_cast<uint8_t>(xc) : 255U;
    out.tyresCanBurst = callBool(d4off::GET_VEHICLE_TYRES_CAN_BURST, veh) ? 1U : 0U;
    out.driftTyres = callBool(d4off::GET_DRIFT_TYRES_SET, veh) ? 1U : 0U;
    int32_t dls = callInt(d4off::GET_VEHICLE_DOOR_LOCK_STATUS, veh);
    out.doorLockStatus = static_cast<uint8_t>(std::clamp(dls, 0, 10));

    uint8_t tMask = 0;
    for (int slot = 17; slot <= 22; ++slot) {
        if (callBool(d4off::IS_TOGGLE_MOD_ON, veh, slot)) {
            tMask |= static_cast<uint8_t>(1U << (slot - 17));
        }
    }
    out.toggleModMask = tMask;

    out.dirtLevel = callFloat(d4off::GET_VEHICLE_DIRT_LEVEL, veh);
    out.envEffScale = callFloat(d4off::GET_VEHICLE_ENVEFF_SCALE, veh);

    for (int s = 0; s < d4persist::PV_MOD_SLOTS; ++s) {
        if (s >= 17 && s <= 22) {
            out.mods[s] = -1;
            out.modVars[s] = 0;
            continue;
        }
        int32_t mv = callInt(d4off::GET_VEHICLE_MOD, veh, s);
        out.mods[s] = (mv >= 0 && mv <= 32767) ? static_cast<int16_t>(mv) : -1;
        out.modVars[s] = (mv >= 0 && callBool(d4off::GET_VEHICLE_MOD_VARIATION, veh, s)) ? 1U : 0U;
    }

    uint16_t exPres = 0, exOn = 0;
    for (int e = 0; e <= 14; ++e) {
        if (callBool(d4off::DOES_EXTRA_EXIST, veh, e)) {
            exPres |= static_cast<uint16_t>(1U << e);
            if (callBool(d4off::IS_VEHICLE_EXTRA_TURNED_ON, veh, e)) {
                exOn |= static_cast<uint16_t>(1U << e);
            }
        }
    }
    out.extraPresentMask = exPres;
    out.extraOnMask = exOn;

    d4persist::pvFinalize(out);
    return true;
}

static void applyPersonalVehicleProps(int veh, const d4persist::SavedPersonalVehicleV1& rec) {
    if (!veh || !callBool(d4off::DOES_ENTITY_EXIST, veh) || !callBool(d4off::IS_ENTITY_A_VEHICLE, veh)) return;

    callVoid(d4off::SET_VEHICLE_MOD_KIT, veh, 0);
    if (rec.wheelType >= 0) {
        callVoid(d4off::SET_VEHICLE_WHEEL_TYPE, veh, rec.wheelType);
    }

    for (int slot = 17; slot <= 22; ++slot) {
        int on = ((rec.toggleModMask >> (slot - 17)) & 1U) ? 1 : 0;
        callVoid(d4off::TOGGLE_VEHICLE_MOD, veh, slot, on);
    }

    for (int s = 0; s < d4persist::PV_MOD_SLOTS; ++s) {
        if (s >= 17 && s <= 22) continue;
        if (rec.mods[s] >= 0) {
            int32_t cnt = callInt(d4off::GET_NUM_VEHICLE_MODS, veh, s);
            if (cnt > 0 && rec.mods[s] < cnt) {
                callVoid(d4off::SET_VEHICLE_MOD, veh, s, static_cast<int32_t>(rec.mods[s]), rec.modVars[s] ? 1 : 0);
            }
        }
    }

    // Verified paint order: mod colors first -> palette colors -> extra colors -> custom RGB overrides
    if (rec.hasModColor1 && rec.modColor1PaintType >= 0 && rec.modColor1PaintType <= 6 && rec.modColor1Color >= 0) {
        callVoid(d4off::SET_VEHICLE_MOD_COLOR_1, veh, rec.modColor1PaintType, rec.modColor1Color, rec.modColor1Pearl);
    }
    if (rec.hasModColor2 && rec.modColor2PaintType >= 0 && rec.modColor2PaintType <= 6 && rec.modColor2Color >= 0) {
        callVoid(d4off::SET_VEHICLE_MOD_COLOR_2, veh, rec.modColor2PaintType, rec.modColor2Color);
    }
    callVoid(d4off::SET_VEHICLE_COLOURS, veh, rec.primaryColor, rec.secondaryColor);
    callVoid(d4off::SET_VEHICLE_EXTRA_COLOURS, veh, rec.pearlColor, rec.wheelColor);

    if (rec.hasCustomPrimary) {
        callVoid(d4off::SET_VEHICLE_CUSTOM_PRIMARY_COLOUR, veh, rec.customPriR, rec.customPriG, rec.customPriB);
    } else {
        callVoid(d4off::CLEAR_VEHICLE_CUSTOM_PRIMARY_COLOUR, veh);
    }
    if (rec.hasCustomSecondary) {
        callVoid(d4off::SET_VEHICLE_CUSTOM_SECONDARY_COLOUR, veh, rec.customSecR, rec.customSecG, rec.customSecB);
    } else {
        callVoid(d4off::CLEAR_VEHICLE_CUSTOM_SECONDARY_COLOUR, veh);
    }

    if (rec.interiorColor >= 0 && rec.interiorColor <= 255) {
        callVoid(d4off::SET_VEHICLE_EXTRA_COLOUR_5, veh, rec.interiorColor);
    }
    if (rec.dashboardColor >= 0 && rec.dashboardColor <= 255) {
        callVoid(d4off::SET_VEHICLE_EXTRA_COLOUR_6, veh, rec.dashboardColor);
    }

    if (rec.windowTint >= 0) callVoid(d4off::SET_VEHICLE_WINDOW_TINT, veh, rec.windowTint);
    if (rec.livery >= 0) callVoid(d4off::SET_VEHICLE_LIVERY, veh, rec.livery);
    if (rec.livery2 >= 0) callVoid(d4off::SET_VEHICLE_LIVERY2, veh, rec.livery2);

    if (rec.plateText[0] != '\0') {
        callVoid(d4off::SET_VEHICLE_NUMBER_PLATE_TEXT, veh, ptrArg(rec.plateText));
    }
    if (rec.plateIndex >= 0) {
        callVoid(d4off::SET_VEHICLE_NUMBER_PLATE_TEXT_INDEX, veh, rec.plateIndex);
    }

    for (int i = 0; i < 4; ++i) {
        callVoid(d4off::SET_VEHICLE_NEON_ENABLED, veh, i, ((rec.neonMask >> i) & 1U) ? 1 : 0);
    }
    callVoid(d4off::SET_VEHICLE_NEON_COLOUR, veh, rec.neonR, rec.neonG, rec.neonB);
    if (veh==g_st.neonVehicle) {
        // Re-snapshot the newly restored garage preset on the next tick.
        g_st.neonVehicle=0;
        g_st.neonSupported=false;
    }
    callVoid(d4off::SET_VEHICLE_TYRE_SMOKE_COLOR, veh, rec.tyreSmokeR, rec.tyreSmokeG, rec.tyreSmokeB);
    callVoid(d4off::SET_VEHICLE_XENON_LIGHT_COLOR_INDEX, veh, static_cast<int32_t>(rec.xenonColor));
    callVoid(d4off::SET_VEHICLE_TYRES_CAN_BURST, veh, rec.tyresCanBurst ? 1 : 0);
    callVoid(d4off::SET_DRIFT_TYRES, veh, rec.driftTyres ? 1 : 0);
    callVoid(d4off::SET_VEHICLE_DIRT_LEVEL, veh, f2u(rec.dirtLevel));
    callVoid(d4off::SET_VEHICLE_ENVEFF_SCALE, veh, f2u(rec.envEffScale));

    // Verified GTA V polarity: SET_VEHICLE_EXTRA(veh, extraId, disable): 0 = ON, 1 = OFF
    for (int e = 0; e <= 14; ++e) {
        if (((rec.extraPresentMask >> e) & 1U) && callBool(d4off::DOES_EXTRA_EXIST, veh, e)) {
            int disable = ((rec.extraOnMask >> e) & 1U) ? 0 : 1;
            callVoid(d4off::SET_VEHICLE_EXTRA, veh, e, disable);
        }
    }

    if (callBool(d4off::DECOR_IS_REGISTERED_AS_TYPE, ptrArg("MPBitset"), 3)) {
        callVoid(d4off::DECOR_SET_INT, veh, ptrArg("MPBitset"), 0);
    }
    callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, veh, 1, 1);
    callVoid(d4off::SET_VEHICLE_HAS_BEEN_OWNED_BY_PLAYER, veh, 1);
    callVoid(d4off::SET_VEHICLE_NEEDS_TO_BE_HOTWIRED, veh, 0);
    callVoid(d4off::SET_VEHICLE_IS_STOLEN, veh, 0);
    callVoid(d4off::SET_VEHICLE_DOORS_LOCKED, veh, 1);
}

static void computePvBringSpot(int ped, uint32_t modelHash, ScrVec3& outPos, float& outHdg) {
    int curVeh = getCurrentDrivenVeh(ped);
    int refEnt = curVeh ? curVeh : ped;
    outHdg = callFloat(d4off::GET_ENTITY_HEADING, refEnt);
    float forwardDist = 5.5f;
    if (curVeh) {
        ScrVec3 oldMn{}, oldMx{}, newMn{}, newMx{};
        callVoid(d4off::GET_MODEL_DIMENSIONS, callU32(d4off::GET_ENTITY_MODEL, curVeh), ptrArg(&oldMn), ptrArg(&oldMx));
        callVoid(d4off::GET_MODEL_DIMENSIONS, modelHash, ptrArg(&newMn), ptrArg(&newMx));
        forwardDist = std::max(5.5f, (oldMx.y - oldMn.y) * 0.5f + (newMx.y - newMn.y) * 0.5f + 1.8f);
    } else {
        ScrVec3 newMn{}, newMx{};
        callVoid(d4off::GET_MODEL_DIMENSIONS, modelHash, ptrArg(&newMn), ptrArg(&newMx));
        forwardDist = std::max(4.8f, (newMx.y - newMn.y) * 0.5f + 2.5f);
    }
    outPos = callVec3(d4off::GET_OFFSET_FROM_ENTITY_IN_WORLD_COORDS, refEnt, f2u(0.0f), f2u(forwardDist), f2u(0.35f));
    float gz = outPos.z;
    if (callBool(d4off::GET_GROUND_Z_FOR_3D_COORD, f2u(outPos.x), f2u(outPos.y), f2u(outPos.z + 2.0f), ptrArg(&gz), 0, 0)) {
        if (std::fabs(gz - outPos.z) < 5.0f) {
            outPos.z = std::max(outPos.z, gz + 0.35f);
        }
    }
}

static int spawnAndRestorePv(int ped, const ScrVec3& pos, float hdg, bool seatDriver) {
    if (!g_st.pvHasSaved || g_st.pvRec.modelHash == 0U) return 0;
    callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(pos.x), f2u(pos.y), f2u(pos.z));
    int v = callInt(d4off::CREATE_VEHICLE, g_st.pvRec.modelHash,
                    f2u(pos.x), f2u(pos.y), f2u(pos.z), f2u(hdg), 0, 0, 0);
    if (!v || !callBool(d4off::DOES_ENTITY_EXIST, v)) return 0;

    applyPersonalVehicleProps(v, g_st.pvRec);
    callVoid(d4off::SET_ENTITY_HEADING, v, f2u(hdg));
    callVoid(d4off::SET_ENTITY_VELOCITY, v, f2u(0.0f), f2u(0.0f), f2u(0.0f));
    callVoid(d4off::SET_VEHICLE_FORWARD_SPEED, v, f2u(0.0f));
    if (!callBool(d4off::IS_THIS_MODEL_A_BOAT, g_st.pvRec.modelHash) &&
        !callBool(d4off::IS_THIS_MODEL_A_HELI, g_st.pvRec.modelHash) &&
        !callBool(d4off::IS_THIS_MODEL_A_PLANE, g_st.pvRec.modelHash)) {
        callVoid(d4off::SET_VEHICLE_ON_GROUND_PROPERLY, v, f2u(5.0f));
    }
    callVoid(d4off::SET_VEHICLE_FIXED, v);
    callVoid(d4off::SET_VEHICLE_ENGINE_ON, v, 1, 1, 0);
    callVoid(d4off::SET_VEHICLE_DOORS_LOCKED, v, 1);

    g_st.pvLiveHandle = v;
    if (seatDriver && ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
        if (!g_st.freezePlayerOn && !g_st.noClipOn) {
            callVoid(d4off::FREEZE_ENTITY_POSITION, ped, 0);
        }
        int curV = getCurrentDrivenVeh(ped);
        if (curV && curV != v) {
            callVoid(d4off::CLEAR_PED_TASKS_IMMEDIATELY, ped);
        }
        callVoid(d4off::SET_PED_INTO_VEHICLE, ped, v, -1);
        g_st.pvWasInLiveVeh = true;
    } else {
        g_st.pvWasInLiveVeh = false;
    }

    ScrVec3 np = callVec3(d4off::GET_ENTITY_COORDS, v, 1);
    float nh = callFloat(d4off::GET_ENTITY_HEADING, v);
    if (std::isfinite(np.x) && std::isfinite(np.y) && std::isfinite(np.z) && std::isfinite(nh)) {
        g_st.pvRec.posX = np.x;
        g_st.pvRec.posY = np.y;
        g_st.pvRec.posZ = np.z;
        g_st.pvRec.heading = nh;
        g_st.pvRec.hasPos = 1;
        savePvRecordToDisk();
    }
    refreshContinuousFlag();
    return v;
}

static void tickPersonalVehicle(int frame, int player, int ped) {
    if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return;

    // 1. Deferred seating into a live PV after long-distance safe teleport finishes
    if (g_st.pvPendingSeatAfterTp) {
        if (g_st.tpState == 1 || g_st.tpState == 2 || g_st.tpState == 3) {
            return;
        }
        g_st.pvPendingSeatAfterTp = false;
        int liveV = resolveLivePvHandle();
        if (liveV) {
            if (!g_st.freezePlayerOn && !g_st.noClipOn) {
                callVoid(d4off::FREEZE_ENTITY_POSITION, ped, 0);
            }
            callVoid(d4off::SET_VEHICLE_DOORS_LOCKED, liveV, 1);
            callVoid(d4off::SET_VEHICLE_FIXED, liveV);
            callVoid(d4off::SET_PED_INTO_VEHICLE, ped, liveV, -1);
            g_st.pvWasInLiveVeh = true;
            refreshContinuousFlag();
            return;
        }
        // Live PV streamed out during teleport -> fall back seamlessly to rehydration
        if (g_st.pvHasSaved && g_st.pvRec.modelHash != 0U &&
            callBool(d4off::IS_MODEL_IN_CDIMAGE, g_st.pvRec.modelHash) &&
            callBool(d4off::IS_MODEL_VALID, g_st.pvRec.modelHash) &&
            callBool(d4off::IS_MODEL_A_VEHICLE, g_st.pvRec.modelHash)) {
            callVoid(d4off::REQUEST_MODEL, g_st.pvRec.modelHash);
            g_st.pvPendingAction = 1;
            g_st.pvPendingTicks = 0;
            g_st.pvPendingWaitTp = false;
            refreshContinuousFlag();
        } else {
            refreshContinuousFlag();
        }
    }

    // 2. Non-blocking model-streaming rehydration for Bring / Teleport Into PV
    if (g_st.pvPendingAction != 0) {
        if (!g_st.pvHasSaved || g_st.pvRec.modelHash == 0U ||
            isRespawnInProgress() || isCutsceneOrSwitchActive() ||
            callBool(d4off::IS_PLAYER_DEAD, player) || callBool(d4off::IS_ENTITY_DEAD, ped, 0)) {
            cancelPendingPvAction();
            return;
        }
        uint32_t mh = g_st.pvRec.modelHash;
        if (g_st.pvPendingAction == 1 && g_st.pvPendingWaitTp) {
            if (!callBool(d4off::HAS_MODEL_LOADED, mh)) {
                callVoid(d4off::REQUEST_MODEL, mh);
            }
            if (g_st.tpState == 1 || g_st.tpState == 2 || g_st.tpState == 3) {
                return;
            }
            g_st.pvPendingWaitTp = false;
            g_st.pvPendingTicks = 0;
        }

        ++g_st.pvPendingTicks;
        if (!callBool(d4off::HAS_MODEL_LOADED, mh)) {
            callVoid(d4off::REQUEST_MODEL, mh);
            if (g_st.pvPendingTicks >= 200) {
                LOGE("PV: model 0x%08x stream timeout during action=%d", mh, g_st.pvPendingAction);
                cancelPendingPvAction();
            }
            return;
        }

        int act = g_st.pvPendingAction;
        g_st.pvPendingAction = 0;
        g_st.pvPendingTicks = 0;
        g_st.pvPendingWaitTp = false;

        if (act == 2) {
            ScrVec3 sp{};
            float sh = 0.0f;
            computePvBringSpot(ped, mh, sp, sh);
            spawnAndRestorePv(ped, sp, sh, false);
        } else if (act == 1) {
            ScrVec3 curP = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
            float curH = callFloat(d4off::GET_ENTITY_HEADING, ped);
            ScrVec3 sp = curP;
            float sh = curH;
            if (g_st.pvRec.hasPos) {
                float dx = g_st.pvRec.posX - curP.x;
                float dy = g_st.pvRec.posY - curP.y;
                if ((dx * dx + dy * dy) <= 10000.0f) {
                    sp = ScrVec3(g_st.pvRec.posX, g_st.pvRec.posY, g_st.pvRec.posZ + 0.15f);
                    sh = g_st.pvRec.heading;
                }
            }
            float gz = sp.z;
            if (callBool(d4off::GET_GROUND_Z_FOR_3D_COORD, f2u(sp.x), f2u(sp.y), f2u(sp.z + 2.0f), ptrArg(&gz), 0, 0)) {
                if (std::fabs(gz - sp.z) < 6.0f) {
                    sp.z = std::max(sp.z, gz + 0.35f);
                }
            }
            spawnAndRestorePv(ped, sp, sh, true);
        }
        callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, mh);
        refreshContinuousFlag();
        return;
    }

    // 3. Lightweight live PV monitor (runs ONLY while a live PV exists in the current session, every 45 frames)
    if (g_st.pvLiveHandle != 0 && (frame % 45) == 0) {
        int liveV = resolveLivePvHandle();
        if (!liveV) return; // resolveLivePvHandle already cleared & refreshed continuous flag
        bool inPv = (getCurrentDrivenVeh(ped) == liveV);
        bool switching = callBool(d4off::IS_PLAYER_SWITCH_IN_PROGRESS);
        if (inPv && !switching) {
            g_st.pvWasInLiveVeh = true;
            if (!callBool(d4off::IS_ENTITY_A_MISSION_ENTITY, liveV)) {
                callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, liveV, 1, 1);
            }
        }
        if (g_st.pvWasInLiveVeh && (!inPv || switching)) {
            // Player parked/exited their PV or triggered a character switch -> persist updated pos/mods ONCE if changed
            d4persist::SavedPersonalVehicleV1 snap{};
            if (capturePersonalVehicle(liveV, snap) && snap.checksum != g_st.pvRec.checksum) {
                g_st.pvRec = snap;
                g_st.pvHasSaved = true;
                savePvRecordToDisk();
            }
            g_st.pvWasInLiveVeh = false;
        }
    }
}

static void pickNearestRespawnPoint(const ScrVec3& refPos, bool isBusted, float& ox, float& oy, float& oz, float& oh) {
    struct RespPt { float x, y, z, h; };
    static constexpr RespPt kHospitals[5] = {
        {  357.43f,  -593.36f, 28.79f, 250.0f }, // Pillbox Hill Medical Center
        {  341.05f, -1396.95f, 32.51f,  50.0f }, // Central Los Santos Medical Center
        { -449.67f,  -340.83f, 34.50f,  82.0f }, // Mount Zonah Medical Center
        { 1839.60f,  3672.93f, 34.28f, 210.0f }, // Sandy Shores Medical Center
        { -247.76f,  6331.23f, 32.43f, 225.0f }, // Paleto Bay Care Center
    };
    static constexpr RespPt kPolice[7] = {
        {   425.13f,  -979.55f, 30.71f,  90.0f }, // Mission Row PD
        { -1096.26f,  -810.17f, 19.04f,  38.0f }, // Vespucci PD
        {   639.04f,     1.32f, 82.79f, 250.0f }, // Vinewood PD
        {   826.86f, -1290.05f, 28.24f,  90.0f }, // La Mesa PD
        {   360.97f, -1584.70f, 29.29f,  50.0f }, // Davis Sheriff
        {  1853.20f,  3686.51f, 34.27f, 210.0f }, // Sandy Shores Sheriff
        {  -448.22f,  6008.23f, 31.72f, 315.0f }, // Paleto Bay Sheriff
    };
    const RespPt* arr = isBusted ? kPolice : kHospitals;
    int cnt = isBusted ? 7 : 5;
    int best = 0;
    float bestD2 = 1e30f;
    for (int i = 0; i < cnt; ++i) {
        float dx = arr[i].x - refPos.x;
        float dy = arr[i].y - refPos.y;
        float d2 = dx * dx + dy * dy;
        if (d2 < bestD2) { bestD2 = d2; best = i; }
    }
    ox = arr[best].x; oy = arr[best].y; oz = arr[best].z; oh = arr[best].h;
}

static bool tickNonStoryRespawnGuard(uintptr_t base, int frame, int player, int& ped) {
    if (g_st.activeCustomModel == 0 && g_st.respawnGuardState == 0) return false;
    if (!ped) return false;

    uint32_t hM = 0, hF = 0, hT = 0;
    ensureStoryProtagonistHashes(hM, hF, hT);
    if (!g_st.savedStoryModel) g_st.savedStoryModel = hM;

    if (g_st.respawnGuardState == 0) {
        // Standby check every 3 frames (~50 ms vs ~3000 ms Wasted/Busted window): ~1 native call/frame avg
        if ((frame % 3) != 0) return false;
        bool dead = callBool(d4off::IS_PLAYER_DEAD, player) ||
                    callBool(d4off::IS_ENTITY_DEAD, ped, 0);
        // IS_PLAYER_BEING_ARRESTED(player, 1) checks both arrest task (0x40) and PEDSTATE_ARRESTED
        bool busted = !dead && callBool(d4off::IS_PLAYER_BEING_ARRESTED, player, 1);
        if (dead || busted) {
            uint32_t curHash = callU32(d4off::GET_ENTITY_MODEL, ped);
            if (!isStoryProtagonistHash(curHash)) {
                g_st.activeCustomModel = curHash;
                g_st.respawnWasBusted = (!dead && busted);
                g_st.respawnEventPos = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
                g_st.respawnSawFadedOut = false;
                g_st.respawnStateTicks = 0;
                g_st.respawnFadedInTicks = 0;
                g_st.respawnStableTicks = 0;
                g_st.respawnStateStartMs = gpNowMs();
                g_st.respawnNoSceneStartMs = 0;
                g_st.respawnFadedInStartMs = 0;
                g_st.respawnLastTickMs = g_st.respawnStateStartMs;
                g_st.respawnLayer2Frozen = false;
                g_st.respawnLayer2LoadScene = false;
                g_st.respawnPreRequested = false;
                g_st.respawnRescues = 0;
                g_st.respawnFrozenWait = 0;
                g_st.respawnGuardState = 1;
                callVoid(d4off::REQUEST_MODEL, g_st.savedStoryModel);
                LOGI("RespawnGuard: armed -> preload story model 0x%08x (busted=%d, custom=0x%08x)",
                     g_st.savedStoryModel, g_st.respawnWasBusted ? 1 : 0, g_st.activeCustomModel);
            }
            return false;
        }
        // Periodic sync: if player switched back to Story protagonist via game wheel or loaded save, disarm cleanly (0 idle overhead!)
        if ((frame % 30) == 0 && !callBool(d4off::IS_PLAYER_SWITCH_IN_PROGRESS) &&
            callBool(d4off::IS_PLAYER_PLAYING, player) && callBool(d4off::IS_SCREEN_FADED_IN)) {
            uint32_t curHash = callU32(d4off::GET_ENTITY_MODEL, ped);
            if (isStoryProtagonistHash(curHash)) {
                g_st.savedStoryModel = curHash;
                g_st.activeCustomModel = 0;
                g_st.activeHeritagePreset = 0;
                refreshContinuousFlag();
            }
        }
        return false;
    }

    auto triggerLayer2Recovery = [&](int64_t now, bool fadedOut, bool fadingOut, bool loading,
                                     int64_t noSceneMs, int64_t elapsedMs, const char* srcTag) {
        LOGI("RespawnGuard: Layer-2 clean streaming recovery [%s] (busted=%d fadedOut=%d loading=%d noScene=%lldms total=%lldms)",
             srcTag, g_st.respawnWasBusted ? 1 : 0, fadedOut ? 1 : 0, loading ? 1 : 0,
             static_cast<long long>(noSceneMs), static_cast<long long>(elapsedMs));
        float rx = 0.0f, ry = 0.0f, rz = 0.0f, rh = 0.0f;
        pickNearestRespawnPoint(g_st.respawnEventPos, g_st.respawnWasBusted, rx, ry, rz, rh);
        if (!fadedOut && !fadingOut) {
            callVoid(d4off::DO_SCREEN_FADE_OUT, 150);
        }
        callVoid(d4off::CLEAR_FOCUS);
        callVoid(d4off::FORCE_GAME_STATE_PLAYING);
        callVoid(d4off::RESET_PLAYER_ARREST_STATE, player);
        callVoid(d4off::SET_CAM_DEATH_FAIL_EFFECT_STATE, 0);
        callVoid(d4off::SET_TIME_SCALE, f2u(1.0f));
        if (loading) callVoid(d4off::SHUTDOWN_LOADING_SCREEN);
        callVoid(d4off::RENDER_SCRIPT_CAMS, 0, 0, 0, 1, 0, 0);
        callVoid(d4off::SET_GAMEPLAY_CAM_RELATIVE_HEADING, f2u(0.0f));
        callVoid(d4off::RESURRECT_PED, ped);
        callVoid(d4off::CLEAR_PED_TASKS_IMMEDIATELY, ped);
        callVoid(d4off::CLEAR_PED_BLOOD_DAMAGE, ped);
        callVoid(d4off::RESET_PED_VISIBLE_DAMAGE, ped);
        int maxH = callInt(d4off::GET_ENTITY_MAX_HEALTH, ped);
        if (maxH < 100) maxH = 200;
        callVoid(d4off::SET_ENTITY_HEALTH, ped, maxH, 0);
        callVoid(d4off::CLEAR_PLAYER_WANTED_LEVEL, player);
        callVoid(d4off::SET_PLAYER_WANTED_LEVEL, player, 0, 0);
        callVoid(d4off::SET_PLAYER_WANTED_LEVEL_NOW, player, 0);
        // Start full NEW_LOAD_SCENE_START_SPHERE at target hospital/PD while screen is STILL black so
        // HD buildings, road textures (.ytd), drawables (.ydr), AND physics collision (.ybn) load completely!
        if (callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) {
            callVoid(d4off::NEW_LOAD_SCENE_STOP);
        }
        callBool(d4off::NEW_LOAD_SCENE_START_SPHERE, f2u(rx), f2u(ry), f2u(rz), f2u(140.0f), 0);
        callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(rx), f2u(ry), f2u(rz));
        callVoid(d4off::SET_ENTITY_LOAD_COLLISION_FLAG, ped, 1);
        callVoid(d4off::SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION, ped, 1);
        callVoid(d4off::SET_ENTITY_COLLISION, ped, 1, 1);
        callVoid(d4off::FREEZE_ENTITY_POSITION, ped, 1);
        callVoid(d4off::SET_ENTITY_VELOCITY, ped, f2u(0.0f), f2u(0.0f), f2u(0.0f));
        callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, ped, f2u(rx), f2u(ry), f2u(rz + 0.35f), 0, 0, 0);
        callVoid(d4off::SET_ENTITY_HEADING, ped, f2u(rh));
        g_st.respawnSafePos = ScrVec3(rx, ry, rz);
        g_st.respawnSafeHdg = rh;
        g_st.respawnLayer2Frozen = true;
        g_st.respawnLayer2LoadScene = true;
        if (g_st.activeCustomModel && callBool(d4off::IS_MODEL_VALID, g_st.activeCustomModel)) {
            callVoid(d4off::REQUEST_MODEL, g_st.activeCustomModel);
            g_st.respawnPreRequested = true;
        }
        g_st.respawnGuardState = 5; // Wait for full scene textures & collision before fade-in
        g_st.respawnStateTicks = 0;
        g_st.respawnStateStartMs = now;
    };

    // Pause-safe timer freeze while Pause Menu is active so Layer-2 recovery / fade-out never fires behind Pause Menu
    {
        int64_t pauseNow = gpNowMs();
        if (callBool(d4off::IS_PAUSE_MENU_ACTIVE)) {
            if (g_st.respawnLastTickMs > 0) {
                int64_t pauseDt = pauseNow - g_st.respawnLastTickMs;
                if (pauseDt > 0 && pauseDt < 120000) {
                    if (g_st.respawnStateStartMs > 0)   g_st.respawnStateStartMs += pauseDt;
                    if (g_st.respawnNoSceneStartMs > 0) g_st.respawnNoSceneStartMs += pauseDt;
                    if (g_st.respawnFadedInStartMs > 0) g_st.respawnFadedInStartMs += pauseDt;
                }
            }
            g_st.respawnLastTickMs = pauseNow;
            return false;
        }
        g_st.respawnLastTickMs = pauseNow;
    }

    if (g_st.respawnGuardState == 1) {
        ++g_st.respawnStateTicks;
        int64_t now = gpNowMs();
        if (g_st.respawnStateStartMs == 0) g_st.respawnStateStartMs = now;
        int64_t elapsedMs = now - g_st.respawnStateStartMs;
        bool dead = callBool(d4off::IS_PLAYER_DEAD, player) ||
                    callBool(d4off::IS_ENTITY_DEAD, ped, 0) ||
                    callBool(d4off::IS_PED_FATALLY_INJURED, ped);
        bool busted = callBool(d4off::IS_PLAYER_BEING_ARRESTED, player, 1);
        bool fadingOut = callBool(d4off::IS_SCREEN_FADING_OUT);
        bool fadedOut  = callBool(d4off::IS_SCREEN_FADED_OUT);
        bool loading   = callBool(d4off::GET_IS_LOADING_SCREEN_ACTIVE);

        if (!dead && !busted && !fadingOut && !fadedOut && !loading) {
            if (g_st.respawnStateTicks >= 12) {
                callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.savedStoryModel);
                g_st.respawnGuardState = 0;
                g_st.respawnStateTicks = 0;
                g_st.respawnStateStartMs = 0;
                g_st.respawnLastTickMs = 0;
            }
            return false;
        }
        if (!callBool(d4off::HAS_MODEL_LOADED, g_st.savedStoryModel)) {
            callVoid(d4off::REQUEST_MODEL, g_st.savedStoryModel);
            if (elapsedMs < 4200) return false;
        }
        // If respawn_controller just started fading out near 4.2s, let fade-out complete cleanly (up to 5.5s).
        if (fadingOut && !fadedOut && !loading && elapsedMs < 5500) {
            return false;
        }
        // Normal path: once screen has fully faded out, swap to Story protagonist so respawn_controller completes cleanly.
        if (fadedOut || loading) {
            if (callBool(d4off::HAS_MODEL_LOADED, g_st.savedStoryModel)) {
                if (!g_st.respawnWasBusted) {
                    capturePedWeaponLoadout(base, ped, g_st.savedWeaponLoadout);
                }
                callVoid(d4off::SET_PLAYER_MODEL, player, g_st.savedStoryModel);
                int newPed = callInt(d4off::PLAYER_PED_ID);
                if (newPed && callBool(d4off::DOES_ENTITY_EXIST, newPed)) {
                    callVoid(d4off::SET_PED_DEFAULT_COMPONENT_VARIATION, newPed);
                    // Never carry disabled collision / fixed flag from a dead ragdolled custom ped into respawn_controller
                    callVoid(d4off::SET_ENTITY_COLLISION, newPed, 1, 1);
                    callVoid(d4off::SET_ENTITY_LOAD_COLLISION_FLAG, newPed, 1);
                    callVoid(d4off::FREEZE_ENTITY_POSITION, newPed, 0);
                    ped = newPed;
                }
            }
            if (g_st.savedStoryModel != 0) {
                callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.savedStoryModel);
            }
            g_st.respawnSawFadedOut = true;
            g_st.respawnGuardState = 2;
            g_st.respawnStateTicks = 0;
            g_st.respawnFadedInTicks = 0;
            g_st.respawnStableTicks = 0;
            g_st.respawnStateStartMs = now;
            g_st.respawnNoSceneStartMs = 0;
            g_st.respawnFadedInStartMs = 0;
            g_st.respawnLayer2Frozen = false;
            g_st.respawnLayer2LoadScene = false;
            g_st.respawnPreRequested = false;
            return true;
        }
        // Non-fading custom-ped stall (4.2s+ dead/busted without ever fading out):
        // Jump straight into Layer-2 Clean Streaming Recovery instead of resurrecting in place with stuck gray filter/slow-mo!
        if (elapsedMs >= 4200) {
            callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.savedStoryModel);
            triggerLayer2Recovery(now, fadedOut, fadingOut, loading, elapsedMs, elapsedMs, "state1-nofade");
            return true;
        }
        return false;
    }

    if (g_st.respawnGuardState == 2) {
        ++g_st.respawnStateTicks;
        int64_t now = gpNowMs();
        if (g_st.respawnStateStartMs == 0) g_st.respawnStateStartMs = now;
        int64_t elapsedMs = now - g_st.respawnStateStartMs;
        bool fadingOut = callBool(d4off::IS_SCREEN_FADING_OUT);
        bool fadedOut  = callBool(d4off::IS_SCREEN_FADED_OUT);
        bool fadedIn   = callBool(d4off::IS_SCREEN_FADED_IN);
        bool loading   = callBool(d4off::GET_IS_LOADING_SCREEN_ACTIVE);
        bool dead      = callBool(d4off::IS_PLAYER_DEAD, player) || callBool(d4off::IS_ENTITY_DEAD, ped, 0);
        bool busted    = callBool(d4off::IS_PLAYER_BEING_ARRESTED, player, 1);
        bool playing   = callBool(d4off::IS_PLAYER_PLAYING, player);
        bool switching = callBool(d4off::IS_PLAYER_SWITCH_IN_PROGRESS);

        if (fadingOut || fadedOut || loading) g_st.respawnSawFadedOut = true;

        // Layer 1: wait for hospital/police exit scene (scripted cam, walkout, player control lock & collision stream) to finish!
        if (!dead && !busted && playing && fadedIn && !fadingOut && !fadedOut && !loading && !switching) {
            ++g_st.respawnFadedInTicks;
            if (g_st.respawnFadedInStartMs == 0) g_st.respawnFadedInStartMs = now;
            int64_t fadedInMs = now - g_st.respawnFadedInStartMs;
            g_st.respawnNoSceneStartMs = 0;
            // Preload custom ped model right as hospital scene fades in so swap is instant once control returns
            if (!g_st.respawnPreRequested && g_st.activeCustomModel &&
                callBool(d4off::IS_MODEL_VALID, g_st.activeCustomModel)) {
                callVoid(d4off::REQUEST_MODEL, g_st.activeCustomModel);
                g_st.respawnPreRequested = true;
            }
            bool ctrlOn   = callBool(d4off::IS_PLAYER_CONTROL_ON, player);
            bool camDone  = (callInt(d4off::GET_RENDERING_CAM) == -1);
            bool cutAct   = callBool(d4off::IS_CUTSCENE_ACTIVE) || callBool(d4off::IS_CUTSCENE_PLAYING);
            bool collLoad = callBool(d4off::HAS_COLLISION_LOADED_AROUND_ENTITY, ped);
            bool ragFall  = callBool(d4off::IS_PED_RAGDOLL, ped) || callBool(d4off::IS_PED_FALLING, ped);
            if (!collLoad) {
                ScrVec3 cp = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
                callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(cp.x), f2u(cp.y), f2u(cp.z));
                callVoid(d4off::SET_ENTITY_LOAD_COLLISION_FLAG, ped, 1);
            }
            if (ctrlOn && camDone && !cutAct && collLoad && !ragFall) {
                ++g_st.respawnStableTicks;
            } else {
                g_st.respawnStableTicks = 0;
            }
            bool sceneReady = (g_st.respawnSawFadedOut && g_st.respawnStableTicks >= 10) ||
                              (!g_st.respawnSawFadedOut && fadedInMs >= 2000 && g_st.respawnStableTicks >= 10);
            bool forceFallback = (fadedInMs >= 4500);
            if (sceneReady || forceFallback) {
                if (forceFallback) {
                    if (!camDone) callVoid(d4off::RENDER_SCRIPT_CAMS, 0, 0, 0, 1, 0, 0);
                    if (!ctrlOn)  callVoid(d4off::SET_PLAYER_CONTROL, player, 1, 0);
                }
                if (!g_st.respawnPreRequested && g_st.activeCustomModel &&
                    callBool(d4off::IS_MODEL_VALID, g_st.activeCustomModel)) {
                    callVoid(d4off::REQUEST_MODEL, g_st.activeCustomModel);
                    g_st.respawnPreRequested = true;
                }
                g_st.respawnGuardState = 3;
                g_st.respawnStateTicks = 0;
                g_st.respawnStateStartMs = now;
                return false;
            }
        } else {
            g_st.respawnFadedInTicks = 0;
            g_st.respawnFadedInStartMs = 0;
            g_st.respawnStableTicks = 0;
        }

        // Layer 2 anti-stuck failsafe (FPS-independent wall-clock):
        // Fire quickly (2.2s) if respawn_controller stalled on black screen with NO active NEW_LOAD_SCENE,
        // or 6.5s hard cap if a script load scene hung — and stream full hospital textures BEFORE fading in!
        bool loadSceneAct = callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE);
        if (fadedOut || loading || dead || busted || !playing) {
            if (!loadSceneAct) {
                if (g_st.respawnNoSceneStartMs == 0) g_st.respawnNoSceneStartMs = now;
            } else {
                g_st.respawnNoSceneStartMs = 0;
            }
            int64_t noSceneMs = (g_st.respawnNoSceneStartMs > 0) ? (now - g_st.respawnNoSceneStartMs) : 0;
            if (noSceneMs >= 2200 || elapsedMs >= 6500) {
                triggerLayer2Recovery(now, fadedOut, fadingOut, loading, noSceneMs, elapsedMs, "state2-stall");
                return true;
            }
        } else {
            g_st.respawnNoSceneStartMs = 0;
        }
        return false;
    }

    if (g_st.respawnGuardState == 5) {
        ++g_st.respawnStateTicks;
        int64_t now = gpNowMs();
        if (g_st.respawnStateStartMs == 0) g_st.respawnStateStartMs = now;
        int64_t elapsedMs = now - g_st.respawnStateStartMs;
        if ((g_st.respawnStateTicks & 7) == 0) {
            callVoid(d4off::REQUEST_COLLISION_AT_COORD,
                     f2u(g_st.respawnSafePos.x), f2u(g_st.respawnSafePos.y), f2u(g_st.respawnSafePos.z));
        }
        bool sceneLoaded = !callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE) || callBool(d4off::IS_NEW_LOAD_SCENE_LOADED);
        bool collLoaded  = callBool(d4off::HAS_COLLISION_LOADED_AROUND_ENTITY, ped);
        bool mdlLoaded   = (g_st.activeCustomModel == 0) ||
                           !callBool(d4off::IS_MODEL_VALID, g_st.activeCustomModel) ||
                           callBool(d4off::HAS_MODEL_LOADED, g_st.activeCustomModel);
        if ((elapsedMs >= 350 && sceneLoaded && collLoaded && (mdlLoaded || elapsedMs >= 1600)) ||
            elapsedMs >= 2800) {
            if (g_st.respawnLayer2LoadScene && callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) {
                callVoid(d4off::NEW_LOAD_SCENE_STOP);
            }
            g_st.respawnLayer2LoadScene = false;
            g_st.respawnGuardState = 3;
            g_st.respawnStateTicks = 0;
            g_st.respawnStateStartMs = now;
            LOGI("RespawnGuard: Layer-2 stream complete (%lldms, scene=%d coll=%d mdl=%d)",
                 static_cast<long long>(elapsedMs), sceneLoaded ? 1 : 0, collLoaded ? 1 : 0, mdlLoaded ? 1 : 0);
        }
        return false;
    }

    if (g_st.respawnGuardState == 3) {
        ++g_st.respawnStateTicks;
        auto abortState3 = [&]() {
            if (g_st.respawnLayer2LoadScene && callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) {
                callVoid(d4off::NEW_LOAD_SCENE_STOP);
            }
            g_st.respawnLayer2LoadScene = false;
            if (g_st.respawnLayer2Frozen && ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
                callVoid(d4off::FREEZE_ENTITY_POSITION, ped, g_st.freezePlayerOn ? 1 : 0);
                callVoid(d4off::SET_ENTITY_COLLISION, ped, 1, 1);
                callVoid(d4off::SET_PLAYER_CONTROL, player, 1, 0);
            }
            if (callBool(d4off::IS_SCREEN_FADED_OUT) || callBool(d4off::IS_SCREEN_FADING_OUT)) {
                callVoid(d4off::DO_SCREEN_FADE_IN, 500);
            }
            if (g_st.activeCustomModel != 0) {
                callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.activeCustomModel);
            }
            g_st.respawnLayer2Frozen = false;
            g_st.respawnPreRequested = false;
            g_st.respawnGuardState = 0;
            g_st.respawnStateTicks = 0;
            g_st.respawnStateStartMs = 0;
            g_st.respawnLastTickMs = 0;
        };
        if (!g_st.respawnLayer2Frozen && callBool(d4off::IS_SCREEN_FADED_OUT) && g_st.respawnStateTicks >= 20) {
            callVoid(d4off::DO_SCREEN_FADE_IN, 500);
        }
        if (g_st.activeCustomModel == 0 ||
            !callBool(d4off::IS_MODEL_IN_CDIMAGE, g_st.activeCustomModel) ||
            !callBool(d4off::IS_MODEL_VALID, g_st.activeCustomModel)) {
            g_st.activeCustomModel = 0;
            g_st.activeHeritagePreset = 0;
            abortState3();
            refreshContinuousFlag();
            return false;
        }
        int64_t state3Ms = (g_st.respawnStateStartMs > 0) ? (gpNowMs() - g_st.respawnStateStartMs) : 0;
        if (g_st.respawnLayer2Frozen) {
            if (!callBool(d4off::HAS_COLLISION_LOADED_AROUND_ENTITY, ped) && g_st.respawnStateTicks < 15) {
                callVoid(d4off::REQUEST_COLLISION_AT_COORD,
                         f2u(g_st.respawnSafePos.x), f2u(g_st.respawnSafePos.y), f2u(g_st.respawnSafePos.z));
                return false;
            }
        }
        if (!callBool(d4off::HAS_MODEL_LOADED, g_st.activeCustomModel)) {
            callVoid(d4off::REQUEST_MODEL, g_st.activeCustomModel);
            if (state3Ms > 3000 || g_st.respawnStateTicks > 120) {
                abortState3();
            }
            return false;
        }
        if (callBool(d4off::IS_PLAYER_SWITCH_IN_PROGRESS) ||
            callBool(d4off::IS_CUTSCENE_ACTIVE) || callBool(d4off::IS_CUTSCENE_PLAYING)) {
            if (state3Ms > 3000 || g_st.respawnStateTicks > 120) {
                abortState3();
            }
            return false;
        }
        if (!callBool(d4off::IS_PLAYER_PLAYING, player) || callBool(d4off::IS_ENTITY_DEAD, ped, 0)) {
            if (g_st.respawnLayer2Frozen) {
                callVoid(d4off::FORCE_GAME_STATE_PLAYING);
                callVoid(d4off::RESURRECT_PED, ped);
            }
            if (state3Ms > 2000 || g_st.respawnStateTicks > 60) {
                abortState3();
            }
            return false;
        }
        if (!g_st.respawnLayer2Frozen && !callBool(d4off::HAS_COLLISION_LOADED_AROUND_ENTITY, ped) &&
            g_st.respawnStateTicks < 45) {
            ScrVec3 cp = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
            callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(cp.x), f2u(cp.y), f2u(cp.z));
            return false;
        }

        // Capture verified sidewalk coords & pre-assert collision/unfreeze BEFORE SET_PLAYER_MODEL
        // because CGameWorld::ChangePedModel copies USES_COLLISION (+0x29 bit 1) & IS_FIXED (+0x2c bit 17) from oldPed!
        ScrVec3 refPos = g_st.respawnLayer2Frozen ? g_st.respawnSafePos : callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        float   refHdg = g_st.respawnLayer2Frozen ? g_st.respawnSafeHdg : callFloat(d4off::GET_ENTITY_HEADING, ped);
        callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(refPos.x), f2u(refPos.y), f2u(refPos.z));
        callVoid(d4off::SET_ENTITY_COLLISION, ped, 1, 1);
        callVoid(d4off::FREEZE_ENTITY_POSITION, ped, 0);
        callVoid(d4off::CLEAR_PED_TASKS_IMMEDIATELY, ped);

        // Automatically restore the mod / custom ped cleanly now that hospital/police scene & collision are 100% ready!
        capturePedWeaponLoadout(base, ped, g_st.savedWeaponLoadout);
        callVoid(d4off::SET_PLAYER_MODEL, player, g_st.activeCustomModel);
        int newPed = callInt(d4off::PLAYER_PED_ID);
        float safeGz = refPos.z - 1.0f;
        float footOff = 1.0f;
        if (newPed && callBool(d4off::DOES_ENTITY_EXIST, newPed)) {
            initAppliedPlayerPedAppearance(newPed, g_st.activeCustomModel, g_st.activeHeritagePreset, true);
            int maxH = callInt(d4off::GET_ENTITY_MAX_HEALTH, newPed);
            if (maxH < 100) maxH = 200;
            callVoid(d4off::SET_ENTITY_HEALTH, newPed, maxH, 0);
            if (hasAnyProof()) applyPlayerProofs(newPed);
            if (g_st.tinyPedOn) applyTinyPed(base, newPed);
            stabilizeAppliedPlayerPed(base, player, newPed, g_st.activeCustomModel,
                                      refPos, refHdg, true, safeGz, footOff);
            if (g_st.savedWeaponLoadout.isNonEmpty() && callBool(d4off::IS_PED_HUMAN, newPed)) {
                restorePedWeaponLoadout(newPed, g_st.savedWeaponLoadout, true, false);
                armWeaponRestoreGuard(newPed, 60);
            }
            ped = newPed;
        }
        callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.activeCustomModel);
        bool wasLayer2 = g_st.respawnLayer2Frozen;
        g_st.respawnSafePos = ScrVec3(refPos.x, refPos.y, safeGz);
        g_st.respawnSafeHdg = refHdg;
        g_st.respawnFootOff = footOff;
        g_st.respawnRescues = 0;
        g_st.respawnFrozenWait = 0;
        g_st.respawnLayer2Frozen = false;
        g_st.respawnLayer2LoadScene = false;
        g_st.respawnPreRequested = false;
        g_st.respawnSawFadedOut = false;
        g_st.respawnGuardState = 4; // Enter short 150-frame post-restore ground/collision stabilizer
        g_st.respawnStateTicks = 0;
        if (wasLayer2 || callBool(d4off::IS_SCREEN_FADED_OUT) || callBool(d4off::IS_SCREEN_FADING_OUT)) {
            callVoid(d4off::DO_SCREEN_FADE_IN, 500);
        }
        LOGI("RespawnGuard: auto-restored custom model 0x%08x cleanly (gz=%.2f foot=%.2f layer2=%d)!",
             g_st.activeCustomModel, safeGz, footOff, wasLayer2 ? 1 : 0);
        return true;
    }

    if (g_st.respawnGuardState == 4) {
        ++g_st.respawnStateTicks;
        auto finishState4 = [&]() {
            if (g_st.respawnFrozenWait > 0 && ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
                callVoid(d4off::FREEZE_ENTITY_POSITION, ped, g_st.freezePlayerOn ? 1 : 0);
                if (!g_st.noClipOn) callVoid(d4off::SET_ENTITY_COLLISION, ped, 1, 1);
            }
            g_st.respawnFrozenWait = 0;
            g_st.respawnGuardState = 0;
            g_st.respawnStateTicks = 0;
            g_st.respawnLastTickMs = 0;
        };
        bool dead   = callBool(d4off::IS_PLAYER_DEAD, player) || callBool(d4off::IS_ENTITY_DEAD, ped, 0);
        bool busted = !dead && callBool(d4off::IS_PLAYER_BEING_ARRESTED, player, 1);
        if (dead || busted || g_st.respawnStateTicks >= 150 ||
            g_st.noClipOn || g_st.supermanOn || isAnyFreeCamActive() ||
            callBool(d4off::IS_PED_IN_ANY_VEHICLE, ped, 0) ||
            callU32(d4off::GET_ENTITY_MODEL, ped) != g_st.activeCustomModel) {
            finishState4();
            return false;
        }
        // Hold brief freeze shield while terrain collision finishes streaming
        if (g_st.respawnFrozenWait > 0) {
            --g_st.respawnFrozenWait;
            ScrVec3 cp = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
            callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(cp.x), f2u(cp.y), f2u(cp.z));
            if (callBool(d4off::HAS_COLLISION_LOADED_AROUND_ENTITY, ped) || g_st.respawnFrozenWait == 0) {
                callVoid(d4off::FREEZE_ENTITY_POSITION, ped, g_st.freezePlayerOn ? 1 : 0);
                callVoid(d4off::SET_ENTITY_COLLISION, ped, 1, 1);
                callVoid(d4off::SET_ENTITY_VELOCITY, ped, f2u(0.0f), f2u(0.0f), f2u(0.0f));
                g_st.respawnFrozenWait = 0;
            }
            return false;
        }
        // Guard 1: re-assert collision immediately if any late hospital script cleanup disabled it
        if (callBool(d4off::GET_ENTITY_COLLISION_DISABLED, ped)) {
            callVoid(d4off::SET_ENTITY_COLLISION, ped, 1, 1);
            callVoid(d4off::SET_ENTITY_LOAD_COLLISION_FLAG, ped, 1);
            callVoid(d4off::SET_ENTITY_DYNAMIC, ped, 1);
            callVoid(d4off::SET_ENTITY_HAS_GRAVITY, ped, 1);
        }
        // Guard 2: if collision around ped unloads mid-spawn, freeze briefly while streaming recovers
        if (!callBool(d4off::HAS_COLLISION_LOADED_AROUND_ENTITY, ped) && !g_st.freezePlayerOn) {
            ScrVec3 cp = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
            callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(cp.x), f2u(cp.y), f2u(cp.z));
            callVoid(d4off::SET_ENTITY_LOAD_COLLISION_FLAG, ped, 1);
            callVoid(d4off::FREEZE_ENTITY_POSITION, ped, 1);
            g_st.respawnFrozenWait = 35;
            return false;
        }
        // Guard 3: catch any custom/mod ped that slips below ground surface and snap back onto clear solid ground
        // Disarm immediately if player teleported or moved > 45m away from the respawn site (never yank back!).
        ScrVec3 cp = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        float hdx = cp.x - g_st.respawnSafePos.x;
        float hdy = cp.y - g_st.respawnSafePos.y;
        if ((hdx * hdx + hdy * hdy) > (45.0f * 45.0f)) {
            finishState4();
            return false;
        }
        if (!callBool(d4off::IS_ENTITY_IN_WATER, ped) && g_st.respawnRescues < 4) {
            ScrVec3 vel = callVec3(d4off::GET_ENTITY_VELOCITY, ped);
            float gz = 0.0f;
            // Probe strictly below low porch/doorway overhangs first (+0.6m above root)
            bool hasGz = false;
            if (callBool(d4off::GET_GROUND_Z_FOR_3D_COORD,
                         f2u(cp.x), f2u(cp.y), f2u(cp.z + 0.60f), ptrArg(&gz), 0, 0) &&
                std::isfinite(gz) && gz > -150.0f && gz <= cp.z + 0.60f) {
                hasGz = true;
            } else if (cp.z < g_st.respawnSafePos.z - 0.80f) {
                hasGz = findSafeGroundZ(cp.x, cp.y, g_st.respawnSafePos.z + 0.50f, gz);
            }
            bool falling         = (vel.z < -0.90f) || callBool(d4off::IS_PED_FALLING, ped);
            bool sunkBelowGround = hasGz && (cp.z < gz - 0.55f) &&
                                   (falling || cp.z < g_st.respawnSafePos.z - 1.50f);
            bool voidDrop        = (cp.z < g_st.respawnSafePos.z - 4.0f && vel.z < -3.0f &&
                                    (!hasGz || cp.z < gz - 0.50f));
            bool deepVoid        = (cp.z < -25.0f);
            if (sunkBelowGround || voidDrop || deepVoid) {
                ++g_st.respawnRescues;
                float tx = g_st.respawnSafePos.x;
                float ty = g_st.respawnSafePos.y;
                if (g_st.respawnRescues >= 2) {
                    // Step clear of hospital doorstep/curb/wall seam along safe heading
                    constexpr float kDeg2Rad = 0.01745329252f;
                    float rad = g_st.respawnSafeHdg * kDeg2Rad;
                    float dist = 1.8f * static_cast<float>(g_st.respawnRescues - 1);
                    tx += -std::sin(rad) * dist;
                    ty +=  std::cos(rad) * dist;
                }
                float tgz = 0.0f;
                bool hasTgz = findSafeGroundZ(tx, ty, g_st.respawnSafePos.z + 1.0f, tgz);
                float tz = hasTgz
                    ? (tgz + g_st.respawnFootOff + 0.20f)
                    : (g_st.respawnSafePos.z + g_st.respawnFootOff + 0.30f);
                callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(tx), f2u(ty), f2u(tz));
                callVoid(d4off::SET_ENTITY_LOAD_COLLISION_FLAG, ped, 1);
                callVoid(d4off::SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION, ped, 1);
                callVoid(d4off::SET_ENTITY_COLLISION, ped, 1, 1);
                callVoid(d4off::SET_ENTITY_DYNAMIC, ped, 1);
                callVoid(d4off::SET_ENTITY_HAS_GRAVITY, ped, 1);
                callVoid(d4off::CLEAR_PED_TASKS_IMMEDIATELY, ped);
                callVoid(d4off::SET_ENTITY_VELOCITY, ped, f2u(0.0f), f2u(0.0f), f2u(0.0f));
                if (base && !g_st.tinyPedOn) {
                    uintptr_t pedPtr = resolveEntityPtr(base, ped);
                    if (pedPtr) {
                        auto resetFn = reinterpret_cast<ResetPedCapsuleFn>(base + OFF_CPED_RESET_CAPSULE);
                        resetFn(pedPtr, true);
                    }
                }
                callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, ped, f2u(tx), f2u(ty), f2u(tz), 0, 0, 0);
                callVoid(d4off::SET_ENTITY_HEADING, ped, f2u(g_st.respawnSafeHdg));
                if (!callBool(d4off::HAS_COLLISION_LOADED_AROUND_ENTITY, ped)) {
                    callVoid(d4off::FREEZE_ENTITY_POSITION, ped, 1);
                    g_st.respawnFrozenWait = 25;
                }
                g_st.respawnStateTicks = 0;
                LOGI("RespawnGuard: rescued post-hospital fall-through #%d -> (%.2f, %.2f, %.2f)",
                     g_st.respawnRescues, tx, ty, tz);
            }
        }
        return false;
    }
    return false;
}

static inline uint32_t joaatLowerSpan(const char* s, size_t len) noexcept {
    uint32_t h = 0;
    for (size_t i = 0; i < len; ++i) {
        unsigned char c = static_cast<unsigned char>(s[i]);
        if (c >= 'A' && c <= 'Z') c = static_cast<unsigned char>(c + 32);
        h += c;
        h += (h << 10);
        h ^= (h >> 6);
    }
    h += (h << 3);
    h ^= (h >> 11);
    h += (h << 15);
    return h;
}

static inline bool isGen9StubVehicleHash(uint32_t h) noexcept {
    // 5 Gen9/HSW stub CVehicleModelInfo placeholders in PC Legacy / Android libgtav.so:
    // IS_MODEL_A_VEHICLE returns true, but REQUEST_MODEL / CREATE_VEHICLE crashes natively.
    // ignus2 (0x39085F47), cyclone2 (0x170341C2), s95 (0x438F6593), arbitergt (0x5C54030C), astron2 (0xA71D0D4F)
    return h == 0x39085F47U || h == 0x170341C2U || h == 0x438F6593U ||
           h == 0x5C54030CU || h == 0xA71D0D4FU;
}

static uint32_t parseModelCodeOrHash(const char* s, size_t len) noexcept {
    while (len > 0 && (*s == ' ' || *s == '\t' || *s == '\r' || *s == '\n')) { ++s; --len; }
    while (len > 0 && (s[len - 1] == ' ' || s[len - 1] == '\t' || s[len - 1] == '\r' || s[len - 1] == '\n')) { --len; }
    if (len == 0) return 0U;
    if (len > 2 && s[0] == '0' && (s[1] == 'x' || s[1] == 'X')) {
        uint32_t val = 0;
        bool ok = true;
        for (size_t i = 2; i < len; ++i) {
            char c = s[i];
            uint32_t d = 0;
            if (c >= '0' && c <= '9') d = static_cast<uint32_t>(c - '0');
            else if (c >= 'a' && c <= 'f') d = static_cast<uint32_t>(c - 'a' + 10);
            else if (c >= 'A' && c <= 'F') d = static_cast<uint32_t>(c - 'A' + 10);
            else { ok = false; break; }
            val = (val << 4) | d;
        }
        if (ok) return val;
    }
    if ((s[0] == '-' && len >= 2) || len >= 7) {
        size_t start = (s[0] == '-' || s[0] == '+') ? 1 : 0;
        bool allDec = (start < len);
        for (size_t i = start; i < len; ++i) {
            if (s[i] < '0' || s[i] > '9') { allDec = false; break; }
        }
        if (allDec && len < 32) {
            char tmp[32];
            std::memcpy(tmp, s, len);
            tmp[len] = '\0';
            if (s[0] == '-') {
                return static_cast<uint32_t>(static_cast<int32_t>(std::strtoll(tmp, nullptr, 10)));
            }
            return static_cast<uint32_t>(std::strtoull(tmp, nullptr, 10));
        }
    }
    return joaatLowerSpan(s, len);
}

static inline bool isModelValidVehicle(uint32_t h) {
    if (h == 0U || isGen9StubVehicleHash(h)) return false;
    return callBool(d4off::IS_MODEL_IN_CDIMAGE, h) &&
           callBool(d4off::IS_MODEL_VALID, h) &&
           callBool(d4off::IS_MODEL_A_VEHICLE, h);
}

static inline uint32_t resolveValidVehicleHash(const char* s, size_t len) {
    while (len > 0 && (*s == ' ' || *s == '\t' || *s == '\r' || *s == '\n')) { ++s; --len; }
    while (len > 0 && (s[len - 1] == ' ' || s[len - 1] == '\t' || s[len - 1] == '\r' || s[len - 1] == '\n')) { --len; }
    if (len == 0) return 0U;
    uint32_t h = parseModelCodeOrHash(s, len);
    if (isModelValidVehicle(h)) return h;
    // Fallback for >=7-digit numeric-only add-on vehicle model names (e.g. "2024911")
    uint32_t jh = joaatLowerSpan(s, len);
    if (jh != h && isModelValidVehicle(jh)) return jh;
    return 0U;
}

// Called only from the script thread. Never change the gameplay camera's
// follow mode or clear another script's focus or rendering state.

static bool validPlacement(const ScenePlacement& a) {
    for (int i = 0; i < 6; ++i)
        if (!std::isfinite(a.v[i]) || std::fabs(a.v[i]) > (i<3 ? 20000.f : 360.f)) return false;
    return a.model && a.kind>=1 && a.kind<=3;
}

static std::string captureScene() {
    if (!g_st.scene.empty() || g_st.pendingSpawnHash) return "BUSY";
    std::string text;
    unsigned n = 0;
    for (int entity : g_st.spoonerSpawned) {
        if (!entity || !callBool(d4off::DOES_ENTITY_EXIST,entity)) continue;
        if (++n>64) return "LIMIT";
        const ScrVec3 pos=callVec3(d4off::GET_ENTITY_COORDS,entity,1);
        const ScrVec3 rot=callVec3(d4off::GET_ENTITY_ROTATION,entity,2);
        int kind = callBool(d4off::IS_ENTITY_AN_OBJECT,entity)?1:
                   callBool(d4off::IS_ENTITY_A_VEHICLE,entity)?2:3;
        ScenePlacement a{kind,callU32(d4off::GET_ENTITY_MODEL,entity),{pos.x,pos.y,pos.z,rot.x,rot.y,rot.z}};
        if (!validPlacement(a)) return "INVALID";
        char buf[160];
        int len=std::snprintf(buf,sizeof(buf),"%d,%u,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f",
            kind,a.model,pos.x,pos.y,pos.z,rot.x,rot.y,rot.z);
        if (len<=0 || len>=static_cast<int>(sizeof(buf))) return "INVALID";
        if (!text.empty()) text+=';';
        text.append(buf,len);
    }
    return text.empty() ? "EMPTY" : "SCENE:"+text;
}

static bool parseScene(const std::string& data, std::vector<ScenePlacement>& items) {
    if (data.empty() || data.size()>8192 || data.back()==';') return false;
    size_t start=0;
    while (start<data.size()) {
        if (items.size()>=64) return false;
        size_t end=data.find(';',start);
        if (end==std::string::npos) end=data.size();
        if (end-start>120 || end==start) return false;
        ScenePlacement a{};
        int consumed=0;
        if (std::sscanf(data.c_str()+start,"%1d,%10u,%f,%f,%f,%f,%f,%f%n",
                        &a.kind,&a.model,&a.v[0],&a.v[1],&a.v[2],&a.v[3],&a.v[4],&a.v[5],&consumed)!=8 ||
            start+consumed!=end || !validPlacement(a)) return false;
        items.push_back(a);
        start=end+1;
    }
    return !items.empty();
}

static void finishScene(bool success) {
    if (g_st.sceneRequest) callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED,g_st.sceneRequest);
    if (success) {
        g_st.spoonerSpawned.insert(g_st.spoonerSpawned.end(),g_st.sceneNew.begin(),g_st.sceneNew.end());
    } else {
        for (int e:g_st.sceneNew) if (callBool(d4off::DOES_ENTITY_EXIST,e)) {
            int32_t h=e;
            callVoid(d4off::DELETE_ENTITY,ptrArg(&h));
        }
    }
    g_st.sceneRequest=0;
    g_st.sceneTicks=0;
    g_st.sceneResult=success?1:-1;
    g_st.scene.clear();
    g_st.sceneNew.clear();
    refreshContinuousFlag();
}

// One outstanding model and at most one entity per tick. Never wait on the game thread.
static void tickScene() {
    if (g_st.scene.empty()) return;
    if (isRespawnInProgress() || g_st.tpState || ++g_st.sceneTicks>240) { finishScene(false); return; }
    const ScenePlacement& a=g_st.scene[g_st.sceneNew.size()];
    uint32_t model=a.model;
    if (!g_st.sceneRequest) {
        if (!callBool(d4off::IS_MODEL_IN_CDIMAGE,model) || !callBool(d4off::IS_MODEL_VALID,model)
            || (a.kind==2 && isGen9StubVehicleHash(model))
            || (a.kind==2)!=callBool(d4off::IS_MODEL_A_VEHICLE,model)
            || (a.kind==3)!=callBool(d4off::IS_MODEL_A_PED,model)) { finishScene(false); return; }
        callVoid(d4off::REQUEST_MODEL,model);
        g_st.sceneRequest=model;
        return;
    }
    if (!callBool(d4off::HAS_MODEL_LOADED,model)) return;
    const auto x=f2u(a.v[0]),y=f2u(a.v[1]),z=f2u(a.v[2]);
    int e=0;
    if (a.kind==1) e=callInt(d4off::CREATE_OBJECT,model,x,y,z,0,1,0);
    else if (a.kind==2) e=callInt(d4off::CREATE_VEHICLE,model,x,y,z,f2u(a.v[5]),0,0,0);
    else e=callInt(d4off::CREATE_PED,4,model,x,y,z,f2u(a.v[5]),0,0);
    if (!e || !callBool(d4off::DOES_ENTITY_EXIST,e)) { finishScene(false); return; }
    callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY,e,1,1);
    callVoid(d4off::FREEZE_ENTITY_POSITION,e,1);
    callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET,e,x,y,z,0,0,0);
    callVoid(d4off::SET_ENTITY_ROTATION,e,f2u(a.v[3]),f2u(a.v[4]),f2u(a.v[5]),2,1);
    callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED,model);
    g_st.sceneRequest=0;
    g_st.sceneTicks=0;
    g_st.sceneNew.push_back(e);
    if (g_st.sceneNew.size()==g_st.scene.size()) finishScene(true);
}

static void stopTopDown() {
    const int cam = g_st.topDownCam;
    if (cam == -1) return;
    const bool wasRendered = g_st.topDownRendered;
    const bool wasConfirmed = g_st.topDownConfirmed;
    g_st.topDownCam = -1;
    g_st.topDownStartFrame = -1;
    g_st.topDownRendered = false;
    g_st.topDownConfirmed = false;
    if (g_gpThreadStarted.load(std::memory_order_acquire)) gpEnqueueEvent(EV_CAMERA_CHANGED);
    const int rend = callInt(d4off::GET_RENDERING_CAM);
    // Stop script-cam rendering when our cam is actively rendering, OR when we called
    // RENDER_SCRIPT_CAMS(1) before camManager::Update() switched ms_RenderedCamera (rend == -1),
    // ensuring main_persistent is always popped from camScriptDirector::m_ScriptIdsRendering
    // while NEVER disrupting another script's active camera (rend != -1 && rend != cam).
    if (rend == cam || (wasRendered && !wasConfirmed && rend == -1)) {
        callVoid(d4off::RENDER_SCRIPT_CAMS, 0, 0, 0, 1, 0, 0);
    }
    if (callBool(d4off::DOES_CAM_EXIST, cam)) {
        callVoid(d4off::SET_CAM_ACTIVE, cam, 0);
        callVoid(d4off::DESTROY_CAM, cam, 0);
    }
    refreshContinuousFlag();
}

static bool updateTopDown(int ped, bool opening, int frame = -1) {
    if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped) || isRespawnInProgress() ||
        isCutsceneOrSwitchActive() || g_st.cutState || g_st.freeCamHandle != -1 ||
        g_st.cinematicCamOn || callBool(d4off::IS_ENTITY_DEAD, ped, 0)) return false;
    int cam = g_st.topDownCam;
    if (!opening) {
        if (cam == -1 || !callBool(d4off::DOES_CAM_EXIST, cam)) return false;
        // CRITICAL: handleCommand("ext_topdown:1") runs inside hookedGtaThreadUpdate immediately
        // before tickContinuous(frame) on the SAME script frame, before camManager::Update() has
        // promoted our camera to ms_RenderedCamera. Skip the same-frame tick so we never destroy
        // the camera microseconds after creating it!
        if (frame >= 0 && g_st.topDownStartFrame >= 0 && frame == g_st.topDownStartFrame) {
            return true;
        }
        const int rend = callInt(d4off::GET_RENDERING_CAM);
        if (rend == cam) {
            g_st.topDownConfirmed = true;
        } else if (!g_st.topDownConfirmed) {
            // Another script camera already took rendering ownership -> yield cleanly
            if (rend != -1) return false;
            // Allow up to 6 frames for camManager::Update() to promote our script camera
            if (frame >= 0 && g_st.topDownStartFrame >= 0) {
                if (frame < g_st.topDownStartFrame) g_st.topDownStartFrame = frame;
                if ((frame - g_st.topDownStartFrame) > 6) return false;
            }
        } else {
            // Previously confirmed rendering, now another camera/cutscene took over -> yield cleanly
            return false;
        }
    }
    const ScrVec3 pos = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
    if (!std::isfinite(pos.x) || !std::isfinite(pos.y) || !std::isfinite(pos.z)) return false;

    float targetH = 34.0f;
    if (callBool(d4off::IS_PED_IN_ANY_VEHICLE, ped, 0)) {
        targetH = 46.0f;
        int v = callInt(d4off::GET_VEHICLE_PED_IS_IN, ped, 0);
        if (v && callBool(d4off::DOES_ENTITY_EXIST, v)) {
            float spd = callFloat(d4off::GET_ENTITY_SPEED, v);
            if (std::isfinite(spd) && spd > 0.0f) {
                float extra = spd * 0.4f;
                if (extra > 14.0f) extra = 14.0f;
                targetH += extra;
            }
        }
    }

    if (opening) {
        if (callInt(d4off::GET_RENDERING_CAM) != -1 || !callBool(d4off::IS_GAMEPLAY_CAM_RENDERING)) return false;
        cam = callInt(d4off::CREATE_CAM, ptrArg("DEFAULT_SCRIPTED_CAMERA"), 1);
        if (cam == -1 || !callBool(d4off::DOES_CAM_EXIST, cam)) return false;
        g_st.topDownCam = cam;
        g_st.topDownStartFrame = frame;
        g_st.topDownRendered = true;
        g_st.topDownConfirmed = false;
        g_st.topDownCurHeight = targetH;
        callVoid(d4off::SET_CAM_COORD, cam, f2u(pos.x), f2u(pos.y), f2u(pos.z + targetH));
        // -89.0 deg avoids exact -90.0 deg Euler gimbal lock (matches original GTA V / libd4trainer)
        callVoid(d4off::SET_CAM_ROT, cam, f2u(-89.0f), f2u(0.0f), f2u(0.0f), 2);
        callVoid(d4off::SET_CAM_FOV, cam, f2u(55.0f));
        callVoid(d4off::SET_CAM_ACTIVE, cam, 1);
        callVoid(d4off::RENDER_SCRIPT_CAMS, 1, 0, 0, 1, 0, 0);
        refreshContinuousFlag();
        return true;
    }

    g_st.topDownCurHeight += (targetH - g_st.topDownCurHeight) * 0.12f;
    callVoid(d4off::SET_CAM_COORD, cam, f2u(pos.x), f2u(pos.y), f2u(pos.z + g_st.topDownCurHeight));
    callVoid(d4off::SET_CAM_ROT, cam, f2u(-89.0f), f2u(0.0f), f2u(0.0f), 2);
    return true;
}

static bool validSpawnVehicle(int handle, uint32_t model) {
    return handle && callBool(d4off::DOES_ENTITY_EXIST, handle) &&
           callBool(d4off::IS_ENTITY_A_VEHICLE, handle) &&
           callU32(d4off::GET_ENTITY_MODEL, handle) == model;
}

static void finishSpawn(const char* failure = nullptr) {
    if (failure && g_st.pendingSpawnType == 6 && g_gpThreadStarted.load(std::memory_order_acquire))
        gpEnqueueEvent(EV_SPAWN_FAILED, static_cast<int>(g_st.pendingSpawnHash));
    if (failure) LOGE("Spawn type=%d model=%08x: %s", g_st.pendingSpawnType, g_st.pendingSpawnHash, failure);
    if (g_st.pendingSpawnHash) callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.pendingSpawnHash);
    g_st.pendingSpawnHash = 0;
    g_st.pendingSpawnType = 0;
    g_st.pendingSpawnFlags = 0;
    g_st.pendingSpawnHeritagePreset = 0;
    g_st.pendingSpawnTicks = 0;
    g_st.pendingCloneSrc = 0;
    g_st.spawnOwnerPed = 0;
    g_st.spawnOwnerModel = g_st.spawnPrevModel = 0;
    refreshContinuousFlag();
}

static std::string handleCommand(const std::string& rawCmd) {
    std::vector<std::string> p;
    splitArgs(rawCmd, p);
    if (p.empty()) return "ERR:empty";
    const std::string& op = p[0];

    int ped = callInt(d4off::PLAYER_PED_ID);
    int player = callInt(d4off::PLAYER_ID);
    if (op == "ext_topdown") {
        if (!toInt(p, 1, 0)) {
            stopTopDown();
            return "0|Top-Down View OFF";
        }
        if (!updateTopDown(ped, g_st.topDownCam == -1, g_st.lastFrame)) {
            stopTopDown();
            return "-2|Top-Down View unavailable";
        }
        return "0|Top-Down View ON";
    }
    if (op == "ext_topdown_state") return g_st.topDownCam == -1 ? "0" : "1";
    int veh = ped && callBool(d4off::DOES_ENTITY_EXIST, ped) ? getPlayerVeh(ped) : 0;

    // --- Aspect ratio live override ---
    if (op == "ext_set_aspect_ratio") {
        float r = toFloat(p, 1, 0.0f);
        if (r < 0.0f || r > 5.0f) r = 0.0f;
        g_st.aspectRatio.store(r, std::memory_order_release);
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        if (base) applyAspectRatioFast(base, r);
        return "OK";
    }

    // --- Spawn Settings Sync & Garage-Saveable Support (Items #1 & #5) ---
    if (op == "ext_sp_at_player") {
        g_st.spawnAtPlayerPos.store(toInt(p, 1, 0) != 0, std::memory_order_release);
        return "OK";
    }
    if (op == "ext_sp_persist_sync") {
        g_st.spawnPersistent.store(toInt(p, 1, 0) != 0, std::memory_order_release);
        return "OK";
    }
    if (op == "ext_spn_settings") {
        g_st.spnSpawnDynamic   = (toInt(p, 1, 0) != 0);
        g_st.spnFreezeOnMove   = (toInt(p, 2, 1) != 0);
        g_st.spnSpawnInvinc    = (toInt(p, 3, 0) != 0);
        g_st.spnSpawnStillPeds = (toInt(p, 4, 1) != 0);
        return "OK";
    }

    // --- Persistent Personal Vehicle (PV Options: Remember / TP Into / Bring) ---
    if (op == "ext_pv_set_dir") {
        if (rawCmd.size() > 15) {
            std::string newDir = rawCmd.substr(15);
            while (newDir.size() > 1 && newDir.back() == '/') newDir.pop_back();
            if (!newDir.empty() && newDir != g_st.pvDirPath) {
                g_st.pvDirPath = std::move(newDir);
                if (!g_st.pvHasSaved) {
                    g_st.pvLoadedOnce = false;
                }
            }
        }
        ensurePvLoaded();
        return "OK";
    }
    if (op == "ext_pv_remember") {
        ensurePvLoaded();
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return "NO_VEH";
        int targetV = getCurrentDrivenVeh(ped);
        if (!targetV) targetV = getPlayerVeh(ped);
        if (!targetV || !callBool(d4off::DOES_ENTITY_EXIST, targetV) ||
            !callBool(d4off::IS_ENTITY_A_VEHICLE, targetV)) {
            return "NO_VEH";
        }
        cancelPendingPvAction();
        if (g_st.pvLiveHandle != 0 && g_st.pvLiveHandle != targetV &&
            callBool(d4off::DOES_ENTITY_EXIST, g_st.pvLiveHandle)) {
            int32_t oldH = g_st.pvLiveHandle;
            callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, oldH, 0, 1);
            callVoid(d4off::SET_VEHICLE_AS_NO_LONGER_NEEDED, ptrArg(&oldH));
        }
        d4persist::SavedPersonalVehicleV1 snap{};
        if (!capturePersonalVehicle(targetV, snap)) return "NO_VEH";
        g_st.pvRec = snap;
        g_st.pvHasSaved = true;
        g_st.pvLiveHandle = targetV;
        g_st.pvWasInLiveVeh = (getCurrentDrivenVeh(ped) == targetV);
        if (callBool(d4off::DECOR_IS_REGISTERED_AS_TYPE, ptrArg("MPBitset"), 3)) {
            callVoid(d4off::DECOR_SET_INT, targetV, ptrArg("MPBitset"), 0);
        }
        callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, targetV, 1, 1);
        callVoid(d4off::SET_VEHICLE_HAS_BEEN_OWNED_BY_PLAYER, targetV, 1);
        callVoid(d4off::SET_VEHICLE_NEEDS_TO_BE_HOTWIRED, targetV, 0);
        callVoid(d4off::SET_VEHICLE_IS_STOLEN, targetV, 0);
        bool persisted = savePvRecordToDisk();
        refreshContinuousFlag();
        if (!persisted) {
            LOGE("PV: remembered in memory but disk persistence failed model=0x%08x handle=%d", snap.modelHash, targetV);
            return "SAVE_FAILED";
        }
        LOGI("PV: saved vehicle model=0x%08x plate='%s' handle=%d", snap.modelHash, snap.plateText, targetV);
        return "OK";
    }
    if (op == "ext_pv_bring") {
        ensurePvLoaded();
        if (!g_st.pvHasSaved || g_st.pvRec.modelHash == 0U) return "NO_PV";
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped) || isRespawnInProgress() || isCutsceneOrSwitchActive() ||
            callBool(d4off::IS_PLAYER_DEAD, player) || callBool(d4off::IS_ENTITY_DEAD, ped, 0)) {
            return "BUSY";
        }
        cancelPendingPvAction();
        int liveV = resolveLivePvHandle();
        if (liveV) {
            if (getCurrentDrivenVeh(ped) == liveV) {
                callVoid(d4off::SET_VEHICLE_FIXED, liveV);
                return "OK";
            }
            ScrVec3 sp{};
            float sh = 0.0f;
            computePvBringSpot(ped, g_st.pvRec.modelHash, sp, sh);
            callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(sp.x), f2u(sp.y), f2u(sp.z));
            callVoid(d4off::SET_ENTITY_VELOCITY, liveV, f2u(0.0f), f2u(0.0f), f2u(0.0f));
            callVoid(d4off::SET_VEHICLE_FORWARD_SPEED, liveV, f2u(0.0f));
            callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, liveV, f2u(sp.x), f2u(sp.y), f2u(sp.z), 0, 0, 0);
            callVoid(d4off::SET_ENTITY_HEADING, liveV, f2u(sh));
            if (!callBool(d4off::IS_THIS_MODEL_A_BOAT, g_st.pvRec.modelHash) &&
                !callBool(d4off::IS_THIS_MODEL_A_HELI, g_st.pvRec.modelHash) &&
                !callBool(d4off::IS_THIS_MODEL_A_PLANE, g_st.pvRec.modelHash)) {
                callVoid(d4off::SET_VEHICLE_ON_GROUND_PROPERLY, liveV, f2u(5.0f));
            }
            callVoid(d4off::SET_VEHICLE_FIXED, liveV);
            callVoid(d4off::SET_VEHICLE_DOORS_LOCKED, liveV, 1);
            callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, liveV, 1, 1);
            g_st.pvRec.posX = sp.x;
            g_st.pvRec.posY = sp.y;
            g_st.pvRec.posZ = sp.z;
            g_st.pvRec.heading = sh;
            g_st.pvRec.hasPos = 1;
            savePvRecordToDisk();
            return "OK";
        }
        uint32_t mh = g_st.pvRec.modelHash;
        if (!callBool(d4off::IS_MODEL_IN_CDIMAGE, mh) || !callBool(d4off::IS_MODEL_VALID, mh) ||
            !callBool(d4off::IS_MODEL_A_VEHICLE, mh)) {
            return "MODEL_MISSING";
        }
        callVoid(d4off::REQUEST_MODEL, mh);
        if (callBool(d4off::HAS_MODEL_LOADED, mh)) {
            ScrVec3 sp{};
            float sh = 0.0f;
            computePvBringSpot(ped, mh, sp, sh);
            int spawned = spawnAndRestorePv(ped, sp, sh, false);
            callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, mh);
            return spawned ? "OK" : "ERR:SPAWN_FAIL";
        }
        g_st.pvPendingAction = 2;
        g_st.pvPendingTicks = 0;
        g_st.pvPendingWaitTp = false;
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pv_tp_to") {
        ensurePvLoaded();
        if (!g_st.pvHasSaved || g_st.pvRec.modelHash == 0U) return "NO_PV";
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped) || isRespawnInProgress() || isCutsceneOrSwitchActive() ||
            callBool(d4off::IS_PLAYER_DEAD, player) || callBool(d4off::IS_ENTITY_DEAD, ped, 0)) {
            return "BUSY";
        }
        cancelPendingPvAction();
        int liveV = resolveLivePvHandle();
        if (liveV) {
            if (getCurrentDrivenVeh(ped) == liveV) return "OK";
            ScrVec3 curP = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
            ScrVec3 vp = callVec3(d4off::GET_ENTITY_COORDS, liveV, 1);
            float vh = callFloat(d4off::GET_ENTITY_HEADING, liveV);
            float dx = vp.x - curP.x, dy = vp.y - curP.y, dz = vp.z - curP.z;
            if ((dx * dx + dy * dy + dz * dz) >= 14400.0f) {
                int curV = getCurrentDrivenVeh(ped);
                if (curV && curV != liveV) {
                    callVoid(d4off::CLEAR_PED_TASKS_IMMEDIATELY, ped);
                }
                if (startSafeTeleport(ped, vp.x, vp.y, vp.z + 1.0f, vh, false, false)) {
                    g_st.pvPendingSeatAfterTp = true;
                    refreshContinuousFlag();
                    return "OK";
                }
            }
            int curV = getCurrentDrivenVeh(ped);
            if (curV && curV != liveV) {
                callVoid(d4off::CLEAR_PED_TASKS_IMMEDIATELY, ped);
            }
            callVoid(d4off::SET_VEHICLE_DOORS_LOCKED, liveV, 1);
            callVoid(d4off::SET_VEHICLE_FIXED, liveV);
            callVoid(d4off::SET_PED_INTO_VEHICLE, ped, liveV, -1);
            g_st.pvWasInLiveVeh = true;
            return "OK";
        }
        uint32_t mh = g_st.pvRec.modelHash;
        if (!callBool(d4off::IS_MODEL_IN_CDIMAGE, mh) || !callBool(d4off::IS_MODEL_VALID, mh) ||
            !callBool(d4off::IS_MODEL_A_VEHICLE, mh)) {
            return "MODEL_MISSING";
        }
        callVoid(d4off::REQUEST_MODEL, mh);
        ScrVec3 curP = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        float curH = callFloat(d4off::GET_ENTITY_HEADING, ped);
        bool needLongTp = false;
        if (g_st.pvRec.hasPos) {
            float dx = g_st.pvRec.posX - curP.x;
            float dy = g_st.pvRec.posY - curP.y;
            if ((dx * dx + dy * dy) >= 6400.0f) {
                needLongTp = true;
            }
        }
        if (needLongTp) {
            if (getCurrentDrivenVeh(ped) != 0) {
                callVoid(d4off::CLEAR_PED_TASKS_IMMEDIATELY, ped);
            }
            if (startSafeTeleport(ped, g_st.pvRec.posX, g_st.pvRec.posY, g_st.pvRec.posZ + 0.5f,
                                  g_st.pvRec.heading, false, false)) {
                g_st.pvPendingAction = 1;
                g_st.pvPendingTicks = 0;
                g_st.pvPendingWaitTp = true;
                refreshContinuousFlag();
                return "OK";
            }
        }
        if (callBool(d4off::HAS_MODEL_LOADED, mh)) {
            ScrVec3 sp = g_st.pvRec.hasPos
                ? ScrVec3(g_st.pvRec.posX, g_st.pvRec.posY, g_st.pvRec.posZ + 0.15f)
                : curP;
            float sh = g_st.pvRec.hasPos ? g_st.pvRec.heading : curH;
            float gz = sp.z;
            if (callBool(d4off::GET_GROUND_Z_FOR_3D_COORD, f2u(sp.x), f2u(sp.y), f2u(sp.z + 2.0f), ptrArg(&gz), 0, 0)) {
                if (std::fabs(gz - sp.z) < 6.0f) {
                    sp.z = std::max(sp.z, gz + 0.35f);
                }
            }
            int spawned = spawnAndRestorePv(ped, sp, sh, true);
            callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, mh);
            return spawned ? "OK" : "ERR:SPAWN_FAIL";
        }
        g_st.pvPendingAction = 1;
        g_st.pvPendingTicks = 0;
        g_st.pvPendingWaitTp = false;
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_noragdoll_sync") {
        g_st.noRagdollOn = (toInt(p, 1, 0) != 0);
        return "OK";
    }
    if (op == "ext_seatbelt_sync") {
        bool on = (toInt(p, 1, 0) != 0);
        g_st.seatbeltOn = on;
        if (ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
            if (on) {
                callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 32, 0);
                callVoid(d4off::SET_PED_CAN_BE_KNOCKED_OFF_VEHICLE, ped, 1);
                callVoid(d4off::SET_PED_CAN_BE_DRAGGED_OUT, ped, 0);
                callVoid(d4off::SET_PED_STAY_IN_VEHICLE_WHEN_JACKED, ped, 1);
                if (callBool(d4off::IS_PED_IN_ANY_VEHICLE, ped, 0)) {
                    callVoid(d4off::SET_PED_RAGDOLL_ON_COLLISION, ped, 0);
                    callVoid(d4off::SET_PED_CAN_RAGDOLL, ped, 0);
                    callVoid(d4off::SET_PED_CAN_RAGDOLL_FROM_PLAYER_IMPACT, ped, 0);
                    g_st.seatbeltBlockedRagdoll = true;
                }
            } else {
                callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 32, 1);
                callVoid(d4off::SET_PED_CAN_BE_KNOCKED_OFF_VEHICLE, ped, 0);
                callVoid(d4off::SET_PED_CAN_BE_DRAGGED_OUT, ped, 1);
                callVoid(d4off::SET_PED_STAY_IN_VEHICLE_WHEN_JACKED, ped, 0);
                if (g_st.seatbeltBlockedRagdoll) {
                    if (!g_st.noRagdollOn) {
                        callVoid(d4off::SET_PED_RAGDOLL_ON_COLLISION, ped, 1);
                        callVoid(d4off::SET_PED_CAN_RAGDOLL, ped, 1);
                        callVoid(d4off::SET_PED_CAN_RAGDOLL_FROM_PLAYER_IMPACT, ped, 1);
                    }
                    g_st.seatbeltBlockedRagdoll = false;
                }
            }
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_spawn_pending") {
        if (g_st.pendingSpawnType == 6) return "BUSY";
        if (ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
            int curV = getCurrentDrivenVeh(ped);
            int refEnt = curV ? curV : ped;
            g_st.spawnSnapPos = callVec3(d4off::GET_ENTITY_COORDS, refEnt, 1);
            g_st.spawnSnapHdg = callFloat(d4off::GET_ENTITY_HEADING, refEnt);
            g_st.spawnPrevVeh = curV;
            snapshotVehiclePoolPtrs(g_gtavBase.load(std::memory_order_acquire));
            g_st.spawnWatchFrames = 120;
            g_st.spawnSettleFrames = 0;
            refreshContinuousFlag();
        }
        return "OK";
    }
    if (op == "ext_veh_make_saveable") {
        if (!veh) return "NO_VEH";
        makeVehicleGarageSaveable(veh, true);
        return "OK";
    }
    if (op == "ext_veh_is_valid") {
        if (p.size() < 2) return "0";
        return resolveValidVehicleHash(p[1].c_str(), p[1].size()) != 0U ? "1" : "0";
    }
    if (op == "ext_veh_filter_models") {
        if (p.size() < 2) return "OK:";
        const std::string& csv = p[1];
        std::string out;
        out.reserve(3 + csv.size() / 6 + 16);
        out.append("OK:");
        size_t pos = 0;
        const size_t n = csv.size();
        while (pos <= n) {
            size_t comma = csv.find(',', pos);
            size_t end = (comma == std::string::npos) ? n : comma;
            out.push_back(resolveValidVehicleHash(csv.data() + pos, end - pos) != 0U ? '1' : '0');
            if (comma == std::string::npos) break;
            pos = comma + 1;
        }
        return out;
    }
    if (op == "ext_veh_spawn_hash") {
        if (p.size() < 2) return "INVALID_MODEL";
        uint32_t rawH = parseModelCodeOrHash(p[1].c_str(), p[1].size());
        if (isGen9StubVehicleHash(rawH)) return "GEN9_STUB";
        uint32_t h = resolveValidVehicleHash(p[1].c_str(), p[1].size());
        if (h == 0U) return "INVALID_MODEL";
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return "NO_PED";
        if (g_st.pendingSpawnHash || isRespawnInProgress() || isCutsceneOrSwitchActive()) return "BUSY";
        uint32_t flags = static_cast<uint32_t>(toInt(p, 2, 1));
        if ((flags & 1U) && callInt(d4off::GET_VEHICLE_MODEL_NUMBER_OF_SEATS, h) <= 0) return "NO_SEAT";
        g_st.spawnOwnerPed = ped;
        g_st.spawnOwnerModel = callU32(d4off::GET_ENTITY_MODEL, ped);
        g_st.spawnPrevVeh = getCurrentDrivenVeh(ped);
        g_st.spawnPrevModel = g_st.spawnPrevVeh ? callU32(d4off::GET_ENTITY_MODEL, g_st.spawnPrevVeh) : 0;
        g_st.spawnWatchFrames = 0;
        g_st.spawnSettleFrames = g_st.spawnSettleVeh = 0;
        g_st.spawnSettleModel = 0;
        callVoid(d4off::REQUEST_MODEL, h);
        g_st.pendingSpawnHash = h;
        g_st.pendingSpawnType = 6;
        g_st.pendingSpawnFlags = flags;
        g_st.pendingSpawnTicks = 0;
        refreshContinuousFlag();
        return "OK";
    }

    // --- Low Memory Mode live toggle (0=Off, 1=Balanced, 2=Aggressive; NEVER restricts population!) ---
    if (op == "ext_low_mem") {
        int modeVal = toInt(p, 1, 0);
        g_lowMem.setMode(modeVal);
        refreshContinuousFlag();
        return "OK";
    }

    // --- Vehicle Doors & Parts ---
    if (op == "ext_veh_door_state") {
        return queryDoorStateStr(ped);
    }
    if (op == "ext_veh_door_toggle") {
        if (!veh) return "NO_VEH";
        int idx = toInt(p, 1, 0);
        float ang = callFloat(d4off::GET_VEHICLE_DOOR_ANGLE_RATIO, veh, idx);
        if (ang > 0.10f) callVoid(d4off::SET_VEHICLE_DOOR_SHUT, veh, idx, 0);
        else callVoid(d4off::SET_VEHICLE_DOOR_OPEN, veh, idx, 0, 0);
        return queryDoorStateStr(ped);
    }
    if (op == "ext_veh_door_open") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_DOOR_OPEN, veh, toInt(p, 1, 0), 0, 0);
        return queryDoorStateStr(ped);
    }
    if (op == "ext_veh_door_close") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_DOOR_SHUT, veh, toInt(p, 1, 0), 0);
        return queryDoorStateStr(ped);
    }
    if (op == "ext_veh_door_break") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_CAN_BE_VISIBLY_DAMAGED, veh, 1);
        callVoid(d4off::SET_VEHICLE_DOOR_BROKEN, veh, toInt(p, 1, 0), 0);
        return queryDoorStateStr(ped);
    }
    if (op == "ext_veh_doors_open_all") {
        if (!veh) return "NO_VEH";
        for (int i = 0; i <= 5; ++i) callVoid(d4off::SET_VEHICLE_DOOR_OPEN, veh, i, 0, 0);
        return queryDoorStateStr(ped);
    }
    if (op == "ext_veh_doors_close_all") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_DOORS_SHUT, veh, 0);
        return queryDoorStateStr(ped);
    }
    if (op == "ext_veh_doors_lock") {
        if (!veh) return "NO_VEH";
        int lockVal = toInt(p, 1, -1);
        if (lockVal < 0) {
            int cur = callInt(d4off::GET_VEHICLE_DOOR_LOCK_STATUS, veh);
            lockVal = (cur >= 2) ? 0 : 1;
        }
        callVoid(d4off::SET_VEHICLE_DOORS_LOCKED, veh, lockVal ? 2 : 1);
        return queryDoorStateStr(ped);
    }
    if (op == "ext_veh_bumper_break") {
        if (!veh) return "NO_VEH";
        int isRear = toInt(p, 1, 0);
        callVoid(d4off::SET_VEHICLE_CAN_BE_VISIBLY_DAMAGED, veh, 1);
        const char* boneName = isRear ? "bumper_r" : "bumper_f";
        int boneIdx = callInt(d4off::GET_ENTITY_BONE_INDEX_BY_NAME, veh, ptrArg(boneName));
        ScrVec3 localOff(0.0f, isRear ? -2.2f : 2.2f, -0.15f);
        if (boneIdx >= 0) {
            ScrVec3 wb = callVec3(d4off::GET_WORLD_POSITION_OF_ENTITY_BONE, veh, boneIdx);
            localOff = callVec3(d4off::GET_OFFSET_FROM_ENTITY_GIVEN_WORLD_COORDS, veh, f2u(wb.x), f2u(wb.y), f2u(wb.z));
        } else {
            uint32_t mdl = callU32(d4off::GET_ENTITY_MODEL, veh);
            ScrVec3 mn{}, mx{};
            callVoid(d4off::GET_MODEL_DIMENSIONS, mdl, ptrArg(&mn), ptrArg(&mx));
            localOff.y = isRear ? mn.y : mx.y;
            localOff.z = mn.z * 0.35f;
        }
        static const float kXOff[5] = { 0.0f, -0.45f, 0.45f, -0.25f, 0.25f };
        for (int k = 0; k < 5; ++k) {
            callVoid(d4off::SET_VEHICLE_DAMAGE, veh,
                     f2u(localOff.x + kXOff[k]), f2u(localOff.y), f2u(localOff.z),
                     f2u(3200.0f), f2u(180.0f), 1);
        }
        return queryDoorStateStr(ped);
    }
    if (op == "ext_veh_windows_down") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::ROLL_DOWN_WINDOWS, veh);
        return "OK";
    }
    if (op == "ext_veh_windows_up") {
        if (!veh) return "NO_VEH";
        for (int w = 0; w < 4; ++w) callVoid(d4off::ROLL_UP_WINDOW, veh, w);
        return "OK";
    }
    if (op == "ext_veh_windows_smash") {
        if (!veh) return "NO_VEH";
        for (int w = 0; w < 8; ++w) callVoid(d4off::SMASH_VEHICLE_WINDOW, veh, w);
        return "OK";
    }
    if (op == "ext_veh_windows_fix") {
        if (!veh) return "NO_VEH";
        for (int w = 0; w < 8; ++w) callVoid(d4off::FIX_VEHICLE_WINDOW, veh, w);
        return "OK";
    }
    if (op == "ext_veh_windscreen_pop") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::POP_OUT_VEHICLE_WINDSCREEN, veh);
        return "OK";
    }
    if (op == "ext_veh_roof_toggle") {
        if (!veh) return "NO_VEH";
        int rs = callInt(d4off::GET_CONVERTIBLE_ROOF_STATE, veh);
        if (rs == 0 || rs == 3) callVoid(d4off::LOWER_CONVERTIBLE_ROOF, veh, 0);
        else callVoid(d4off::RAISE_CONVERTIBLE_ROOF, veh, 0);
        return queryDoorStateStr(ped);
    }
    if (op == "ext_veh_fix_all") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_FIXED, veh);
        callVoid(d4off::SET_VEHICLE_DEFORMATION_FIXED, veh);
        callVoid(d4off::SET_VEHICLE_DIRT_LEVEL, veh, f2u(0.0f));
        return queryDoorStateStr(ped);
    }
    if (op == "ext_veh_extra_toggle") {
        if (!veh) return "NO_VEH";
        int ex = toInt(p, 1, 1);
        if (!callBool(d4off::DOES_EXTRA_EXIST, veh, ex)) return "NONE";
        bool on = callBool(d4off::IS_VEHICLE_EXTRA_TURNED_ON, veh, ex);
        callVoid(d4off::SET_VEHICLE_EXTRA, veh, ex, on ? 1 : 0);
        return queryDoorStateStr(ped);
    }
    if (op == "ext_veh_engine_toggle") {
        if (!veh) return "NO_VEH";
        bool on = callBool(d4off::GET_IS_VEHICLE_ENGINE_RUNNING, veh);
        callVoid(d4off::SET_VEHICLE_ENGINE_ON, veh, on ? 0 : 1, 1, 1);
        return queryDoorStateStr(ped);
    }
    if (op == "ext_veh_tyre_burst") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_TYRES_CAN_BURST, veh, 1);
        int tyres[6] = {0, 1, 2, 3, 4, 5};
        for (int t : tyres) callVoid(d4off::SET_VEHICLE_TYRE_BURST, veh, t, 1, f2u(1000.0f));
        return "OK";
    }
    if (op == "ext_veh_tyre_fix") {
        if (!veh) return "NO_VEH";
        for (int t = 0; t < 8; ++t) callVoid(d4off::SET_VEHICLE_TYRE_FIXED, veh, t);
        return "OK";
    }
    if (op == "ext_veh_interior_light") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_INTERIORLIGHT, veh, toInt(p, 1, 1));
        return "OK";
    }
    if (op == "ext_veh_siren") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_SIREN, veh, toInt(p, 1, 1));
        return "OK";
    }
    if (op == "ext_veh_indicators") {
        if (!veh) return "NO_VEH";
        int mode = toInt(p, 1, 0);
        callVoid(d4off::SET_VEHICLE_INDICATOR_LIGHTS, veh, 1, (mode == 1 || mode == 3) ? 1 : 0);
        callVoid(d4off::SET_VEHICLE_INDICATOR_LIGHTS, veh, 0, (mode == 2 || mode == 3) ? 1 : 0);
        return "OK";
    }
    if (op == "ext_veh_flip_upright") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_ON_GROUND_PROPERLY, veh, f2u(5.0f));
        return "OK";
    }
    if (op == "ext_veh_instant_stop") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_FORWARD_SPEED, veh, f2u(0.0f));
        callVoid(d4off::SET_ENTITY_VELOCITY, veh, f2u(0.0f), f2u(0.0f), f2u(0.0f));
        return "OK";
    }
    if (op == "ext_veh_nitro_boost") {
        if (!veh) return "NO_VEH";
        float curSpd = callFloat(d4off::GET_ENTITY_SPEED, veh);
        callVoid(d4off::SET_VEHICLE_FORWARD_SPEED, veh, f2u(std::max(curSpd + 28.0f, 45.0f)));
        return "OK";
    }
    if (op == "ext_hud_sync") {
        // ext_hud_sync:<speedoOn>:<nitroOn>:<level>:<colorIdx>:<ctrlMode>[:<gpMask>[:<cfgSeq>]]
        D4NitroHudShm* shm = ensureNitroHudShm();
        uint32_t pktCfgSeq = static_cast<uint32_t>(toInt(p, 7, 0));
        uint32_t shmSeq = shm ? shm->cfgSeq : 0U;
        if (pktCfgSeq != 0U) {
            // Ignore stale out-of-order ONEWAY Binder packets when a newer config is already applied or in SHM!
            // Still allow reset if :trainer restarted (shmSeq == pktCfgSeq).
            if (pktCfgSeq < g_st.nitroLastCfgSeq && shmSeq != pktCfgSeq) {
                return "OK";
            }
            g_st.nitroLastCfgSeq = (shmSeq > pktCfgSeq) ? shmSeq : pktCfgSeq;
        }
        bool newSpeedo = (toInt(p, 1, 0) != 0);
        bool newNitro  = (toInt(p, 2, 0) != 0);
        int  newLevel  = std::clamp(toInt(p, 3, 0), 0, 4);
        int  newColor  = std::clamp(toInt(p, 4, 0), 0, 8);
        int  newCtrl   = (toInt(p, 5, 0) != 0) ? 1 : 0;
        uint32_t newGpMask = static_cast<uint32_t>(toInt(p, 6, static_cast<int>(GP_L3)));
        // When SHM carries an authoritative :trainer config (shmSeq != 0 && shmSeq >= pktCfgSeq),
        // always read directly from SHM (including valid all-zero OFF state!) and never overwrite SHM back.
        bool readFromShm = (shm && shmSeq != 0U && shmSeq >= pktCfgSeq);
        if (readFromShm) {
            uint32_t scfg = shm->nitroConfig;
            newSpeedo = (shm->wantTelemetry & 1U) != 0U;
            newNitro  = (shm->wantTelemetry & 2U) != 0U;
            newLevel  = std::clamp(static_cast<int>(scfg & 7U), 0, 4);
            newColor  = std::clamp(static_cast<int>((scfg >> 3) & 0xFU), 0, 8);
            newCtrl   = ((scfg >> 8) & 1U) ? 1 : 0;
            newGpMask = shm->nitroGpMask;
        }
        bool wasNitro  = g_st.nitroOn;
        int  oldCtrl   = g_st.nitroCtrlMode;
        g_st.speedoHudOn   = newSpeedo;
        g_st.nitroOn       = newNitro;
        g_st.nitroLevel    = newLevel;
        g_st.nitroColorIdx = newColor;
        g_st.nitroCtrlMode = newCtrl;
        g_nitroFxColorRgb.store(kNitroColorsRgb[newColor], std::memory_order_release);
        g_gpCfg.nitroMask.store(newGpMask, std::memory_order_relaxed);
        if (!newNitro) {
            g_gpCfg.nitroArmed.store(false, std::memory_order_relaxed);
            g_gpCfg.nitroHeld.store(false, std::memory_order_relaxed);
        }
        if (shm && !readFromShm && shmSeq == 0U) {
            shm->wantTelemetry = (newSpeedo ? 1U : 0U) | (newNitro ? 2U : 0U);
            shm->nitroConfig = static_cast<uint32_t>(newLevel & 7) |
                               (static_cast<uint32_t>(newColor & 0xF) << 3) |
                               (newNitro ? (1U << 7) : 0U) |
                               (newCtrl ? (1U << 8) : 0U);
            shm->nitroGpMask = newGpMask;
        }
        uint32_t syncSeq = (shm ? shm->nitroToggleSeq : 0U) + g_gpCfg.nitroToggleSeq.load(std::memory_order_acquire);
        if (wasNitro && !newNitro) {
            resetNitroSession(true);
            g_st.nitroLastToggleSeq = syncSeq;
        } else if (newNitro && !wasNitro) {
            g_st.nitroCharge = 1.0f;
            g_st.nitroToggleLatched = false;
            g_st.nitroWaitRelease = false;
            g_st.nitroLastToggleSeq = syncSeq;
            g_st.nitroPtfxReqFrame = -200;
            if (shm) {
                __atomic_store_n(&shm->nitroPressed, 0U, __ATOMIC_RELEASE);
                shm->nitroToggleOn = 0U;
            }
        }
        if (newCtrl != oldCtrl || newCtrl == 0) {
            g_st.nitroToggleLatched = false;
            g_st.nitroLastToggleSeq = syncSeq;
            if (shm) shm->nitroToggleOn = 0U;
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_inf_rocket") {
        g_st.vehInfRocketOn = (toInt(p, 1, 0) != 0);
        if (g_st.vehInfRocketOn) {
            g_st.nitroCharge = 1.0f;
            g_st.nitroRechargeDelay = 0.0f;
            g_st.nitroWaitRelease = false;
            if (g_nitroShm) g_nitroShm->nitroCharge = 1.0f;
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_rainbow_neon") {
        g_st.rainbowNeonOn = (toInt(p, 1, 0) != 0);
        if (g_st.rainbowNeonOn) tickRainbowNeon(getCurrentDrivenVeh(ped),g_st.lastFrame);
        else restoreNeon();
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_reduce_grip") {
        g_st.vehReduceGripOn = (toInt(p, 1, 0) != 0);
        if (g_st.vehReduceGripOn) {
            if (veh) tickDriftAndSlidy(0, veh);
        } else if (!g_st.vehSlidyTyresOn) {
            restoreDriftOnVeh(veh ? veh : g_st.lastDriftVeh);
            g_st.lastDriftVeh = 0;
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_slidy") {
        g_st.vehSlidyTyresOn = (toInt(p, 1, 0) != 0);
        if (g_st.vehSlidyTyresOn) {
            if (veh) tickDriftAndSlidy(0, veh);
        } else if (!g_st.vehReduceGripOn) {
            restoreDriftOnVeh(veh ? veh : g_st.lastDriftVeh);
            g_st.lastDriftVeh = 0;
        } else if (veh) {
            callVoid(d4off::SET_VEHICLE_REDUCE_GRIP, veh, 0);
            callVoid(d4off::SET_VEHICLE_REDUCE_GRIP_LEVEL, veh, 0);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_tp_closest") {
        if (!ped) return "NO_PED";
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        int curV = getCurrentDrivenVeh(ped);
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        int bestVeh = findClosestVehiclePool(base, me, 250.0f, curV, true);
        if (!bestVeh) return "NO_NEARBY_VEH";
        callVoid(d4off::SET_VEHICLE_DOORS_LOCKED, bestVeh, 1);
        int drv = callInt(d4off::GET_PED_IN_VEHICLE_SEAT, bestVeh, -1);
        if (drv && drv != ped && callBool(d4off::DOES_ENTITY_EXIST, drv)) {
            callVoid(d4off::CLEAR_PED_TASKS_IMMEDIATELY, drv);
            ScrVec3 outPt = callVec3(d4off::GET_OFFSET_FROM_ENTITY_IN_WORLD_COORDS, bestVeh, f2u(-2.6f), f2u(0.0f), f2u(0.3f));
            callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, drv, f2u(outPt.x), f2u(outPt.y), f2u(outPt.z), 0, 0, 0);
        }
        callVoid(d4off::SET_PED_INTO_VEHICLE, ped, bestVeh, -1);
        return "OK";
    }
    if (op == "ext_veh_cruise") {
        g_st.cruiseOn = (toInt(p, 1, 0) != 0);
        if (g_st.cruiseOn) {
            int curV = getCurrentDrivenVeh(ped);
            g_st.cruiseVeh = curV;
            if (curV) {
                ScrVec3 vel = callVec3(d4off::GET_ENTITY_VELOCITY, curV);
                ScrVec3 fwd = callVec3(d4off::GET_ENTITY_FORWARD_VECTOR, curV);
                float fwdSpd = vel.x * fwd.x + vel.y * fwd.y + vel.z * fwd.z;
                g_st.cruiseSpeed = (fwdSpd >= 1.5f) ? fwdSpd : 0.0f;
            } else {
                g_st.cruiseSpeed = 0.0f;
            }
        } else {
            g_st.cruiseVeh = 0;
            g_st.cruiseSpeed = 0.0f;
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_tow") {
        bool on = (toInt(p, 1, 0) != 0);
        g_st.towModeOn = on;
        g_st.towPrevHorn = false;
        if (on) {
            int curV = getCurrentDrivenVeh(ped);
            if (curV) {
                attachNearestTowVehicle(g_gtavBase.load(std::memory_order_acquire), curV);
            }
        } else {
            detachTowedVehicle();
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_childlocks") {
        bool on = (toInt(p, 1, 0) != 0);
        g_st.childLocksOn = on;
        int curV = getCurrentDrivenVeh(ped);
        if (on) {
            if (curV) {
                g_st.childLocksVeh = curV;
                callVoid(d4off::SET_VEHICLE_DOORS_SHUT, curV, 0);
                callVoid(d4off::SET_VEHICLE_DOORS_LOCKED, curV, 4);
            }
        } else {
            restoreChildLocks(curV);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_mass") {
        bool on = (toInt(p, 1, 0) != 0);
        g_st.increasedMassOn = on;
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        if (on) {
            int curV = getCurrentDrivenVeh(ped);
            if (curV) tickIncreasedMass(0, base, curV);
        } else {
            restoreVehicleMass(base);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_water") {
        bool on = (toInt(p, 1, 0) != 0);
        g_st.driveOnWaterOn = on;
        if (!on) {
            cleanupWaterPlatform();
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_jump") {
        g_st.vehJumpMode = std::max(0, std::min(2, toInt(p, 1, 0)));
        g_st.vehJumpPrevHorn = false;
        g_st.vehJumpCooldown = 0;
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pl_forcefield") {
        g_st.forcefieldMode = std::max(0, std::min(2, toInt(p, 1, 0)));
        if (ped) applyPlayerProofs(ped);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pl_burn") {
        bool on = (toInt(p, 1, 0) != 0);
        g_st.burnModeOn = on;
        if (ped) {
            applyPlayerProofs(ped);
            if (!on) stopBurnModeFx(ped);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pl_underwater") {
        bool on = (toInt(p, 1, 0) != 0);
        g_st.walkUnderwaterOn = on;
        if (ped) {
            applyWaterBreathState(ped);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pl_ignored") {
        bool on = (toInt(p, 1, 0) != 0);
        g_st.ignoredByAllOn = on;
        syncPoliceIgnoreAndDispatch(player);
        callVoid(d4off::SET_EVERYONE_IGNORE_PLAYER, player, on ? 1 : 0);
        syncPedestrianIgnore(player, on);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pl_ignore_ped") {
        bool on = (toInt(p, 1, 0) != 0);
        g_st.ignorePedOn = on;
        syncPedestrianIgnore(player, on);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pl_never_wanted") {
        bool on = (toInt(p, 1, 0) != 0);
        g_st.neverWantedOn = on;
        if (on) {
            g_st.freezeWantedOn = false;
            g_st.frozenWantedLevel = 0;
            callVoid(d4off::SET_MAX_WANTED_LEVEL, 0);
            callVoid(d4off::SET_WANTED_LEVEL_MULTIPLIER, f2u(0.0f));
            syncPoliceIgnoreAndDispatch(player);
            callVoid(d4off::CLEAR_PLAYER_WANTED_LEVEL, player);
            callVoid(d4off::SET_PLAYER_WANTED_LEVEL, player, 0, 0);
            callVoid(d4off::SET_PLAYER_WANTED_LEVEL_NOW, player, 0);
        } else if (!g_st.freezeWantedOn) {
            callVoid(d4off::SET_MAX_WANTED_LEVEL, 5);
            callVoid(d4off::SET_WANTED_LEVEL_MULTIPLIER, f2u(1.0f));
            syncPoliceIgnoreAndDispatch(player);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pl_freeze_wanted") {
        bool on = (toInt(p, 1, 0) != 0);
        if (on) {
            g_st.neverWantedOn = false;
            int cur = callInt(d4off::GET_PLAYER_WANTED_LEVEL, player);
            if (cur < 0) cur = 0;
            if (cur > 5) cur = 5;
            g_st.frozenWantedLevel = cur;
            g_st.freezeWantedOn = true;
            callVoid(d4off::SET_MAX_WANTED_LEVEL, cur);
            callVoid(d4off::SET_WANTED_LEVEL_MULTIPLIER, f2u(0.0f));
            syncPoliceIgnoreAndDispatch(player);
            if (cur == 0) {
                callVoid(d4off::CLEAR_PLAYER_WANTED_LEVEL, player);
                callVoid(d4off::SET_PLAYER_WANTED_LEVEL, player, 0, 0);
                callVoid(d4off::SET_PLAYER_WANTED_LEVEL_NOW, player, 0);
            } else {
                callVoid(d4off::SUPPRESS_LOSING_WANTED_LEVEL_IF_HIDDEN_THIS_FRAME, player);
            }
            refreshContinuousFlag();
            return "OK:" + std::to_string(cur);
        } else {
            g_st.freezeWantedOn = false;
            if (!g_st.neverWantedOn) {
                callVoid(d4off::SET_MAX_WANTED_LEVEL, 5);
                callVoid(d4off::SET_WANTED_LEVEL_MULTIPLIER, f2u(1.0f));
                syncPoliceIgnoreAndDispatch(player);
            }
            refreshContinuousFlag();
            return "OK:0";
        }
    }
    if (op == "ext_pl_wanted") {
        int lvl = toInt(p, 1, 0);
        if (lvl < 0) lvl = 0;
        if (lvl > 5) lvl = 5;
        if (lvl > 0 && g_st.neverWantedOn) {
            g_st.neverWantedOn = false;
            callVoid(d4off::SET_MAX_WANTED_LEVEL, 5);
            callVoid(d4off::SET_WANTED_LEVEL_MULTIPLIER, f2u(1.0f));
            syncPoliceIgnoreAndDispatch(player);
        }
        if (g_st.freezeWantedOn) {
            g_st.frozenWantedLevel = lvl;
            callVoid(d4off::SET_MAX_WANTED_LEVEL, lvl);
            callVoid(d4off::SET_WANTED_LEVEL_MULTIPLIER, f2u(0.0f));
            syncPoliceIgnoreAndDispatch(player);
            if (lvl == 0) {
                callVoid(d4off::CLEAR_PLAYER_WANTED_LEVEL, player);
            }
            callVoid(d4off::SET_PLAYER_WANTED_LEVEL, player, lvl, 0);
            callVoid(d4off::SET_PLAYER_WANTED_LEVEL_NOW, player, 0);
            if (lvl > 0) {
                callVoid(d4off::SUPPRESS_LOSING_WANTED_LEVEL_IF_HIDDEN_THIS_FRAME, player);
            }
        } else {
            if (lvl == 0) {
                callVoid(d4off::CLEAR_PLAYER_WANTED_LEVEL, player);
                callVoid(d4off::SET_PLAYER_WANTED_LEVEL, player, 0, 0);
                callVoid(d4off::SET_PLAYER_WANTED_LEVEL_NOW, player, 0);
            } else {
                if (callInt(d4off::GET_MAX_WANTED_LEVEL) < lvl) {
                    callVoid(d4off::SET_MAX_WANTED_LEVEL, 5);
                }
                callVoid(d4off::SET_PLAYER_WANTED_LEVEL, player, lvl, 0);
                callVoid(d4off::SET_PLAYER_WANTED_LEVEL_NOW, player, 0);
            }
        }
        refreshContinuousFlag();
        return "OK:" + std::to_string(lvl);
    }
    if (op == "ext_misc_restricted") {
        g_st.noRestrictedAreasOn = (toInt(p, 1, 0) != 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_wp_rapidfire") {
        bool on = (toInt(p, 1, 0) != 0);
        g_st.rapidFireOn = on;
        g_st.rapidFireCooldown = 0;
        if (!on && ped && !g_st.infAmmoOn) {
            callVoid(d4off::SET_PED_INFINITE_AMMO_CLIP, ped, 0);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_strong_axles") {
        if (!veh) return "NO_VEH";
        int on = toInt(p, 1, 1);
        callVoid(d4off::SET_VEHICLE_STRONG, veh, on);
        callVoid(d4off::SET_VEHICLE_HAS_STRONG_AXLES, veh, on);
        return "OK";
    }
    if (op == "ext_veh_alarm") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_ALARM, veh, 1);
        callVoid(d4off::START_VEHICLE_ALARM, veh);
        return "OK";
    }
    if (op == "ext_veh_switch_seat") {
        if (!veh || !ped) return "NO_VEH";
        int maxP = callInt(d4off::GET_VEHICLE_MAX_NUMBER_OF_PASSENGERS, veh);
        if (maxP < 1) return "NONE";
        static int sLastSeat = -1;
        for (int tries = 0; tries <= maxP + 1; ++tries) {
            sLastSeat++;
            if (sLastSeat >= maxP) sLastSeat = -1;
            if (callBool(d4off::IS_VEHICLE_SEAT_FREE, veh, sLastSeat, 0)) {
                callVoid(d4off::SET_PED_INTO_VEHICLE, ped, veh, sLastSeat);
                return "OK";
            }
        }
        return "NONE";
    }

    // --- D4 Customs (Full LSC Upgrades, Paints, RGB, Wheels, Plates, Dirt, Lights) ---
    if (op == "ext_lsc_max_upgrade") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_MOD_KIT, veh, 0);
        int slots[] = {11, 12, 13, 15, 16};
        for (int sl : slots) {
            int cnt = callInt(d4off::GET_NUM_VEHICLE_MODS, veh, sl);
            if (cnt > 0) callVoid(d4off::SET_VEHICLE_MOD, veh, sl, cnt - 1, 0);
        }
        callVoid(d4off::TOGGLE_VEHICLE_MOD, veh, 18, 1);
        callVoid(d4off::TOGGLE_VEHICLE_MOD, veh, 22, 1);
        callVoid(d4off::SET_VEHICLE_TYRES_CAN_BURST, veh, 0);
        callVoid(d4off::SET_VEHICLE_WINDOW_TINT, veh, 1);
        return "OK";
    }
    if (op == "ext_lsc_mod_cycle") {
        if (!veh) return "NO_VEH";
        int slot = toInt(p, 1, 0);
        int delta = toInt(p, 2, 1);
        callVoid(d4off::SET_VEHICLE_MOD_KIT, veh, 0);
        int cnt = callInt(d4off::GET_NUM_VEHICLE_MODS, veh, slot);
        if (cnt <= 0) return "NONE";
        int cur = callInt(d4off::GET_VEHICLE_MOD, veh, slot);
        int nxt = cur + delta;
        if (nxt >= cnt) nxt = -1;
        else if (nxt < -1) nxt = cnt - 1;
        callVoid(d4off::SET_VEHICLE_MOD, veh, slot, nxt, 0);
        char b[32];
        std::snprintf(b, sizeof(b), "%d/%d", nxt + 1, cnt);
        return std::string(b);
    }
    if (op == "ext_lsc_toggle") {
        if (!veh) return "NO_VEH";
        int slot = toInt(p, 1, 18);
        int on = toInt(p, 2, 1);
        callVoid(d4off::SET_VEHICLE_MOD_KIT, veh, 0);
        callVoid(d4off::TOGGLE_VEHICLE_MOD, veh, slot, on);
        return "OK";
    }
    if (op == "ext_lsc_xenon_color") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_MOD_KIT, veh, 0);
        callVoid(d4off::TOGGLE_VEHICLE_MOD, veh, 22, 1);
        callVoid(d4off::SET_VEHICLE_XENON_LIGHT_COLOR_INDEX, veh, toInt(p, 1, 0));
        return "OK";
    }
    if (op == "ext_lsc_headlights") {
        if (!veh) return "NO_VEH";
        int m = toInt(p, 1, 0); // 0=normal, 1=on, 2=highbeam, 3=off
        if (m == 0) {
            callVoid(d4off::SET_VEHICLE_LIGHTS, veh, 0);
            callVoid(d4off::SET_VEHICLE_FULLBEAM, veh, 0);
        } else if (m == 1) {
            callVoid(d4off::SET_VEHICLE_LIGHTS, veh, 3);
            callVoid(d4off::SET_VEHICLE_FULLBEAM, veh, 0);
        } else if (m == 2) {
            callVoid(d4off::SET_VEHICLE_LIGHTS, veh, 3);
            callVoid(d4off::SET_VEHICLE_FULLBEAM, veh, 1);
        } else {
            callVoid(d4off::SET_VEHICLE_LIGHTS, veh, 4);
            callVoid(d4off::SET_VEHICLE_FULLBEAM, veh, 0);
        }
        return "OK";
    }
    if (op == "ext_lsc_window_tint") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_WINDOW_TINT, veh, toInt(p, 1, 0));
        return "OK";
    }
    if (op == "ext_lsc_paint") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::CLEAR_VEHICLE_CUSTOM_PRIMARY_COLOUR, veh);
        callVoid(d4off::CLEAR_VEHICLE_CUSTOM_SECONDARY_COLOUR, veh);
        int pri = toInt(p, 1, 0);
        int sec = toInt(p, 2, pri);
        callVoid(d4off::SET_VEHICLE_COLOURS, veh, pri, sec);
        return "OK";
    }
    if (op == "ext_lsc_paint_pri") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::CLEAR_VEHICLE_CUSTOM_PRIMARY_COLOUR, veh);
        int32_t curP = 0, curS = 0;
        callVoid(d4off::GET_VEHICLE_COLOURS, veh, ptrArg(&curP), ptrArg(&curS));
        callVoid(d4off::SET_VEHICLE_COLOURS, veh, toInt(p, 1, 0), curS);
        return "OK";
    }
    if (op == "ext_lsc_paint_sec") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::CLEAR_VEHICLE_CUSTOM_SECONDARY_COLOUR, veh);
        int32_t curP = 0, curS = 0;
        callVoid(d4off::GET_VEHICLE_COLOURS, veh, ptrArg(&curP), ptrArg(&curS));
        callVoid(d4off::SET_VEHICLE_COLOURS, veh, curP, toInt(p, 1, 0));
        return "OK";
    }
    if (op == "ext_lsc_pearl") {
        if (!veh) return "NO_VEH";
        int32_t curPearl = 0, curWhl = 0;
        callVoid(d4off::GET_VEHICLE_EXTRA_COLOURS, veh, ptrArg(&curPearl), ptrArg(&curWhl));
        callVoid(d4off::SET_VEHICLE_EXTRA_COLOURS, veh, toInt(p, 1, 0), curWhl);
        return "OK";
    }
    if (op == "ext_lsc_wheel_color") {
        if (!veh) return "NO_VEH";
        int32_t curPearl = 0, curWhl = 0;
        callVoid(d4off::GET_VEHICLE_EXTRA_COLOURS, veh, ptrArg(&curPearl), ptrArg(&curWhl));
        callVoid(d4off::SET_VEHICLE_EXTRA_COLOURS, veh, curPearl, toInt(p, 1, 0));
        return "OK";
    }
    if (op == "ext_lsc_paint_finish") {
        if (!veh) return "NO_VEH";
        int ft = toInt(p, 1, 0); // 0=Normal, 1=Metallic, 2=Pearl, 3=Matte, 4=Metal, 5=Chrome
        callVoid(d4off::SET_VEHICLE_MOD_COLOR_1, veh, ft, 0, 0);
        callVoid(d4off::SET_VEHICLE_MOD_COLOR_2, veh, ft, 0);
        return "OK";
    }
    if (op == "ext_lsc_custom_rgb") {
        if (!veh) return "NO_VEH";
        int r = toInt(p, 1, -1), g = toInt(p, 2, 0), b = toInt(p, 3, 0);
        if (r < 0) {
            callVoid(d4off::CLEAR_VEHICLE_CUSTOM_PRIMARY_COLOUR, veh);
            callVoid(d4off::CLEAR_VEHICLE_CUSTOM_SECONDARY_COLOUR, veh);
        } else {
            callVoid(d4off::SET_VEHICLE_CUSTOM_PRIMARY_COLOUR, veh, r, g, b);
            callVoid(d4off::SET_VEHICLE_CUSTOM_SECONDARY_COLOUR, veh, r, g, b);
        }
        return "OK";
    }
    if (op == "ext_lsc_dirt") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_DIRT_LEVEL, veh, f2u(toFloat(p, 1, 0.0f)));
        return "OK";
    }
    if (op == "ext_lsc_neon") {
        // A manual preset (including Off) takes priority over the animated colour.
        if (g_st.rainbowNeonOn) {
            g_st.rainbowNeonOn=false;
            restoreNeon();
            refreshContinuousFlag();
        }
        if (!veh || !callBool(d4off::IS_ENTITY_A_VEHICLE,veh)) return "NO_VEH";
        const bool on=toInt(p,4,1)!=0;
        const int previous=readNeonMask(veh);
        if (!applyNeonMask(veh,on?15:0)) {
            writeNeonMask(veh,previous);
            return "NONE";
        }
        if (on) {
            const int r=std::clamp(toInt(p,1,0),0,255);
            const int g=std::clamp(toInt(p,2,180),0,255);
            const int b=std::clamp(toInt(p,3,255),0,255);
            callVoid(d4off::SET_VEHICLE_NEON_COLOUR,veh,r,g,b);
        }
        return "OK";
    }
    if (op == "ext_lsc_plate_text") {
        if (!veh) return "NO_VEH";
        std::string txt = p.size() > 1 ? p[1] : "D4TRAINR";
        callVoid(d4off::SET_VEHICLE_NUMBER_PLATE_TEXT, veh, ptrArg(txt.c_str()));
        return "OK";
    }
    if (op == "ext_lsc_plate_style") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_NUMBER_PLATE_TEXT_INDEX, veh, toInt(p, 1, 0));
        return "OK";
    }
    if (op == "ext_lsc_wheel_type") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_MOD_KIT, veh, 0);
        callVoid(d4off::SET_VEHICLE_WHEEL_TYPE, veh, toInt(p, 1, 0));
        return "OK";
    }
    if (op == "ext_lsc_bulletproof") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_TYRES_CAN_BURST, veh, toInt(p, 1, 1) ? 0 : 1);
        return "OK";
    }
    if (op == "ext_lsc_tyre_smoke") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_MOD_KIT, veh, 0);
        callVoid(d4off::TOGGLE_VEHICLE_MOD, veh, 20, 1);
        callVoid(d4off::SET_VEHICLE_TYRE_SMOKE_COLOR, veh, toInt(p, 1, 255), toInt(p, 2, 0), toInt(p, 3, 0));
        return "OK";
    }
    if (op == "ext_lsc_livery_cycle") {
        if (!veh) return "NO_VEH";
        callVoid(d4off::SET_VEHICLE_MOD_KIT, veh, 0);
        int cnt = callInt(d4off::GET_NUM_VEHICLE_MODS, veh, 48);
        if (cnt > 0) {
            int cur = callInt(d4off::GET_VEHICLE_MOD, veh, 48);
            int nxt = (cur + 1 >= cnt) ? -1 : (cur + 1);
            callVoid(d4off::SET_VEHICLE_MOD, veh, 48, nxt, 0);
            char b[32];
            std::snprintf(b, sizeof(b), "%d/%d", nxt + 1, cnt);
            return std::string(b);
        } else {
            int lcnt = callInt(d4off::GET_VEHICLE_LIVERY_COUNT, veh);
            if (lcnt > 0) {
                static int sLiv = 0;
                sLiv = (sLiv + 1) % lcnt;
                callVoid(d4off::SET_VEHICLE_LIVERY, veh, sLiv);
                char b[32];
                std::snprintf(b, sizeof(b), "%d/%d", sLiv + 1, lcnt);
                return std::string(b);
            }
        }
        return "NONE";
    }
    if (op == "ext_veh_torque_mult") {
        g_st.torqueMult = toFloat(p, 1, 1.0f);
        if (std::fabs(g_st.torqueMult - 1.0f) <= 0.05f) {
            g_st.torqueMult = 1.0f;
            if (veh && callBool(d4off::DOES_ENTITY_EXIST, veh) &&
                !g_st.vehReduceGripOn && !g_st.vehSlidyTyresOn &&
                !(g_st.nitroActiveVeh == veh && g_st.nitroIntensity > 0.005f)) {
                callVoid(d4off::SET_VEHICLE_CHEAT_POWER_INCREASE, veh, f2u(1.0f));
            }
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_power_mult") {
        g_st.powerMult = toFloat(p, 1, 0.0f);
        if (std::fabs(g_st.powerMult) <= 0.5f) {
            g_st.powerMult = 0.0f;
            if (g_st.lastPowerVeh) restoreTopSpeedOnVeh(g_st.lastPowerVeh);
            if (veh && veh != g_st.lastPowerVeh) restoreTopSpeedOnVeh(veh);
            g_st.lastPowerVeh = 0;
            g_st.lastPowerApplied = 0.0f;
        } else if (veh) {
            if (g_st.lastPowerVeh && g_st.lastPowerVeh != veh) {
                restoreTopSpeedOnVeh(g_st.lastPowerVeh);
            }
            callVoid(d4off::MODIFY_VEHICLE_TOP_SPEED, veh, f2u(g_st.powerMult));
            g_st.lastPowerVeh = veh;
            g_st.lastPowerApplied = g_st.powerMult;
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_clone") {
        if (g_st.pendingSpawnType == 6) return "BUSY";
        if (!veh) return "NO_VEH";
        uint32_t mdl = callU32(d4off::GET_ENTITY_MODEL, veh);
        if (g_st.pendingSpawnHash != 0 && g_st.pendingSpawnHash != mdl) {
            callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.pendingSpawnHash);
        }
        callVoid(d4off::REQUEST_MODEL, mdl);
        g_st.pendingSpawnHash = mdl;
        g_st.pendingSpawnType = 4;
        g_st.pendingCloneSrc = veh;
        g_st.pendingSpawnTicks = 0;
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_veh_fly") {
        g_st.vehFlyOn = (toInt(p, 1, 0) != 0);
        int curV = getCurrentDrivenVeh(ped);
        if (!g_st.vehFlyOn && curV) callVoid(d4off::FREEZE_ENTITY_POSITION, curV, 0);
        refreshContinuousFlag();
        return "OK";
    }

    // --- FreeCam & No-Clip with Touch Controls ---
    if (op == "ext_freecam") {
        bool on = toInt(p, 1, 0) != 0;
        if (on) {
            if (ensureFreeCamCreated()) {
                g_st.freeCamOn = true;
            }
        } else {
            g_st.freeCamOn = false;
            if (!g_st.spoonerOn || !g_st.spoonerCamOn) {
                destroyFreeCamHandle();
            }
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_freecam_tp") {
        if (isAnyFreeCamActive() && ped) {
            startSafeTeleport(ped, g_st.freeCamPos.x, g_st.freeCamPos.y, g_st.freeCamPos.z,
                              g_st.freeCamYaw, false, false);
        }
        return "OK";
    }
    if (op == "ext_noclip") {
        bool on = toInt(p, 1, 0) != 0;
        if (on && !g_st.noClipOn && ped) {
            int curV = getCurrentDrivenVeh(ped);
            int ent = curV ? curV : ped;
            g_st.noClipEnt = ent;
            g_st.noClipPos = callVec3(d4off::GET_ENTITY_COORDS, ent, 1);
            ScrVec3 cr = callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2);
            g_st.noClipYaw = cr.z;
            g_st.noClipPitch = std::max(-75.0f, std::min(75.0f, cr.x));
            callVoid(d4off::FREEZE_ENTITY_POSITION, ent, 1);
            callVoid(d4off::SET_ENTITY_COLLISION, ent, 0, 0);
            g_st.noClipOn = true;
        } else if (!on) {
            disableNoClip(ped);
        }
        refreshContinuousFlag();
        return "OK";
    }

    // --- Player Proofs, Speech, Scenarios, PTFX, Extras ---
    if (op == "ext_pl_proof") {
        int kind = toInt(p, 1, 0); // 0=bullet, 1=fire, 2=exp, 3=coll, 4=melee, 5=drown
        bool on = toInt(p, 2, 0) != 0;
        if (kind == 0) g_st.proofBullet = on;
        else if (kind == 1) g_st.proofFire = on;
        else if (kind == 2) g_st.proofExplosion = on;
        else if (kind == 3) g_st.proofCollision = on;
        else if (kind == 4) g_st.proofMelee = on;
        else if (kind == 5) g_st.proofDrown = on;
        if (ped) applyPlayerProofs(ped);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pl_tiny") {
        g_st.tinyPedOn = (toInt(p, 1, 0) != 0);
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        if (g_st.tinyPedOn) {
            if (ped) applyTinyPed(base, ped);
        } else {
            restoreTinyPed(base);
            if (ped) callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 223, 0);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pl_freeze") {
        g_st.freezePlayerOn = (toInt(p, 1, 0) != 0);
        if (ped) callVoid(d4off::FREEZE_ENTITY_POSITION, ped, g_st.freezePlayerOn ? 1 : 0);
        g_st.lastPedStateApplied = ped;
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pl_scuba") {
        g_st.scubaBreathOn = (toInt(p, 1, 0) != 0);
        if (ped) {
            applyWaterBreathState(ped);
        }
        g_st.lastPedStateApplied = ped;
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pl_fast_regen") {
        g_st.fastRegenOn = (toInt(p, 1, 0) != 0);
        callVoid(d4off::SET_PLAYER_HEALTH_RECHARGE_MULTIPLIER, player, f2u(g_st.fastRegenOn ? 12.0f : 1.0f));
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pl_no_headshot") {
        g_st.noHeadshotOn = (toInt(p, 1, 0) != 0);
        if (ped) callVoid(d4off::SET_PED_SUFFERS_CRITICAL_HITS, ped, g_st.noHeadshotOn ? 0 : 1);
        g_st.lastPedStateApplied = ped;
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pl_superman") {
        g_st.supermanOn = (toInt(p, 1, 0) != 0);
        if (g_st.supermanOn && ped) {
            ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
            callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, ped, f2u(me.x), f2u(me.y), f2u(me.z + 3.0f), 0, 0, 0);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_pl_wetness") {
        if (!ped) return "NO_PED";
        float w = toFloat(p, 1, 0.0f);
        if (w <= 0.01f) callVoid(d4off::CLEAR_PED_WETNESS, ped);
        else callVoid(d4off::SET_PED_WETNESS_HEIGHT, ped, f2u(w));
        return "OK";
    }
    if (op == "ext_pl_give_chute") {
        if (!ped) return "NO_PED";
        callVoid(d4off::GIVE_WEAPON_TO_PED, ped, 0xFBAB5776U, 1, 0, 0);
        callVoid(d4off::SET_PLAYER_HAS_RESERVE_PARACHUTE, player);
        return "OK";
    }
    if (op == "ext_pl_full_armor") {
        if (!ped) return "NO_PED";
        callVoid(d4off::SET_PED_ARMOUR, ped, 100);
        int mh = callInt(d4off::GET_ENTITY_MAX_HEALTH, ped);
        if (mh > 0) callVoid(d4off::SET_ENTITY_HEALTH, ped, mh, 0);
        return "OK";
    }
    if (op == "ext_pl_speech") {
        if (!ped) return "NO_PED";
        std::string sp = p.size() > 1 ? p[1] : "GENERIC_HI";
        callVoid(d4off::PLAY_PED_AMBIENT_SPEECH_NATIVE, ped, ptrArg(sp.c_str()), ptrArg("SPEECH_PARAMS_FORCE_NORMAL"), 0);
        return "OK";
    }
    if (op == "ext_pl_scenario") {
        if (!ped) return "NO_PED";
        std::string sc = p.size() > 1 ? p[1] : "";
        if (!g_st.pendingAnimDict.empty()) {
            g_st.pendingAnimDict.clear();
            g_st.pendingAnimName.clear();
            g_st.pendingAnimTicks = 0;
            refreshContinuousFlag();
        }
        if (sc.empty() || sc == "stop") {
            callVoid(d4off::CLEAR_PED_TASKS_IMMEDIATELY, ped);
            if (!g_st.loadedAnimDict.empty()) {
                callVoid(d4off::REMOVE_ANIM_DICT, ptrArg(g_st.loadedAnimDict.c_str()));
                g_st.loadedAnimDict.clear();
            }
        } else {
            if (!g_st.loadedAnimDict.empty()) {
                callVoid(d4off::REMOVE_ANIM_DICT, ptrArg(g_st.loadedAnimDict.c_str()));
                g_st.loadedAnimDict.clear();
            }
            callVoid(d4off::TASK_START_SCENARIO_IN_PLACE, ped, ptrArg(sc.c_str()), 0, 1);
        }
        return "OK";
    }
    if (op == "ext_anim_stop") {
        if (!g_st.pendingAnimDict.empty()) {
            g_st.pendingAnimDict.clear();
            g_st.pendingAnimName.clear();
            g_st.pendingAnimTicks = 0;
            refreshContinuousFlag();
        }
        if (ped) {
            callVoid(d4off::CLEAR_PED_TASKS_IMMEDIATELY, ped);
        }
        if (!g_st.loadedAnimDict.empty()) {
            callVoid(d4off::REMOVE_ANIM_DICT, ptrArg(g_st.loadedAnimDict.c_str()));
            g_st.loadedAnimDict.clear();
        }
        return "OK";
    }
    if (op == "ext_anim_play") {
        if (!ped) return "NO_PED";
        std::string payload = p.size() > 1 ? p[1] : "";
        size_t bar1 = payload.find('|');
        if (bar1 == std::string::npos || bar1 == 0) return "ERR:BAD_ARGS";
        size_t bar2 = payload.find('|', bar1 + 1);
        std::string dict = payload.substr(0, bar1);
        std::string clip = (bar2 == std::string::npos)
            ? payload.substr(bar1 + 1)
            : payload.substr(bar1 + 1, bar2 - bar1 - 1);
        int flags = 1; // 1=LOOP, 49=LOOP|UPPERBODY|ALLOW_MOVEMENT, 0=ONCE
        if (bar2 != std::string::npos && bar2 + 1 < payload.size()) {
            flags = static_cast<int>(std::strtol(payload.c_str() + bar2 + 1, nullptr, 10));
        }
        if (dict.empty() || clip.empty() || dict.size() > 128 || clip.size() > 128) {
            return "ERR:BAD_ARGS";
        }
        if (!callBool(d4off::DOES_ANIM_DICT_EXIST, ptrArg(dict.c_str()))) {
            return "ERR:NOT_FOUND";
        }
        callVoid(d4off::REQUEST_ANIM_DICT, ptrArg(dict.c_str()));
        if (callBool(d4off::HAS_ANIM_DICT_LOADED, ptrArg(dict.c_str()))) {
            if (!g_st.loadedAnimDict.empty() && g_st.loadedAnimDict != dict) {
                callVoid(d4off::REMOVE_ANIM_DICT, ptrArg(g_st.loadedAnimDict.c_str()));
            }
            g_st.loadedAnimDict = dict;
            g_st.pendingAnimDict.clear();
            g_st.pendingAnimName.clear();
            g_st.pendingAnimTicks = 0;
            callVoid(d4off::CLEAR_PED_TASKS, ped);
            callVoid(d4off::TASK_PLAY_ANIM, ped, ptrArg(dict.c_str()), ptrArg(clip.c_str()),
                     f2u(8.0f), f2u(-8.0f), -1, flags, f2u(0.0f), 0, 0, 0);
            refreshContinuousFlag();
            return "OK:PLAYING";
        }
        g_st.pendingAnimDict = dict;
        g_st.pendingAnimName = clip;
        g_st.pendingAnimFlags = flags;
        g_st.pendingAnimTicks = 0;
        refreshContinuousFlag();
        return "OK:LOADING";
    }
    if (op == "ext_anim_filter_dicts") {
        std::string csv = p.size() > 1 ? p[1] : "";
        std::string out = "OK:";
        int count = 0;
        size_t pos = 0;
        while (pos < csv.size() && count < 512) {
            size_t comma = csv.find(',', pos);
            std::string d = (comma == std::string::npos) ? csv.substr(pos) : csv.substr(pos, comma - pos);
            pos = (comma == std::string::npos) ? csv.size() : (comma + 1);
            if (d.empty() || d.size() > 128) continue;
            ++count;
            if (callBool(d4off::DOES_ANIM_DICT_EXIST, ptrArg(d.c_str()))) {
                if (out.size() > 3) out.push_back(',');
                out += d;
            }
        }
        return out;
    }
    if (op == "ext_pl_ptfx_once") {
        if (!ped) return "NO_PED";
        int mode = toInt(p, 1, 1);
        int target = veh ? veh : ped;
        if (!triggerNamedPtfxOnEntity(target, mode)) {
            g_st.pendingPtfxMode = mode;
            g_st.pendingPtfxTicks = 0;
            refreshContinuousFlag();
        }
        return "OK";
    }
    if (op == "ext_pl_ptfx_loop") {
        g_st.loopPtfxMode = toInt(p, 1, 0);
        if (g_st.loopPtfxMode > 0 && ped) {
            triggerNamedPtfxOnEntity(veh ? veh : ped, g_st.loopPtfxMode);
        }
        refreshContinuousFlag();
        return "OK";
    }

    if (op == "ext_player_mood") {
        if (!ped) return "NO_PED";
        static const char* kMoods[] = {
            nullptr, "mood_aiming_1", "mood_angry_1", "mood_drunk_1",
            "mood_happy_1", "mood_injured_1", "mood_stressed_1", "mood_sulk_1"
        };
        int idx = toInt(p, 1, 0);
        if (idx <= 0 || idx >= 8) callVoid(d4off::CLEAR_FACIAL_IDLE_ANIM_OVERRIDE, ped);
        else callVoid(d4off::SET_FACIAL_IDLE_ANIM_OVERRIDE, ped, ptrArg(kMoods[idx]), 0);
        return "OK";
    }
    if (op == "ext_player_walk") {
        if (!ped) return "NO_PED";
        static const char* kWalks[] = {
            "", "move_m@drunk@verydrunk", "move_m@gangster@generic", "move_f@heels@c",
            "move_m@injured", "move_m@fat@a", "move_m@business@a", "move_m@hobo@a",
            "move_m@swagger", "move_m@alien", "move_m@fire", "move_m@tough_guy@"
        };
        int idx = toInt(p, 1, 0);
        if (idx <= 0 || idx >= 12) {
            g_st.pendingWalkClip.clear();
            callVoid(d4off::RESET_PED_MOVEMENT_CLIPSET, ped, f2u(0.25f));
        } else {
            g_st.pendingWalkClip = kWalks[idx];
            g_st.pendingWalkTicks = 0;
            callVoid(d4off::REQUEST_ANIM_SET, ptrArg(g_st.pendingWalkClip.c_str()));
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_vision_night") {
        callVoid(d4off::SET_NIGHTVISION, toInt(p, 1, 0));
        return "OK";
    }
    if (op == "ext_vision_thermal") {
        callVoid(d4off::SET_SEETHROUGH, toInt(p, 1, 0));
        return "OK";
    }
    if (op == "ext_timecycle") {
        std::string name = p.size() > 1 ? p[1] : "";
        if (name.empty() || name == "clear" || name == "default") callVoid(d4off::CLEAR_TIMECYCLE_MODIFIER);
        else callVoid(d4off::SET_TIMECYCLE_MODIFIER, ptrArg(name.c_str()));
        return "OK";
    }
    if (op == "ext_wardrobe_info") {
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return "NO_PED";
        if (!isWardrobePedReady(ped)) {
            return "BUSY";
        }
        bool isFemale = false;
        bool isFm = isFreemodePedModel(ped, isFemale);
        bool isHuman = callBool(d4off::IS_PED_HUMAN, ped);
        // This query is read-only. Only spawn and explicit head selection set the blend.
        static constexpr int kProps[5] = { 0, 1, 2, 6, 7 };
        char buf[512];
        int pos = 0;
        int dbgCnt[12] = {0};

        // Slots 0..11: all 12 GTA V ped clothing components
        for (int comp = 0; comp < 12; ++comp) {
            int cur = 0, cnt = 1;
            if (isFm && comp == 0) {
                cur = g_st.wardHeadBlendPed == ped ? g_st.wardFreemodeHead : (isFemale ? 21 : 0);
                if (cur < 0) cur = 0;
                if (cur > 45) cur = 45;
                cnt = 46;
            } else {
                int maxD = callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, comp);
                if (maxD > 1) {
                    cur = callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, comp);
                    if (cur < 0) cur = 0;
                    if (cur >= maxD) cur = maxD - 1;
                    cnt = maxD;
                } else if (maxD == 1) {
                    int maxT = callInt(d4off::GET_NUMBER_OF_PED_TEXTURE_VARIATIONS, ped, comp, 0);
                    if (maxT > 1) {
                        cur = callInt(d4off::GET_PED_TEXTURE_VARIATION, ped, comp);
                        if (cur < 0) cur = 0;
                        if (cur >= maxT) cur = maxT - 1;
                        cnt = maxT;
                    }
                }
            }
            dbgCnt[comp] = cnt;
            pos += std::snprintf(buf + pos, sizeof(buf) - static_cast<size_t>(pos), "%s%d:%d", comp ? "," : "", cur, cnt);
        }

        // Slot 12: Component Texture (or Hair Color 0..63 when Hair is active on MP Freemode!)
        int ac = g_st.wardActiveComp;
        if (ac < 0 || ac > 11) ac = 11;
        auto getCompTexInfo = [&](int comp, int& curTOut, int& cntTOut) {
            curTOut = 0; cntTOut = 1;
            if (isFm && comp == 0) return;
            if (isFm && comp == 2) {
                int ht = g_st.wardFreemodeHairTint;
                if (ht < 0) ht = 0;
                if (ht > 63) ht = 63;
                curTOut = ht;
                cntTOut = 64;
                return;
            }
            int maxD = callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, comp);
            if (maxD <= 0) return;
            int curD = callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, comp);
            if (curD < 0 || curD >= maxD) curD = 0;
            int maxT = callInt(d4off::GET_NUMBER_OF_PED_TEXTURE_VARIATIONS, ped, comp, curD);
            if (maxT > 1) {
                int curT = callInt(d4off::GET_PED_TEXTURE_VARIATION, ped, comp);
                if (curT < 0) curT = 0;
                if (curT >= maxT) curT = maxT - 1;
                curTOut = curT;
                cntTOut = maxT;
            }
        };
        int curCT = 0, cntCT = 1;
        getCompTexInfo(ac, curCT, cntCT);
        if (cntCT <= 1) {
            static constexpr int kFallbackComps[12] = { 11, 3, 4, 6, 2, 8, 1, 7, 9, 5, 10, 0 };
            for (int i = 0; i < 12; ++i) {
                int tc = kFallbackComps[i];
                int tCur = 0, tCnt = 1;
                getCompTexInfo(tc, tCur, tCnt);
                if (tCnt > 1) {
                    g_st.wardActiveComp = tc;
                    curCT = tCur;
                    cntCT = tCnt;
                    break;
                }
            }
        }
        pos += std::snprintf(buf + pos, sizeof(buf) - static_cast<size_t>(pos), ",%d:%d", curCT, cntCT);

        // Slots 13..17: all 5 GTA V wearable prop anchors (0=Hat, 1=Glasses, 2=Ears, 6=Watch, 7=Bracelet)
        for (int i = 0; i < 5; ++i) {
            int prop = kProps[i];
            int cur = 0, cnt = 1;
            if (isHuman) {
                int maxP = callInt(d4off::GET_NUMBER_OF_PED_PROP_DRAWABLE_VARIATIONS, ped, prop);
                if (maxP > 0) {
                    int raw = callInt(d4off::GET_PED_PROP_INDEX, ped, prop);
                    cur = (raw >= 0 && raw < maxP) ? (raw + 1) : 0;
                    cnt = maxP + 1;
                }
            }
            pos += std::snprintf(buf + pos, sizeof(buf) - static_cast<size_t>(pos), ",%d:%d", cur, cnt);
        }

        // Slot 18: Prop Texture for active prop anchor
        int curPT = 0, cntPT = 1;
        if (isHuman) {
            int ap = isValidWardPropAnchor(g_st.wardActiveProp) ? g_st.wardActiveProp : 0;
            auto getPropTexInfo = [&](int prop, int& curOut, int& cntOut) {
                curOut = 0; cntOut = 1;
                int maxP = callInt(d4off::GET_NUMBER_OF_PED_PROP_DRAWABLE_VARIATIONS, ped, prop);
                if (maxP <= 0) return;
                int raw = callInt(d4off::GET_PED_PROP_INDEX, ped, prop);
                if (raw < 0 || raw >= maxP) return;
                int maxPT = callInt(d4off::GET_NUMBER_OF_PED_PROP_TEXTURE_VARIATIONS, ped, prop, raw);
                if (maxPT > 1) {
                    int pt = callInt(d4off::GET_PED_PROP_TEXTURE_INDEX, ped, prop);
                    if (pt < 0) pt = 0;
                    if (pt >= maxPT) pt = maxPT - 1;
                    curOut = pt;
                    cntOut = maxPT;
                }
            };
            getPropTexInfo(ap, curPT, cntPT);
            if (cntPT <= 1) {
                for (int i = 0; i < 5; ++i) {
                    int tCur = 0, tCnt = 1;
                    getPropTexInfo(kProps[i], tCur, tCnt);
                    if (tCnt > 1) {
                        g_st.wardActiveProp = kProps[i];
                        curPT = tCur;
                        cntPT = tCnt;
                        break;
                    }
                }
            }
        }
        pos += std::snprintf(buf + pos, sizeof(buf) - static_cast<size_t>(pos), ",%d:%d", curPT, cntPT);

        uint32_t curMdlHash = callU32(d4off::GET_ENTITY_MODEL, ped);
        if (curMdlHash != g_st.wardLastLoggedModel) {
            g_st.wardLastLoggedModel = curMdlHash;
            LOGI("Wardrobe sync model=0x%08x fm=%d comps=%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d",
                 curMdlHash, isFm ? 1 : 0,
                 dbgCnt[0], dbgCnt[1], dbgCnt[2], dbgCnt[3], dbgCnt[4], dbgCnt[5],
                 dbgCnt[6], dbgCnt[7], dbgCnt[8], dbgCnt[9], dbgCnt[10], dbgCnt[11]);
        }
        return std::string(buf);
    }
    if (op == "ext_wardrobe_set_comp") {
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return "NO_PED";
        if (!isWardrobePedReady(ped)) return "BUSY";
        int comp = toInt(p, 1, 0);
        int idx  = toInt(p, 2, 0);
        int dir  = toInt(p, 3, 1);
        if (comp < 0 || comp > 11) return "OK:0:1:0:1";
        g_st.wardActiveComp = comp;

        bool isFemale = false;
        bool isFm = isFreemodePedModel(ped, isFemale);
        if (isFm && comp == 0) {
            if (idx < 0 || idx >= 46) return "STALE";
            int n = idx;
            g_st.wardFreemodeHead = n;
            g_st.wardHeadBlendPed = ped;
            if (callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, 0) != 0) {
                callVoid(d4off::SET_PED_COMPONENT_VARIATION, ped, 0, 0, 0, 0);
            }
            callVoid(d4off::SET_PED_HEAD_BLEND_DATA, ped,
                     n, n, 0, n, n, 0,
                     f2u(0.5f), f2u(0.5f), f2u(0.0f), 0);
            return "OK:" + std::to_string(n) + ":46:0:1";
        }
        int maxD = callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, comp);
        if (maxD > 1) {
            if (idx < 0 || idx >= maxD) return "STALE";
            int validTex = 0;
            int cand = findNearestValidDrawableWithTex(ped, comp, idx, maxD, dir, validTex);
            if (cand < 0) return "STALE";
            if (callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, comp) != cand ||
                callInt(d4off::GET_PED_TEXTURE_VARIATION, ped, comp) != validTex) {
                callVoid(d4off::SET_PED_COMPONENT_VARIATION, ped, comp, cand, validTex, 0);
                g_lowMem.onAssetChurnEvent();
            }
            pinWardrobeComp(ped, comp, cand, validTex);
            if (isFm && comp == 2) {
                int ht = g_st.wardFreemodeHairTint;
                if (ht < 0 || ht > 63) ht = isFemale ? 3 : 2;
                callVoid(d4off::SET_PED_HAIR_TINT, ped, ht, ht);
                return "OK:" + std::to_string(cand) + ":" + std::to_string(maxD) + ":" + std::to_string(ht) + ":64";
            }
            int chD[12], chMax[12];
            bool syncedComp = applyWardrobeCompanionCompat(ped, comp, cand, validTex, isFm, isFemale, chD, chMax);
            int maxT = callInt(d4off::GET_NUMBER_OF_PED_TEXTURE_VARIATIONS, ped, comp, cand);
            if (maxT < 1) maxT = 1;
            std::string rep = "OK:" + std::to_string(cand) + ":" + std::to_string(maxD) + ":"
                            + std::to_string(validTex) + ":" + std::to_string(maxT);
            if (syncedComp) appendWardrobeCompanionUpdates(rep, chD, chMax);
            return rep;
        }
        if (maxD == 1) {
            int maxT = callInt(d4off::GET_NUMBER_OF_PED_TEXTURE_VARIATIONS, ped, comp, 0);
            if (maxT > 1) {
                if (idx < 0 || idx >= maxT) return "STALE";
                int candT = findNearestValidTexture(ped, comp, 0, idx, maxT, dir);
                if (candT < 0) return "STALE";
                if (callInt(d4off::GET_PED_TEXTURE_VARIATION, ped, comp) != candT)
                    callVoid(d4off::SET_PED_COMPONENT_VARIATION, ped, comp, 0, candT, 0);
                pinWardrobeComp(ped, comp, 0, candT);
                int chD[12], chMax[12];
                bool syncedComp = applyWardrobeCompanionCompat(ped, comp, 0, candT, isFm, isFemale, chD, chMax);
                std::string rep = "OK:" + std::to_string(candT) + ":" + std::to_string(maxT) + ":"
                                + std::to_string(candT) + ":" + std::to_string(maxT);
                if (syncedComp) appendWardrobeCompanionUpdates(rep, chD, chMax);
                return rep;
            }
        }
        return "OK:0:1:0:1";
    }
    if (op == "ext_wardrobe_set_comp_tex") {
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return "NO_PED";
        if (!isWardrobePedReady(ped)) return "BUSY";
        int idx = toInt(p, 1, 0);
        int dir = toInt(p, 2, 1);
        int comp = g_st.wardActiveComp;
        if (comp < 0 || comp > 11) comp = 11;
        bool isFemale = false;
        bool isFm = isFreemodePedModel(ped, isFemale);
        if (isFm && comp == 0) return "OK:0:1";
        if (isFm && comp == 2) {
            if (idx < 0 || idx >= 64) return "STALE";
            int ht = idx;
            g_st.wardFreemodeHairTint = ht;
            callVoid(d4off::SET_PED_HAIR_TINT, ped, ht, ht);
            if (!useRecentWardSelection(ped, g_st.wardPinCompSet[2], g_st.wardCompWatch[2])) {
                int curD = callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, 2);
                int curT = callInt(d4off::GET_PED_TEXTURE_VARIATION, ped, 2);
                if (curD >= 0 && curT >= 0) pinWardrobeComp(ped, 2, curD, curT);
            }
            return "OK:" + std::to_string(ht) + ":64";
        }
        int maxD = callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, comp);
        if (maxD <= 0) return "OK:0:1";
        int liveD = callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, comp);
        int curD = useRecentWardSelection(ped, g_st.wardPinCompSet[comp], g_st.wardCompWatch[comp])
                 ? g_st.wardPinCompD[comp] : liveD;
        if (curD < 0 || curD >= maxD) return "STALE";
        int maxT = callInt(d4off::GET_NUMBER_OF_PED_TEXTURE_VARIATIONS, ped, comp, curD);
        if (maxT <= 1) return "OK:0:1";
        if (idx < 0 || idx >= maxT) return "STALE";
        int candT = findNearestValidTexture(ped, comp, curD, idx, maxT, dir);
        if (candT < 0) return "STALE";
        if (liveD != curD || callInt(d4off::GET_PED_TEXTURE_VARIATION, ped, comp) != candT)
            callVoid(d4off::SET_PED_COMPONENT_VARIATION, ped, comp, curD, candT, 0);
        pinWardrobeComp(ped, comp, curD, candT);
        int chD[12], chMax[12];
        bool syncedComp = applyWardrobeCompanionCompat(ped, comp, curD, candT, isFm, isFemale, chD, chMax);
        std::string rep = "OK:" + std::to_string(candT) + ":" + std::to_string(maxT);
        if (syncedComp) appendWardrobeCompanionUpdates(rep, chD, chMax);
        return rep;
    }
    if (op == "ext_wardrobe_set_prop") {
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return "NO_PED";
        if (!isWardrobePedReady(ped)) return "BUSY";
        if (!callBool(d4off::IS_PED_HUMAN, ped)) return "OK:0:1:0:1";
        int prop = toInt(p, 1, 0);
        int idx  = toInt(p, 2, 0);
        int dir  = toInt(p, 3, 1);
        if (!isValidWardPropAnchor(prop)) return "OK:0:1:0:1";
        g_st.wardActiveProp = prop;
        int maxP = callInt(d4off::GET_NUMBER_OF_PED_PROP_DRAWABLE_VARIATIONS, ped, prop);
        if (maxP <= 0) return "OK:0:1:0:1";
        if (idx < 0 || idx > maxP || maxP == INT32_MAX) return "STALE";
        int cnt = maxP + 1;
        int n = idx;
        if (n == 0) {
            unpinWardrobeProp(ped, prop);
            callVoid(d4off::CLEAR_PED_PROP, ped, prop);
            return "OK:0:" + std::to_string(cnt) + ":0:1";
        }
        int cand = findNearestValidProp(ped, prop, n - 1, maxP, dir);
        if (cand < 0) return "STALE";
        int maxPT = callInt(d4off::GET_NUMBER_OF_PED_PROP_TEXTURE_VARIATIONS, ped, prop, cand);
        if (maxPT < 1) return "STALE";
        if (callInt(d4off::GET_PED_PROP_INDEX, ped, prop) != cand ||
            callInt(d4off::GET_PED_PROP_TEXTURE_INDEX, ped, prop) != 0)
            callVoid(d4off::SET_PED_PROP_INDEX, ped, prop, cand, 0, 1);
        pinWardrobeProp(ped, prop, cand, 0);
        return "OK:" + std::to_string(cand + 1) + ":" + std::to_string(cnt) + ":0:" + std::to_string(maxPT);
    }
    if (op == "ext_wardrobe_set_prop_tex") {
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return "NO_PED";
        if (!isWardrobePedReady(ped)) return "BUSY";
        if (!callBool(d4off::IS_PED_HUMAN, ped)) return "OK:0:1";
        int idx = toInt(p, 1, 0);
        int prop = isValidWardPropAnchor(g_st.wardActiveProp) ? g_st.wardActiveProp : 0;
        int maxP = callInt(d4off::GET_NUMBER_OF_PED_PROP_DRAWABLE_VARIATIONS, ped, prop);
        if (maxP <= 0) return "OK:0:1";
        int liveP = callInt(d4off::GET_PED_PROP_INDEX, ped, prop);
        int slot = wardPropSlotIdx(prop);
        int curP = slot >= 0 && useRecentWardSelection(ped, g_st.wardPinPropSet[slot], g_st.wardPropWatch[slot])
                 ? g_st.wardPinPropD[slot] : liveP;
        if (curP < 0 || curP >= maxP) return "OK:0:1";
        int maxPT = callInt(d4off::GET_NUMBER_OF_PED_PROP_TEXTURE_VARIATIONS, ped, prop, curP);
        if (maxPT <= 1) return "OK:0:1";
        if (idx < 0 || idx >= maxPT) return "STALE";
        int n = idx;
        if (liveP != curP || callInt(d4off::GET_PED_PROP_TEXTURE_INDEX, ped, prop) != n)
            callVoid(d4off::SET_PED_PROP_INDEX, ped, prop, curP, n, 1);
        pinWardrobeProp(ped, prop, curP, n);
        return "OK:" + std::to_string(n) + ":" + std::to_string(maxPT);
    }
    if (op == "ext_wardrobe_clear_props") {
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return "NO_PED";
        clearWardrobePropPins(ped);
        if (isWardrobePedReady(ped) && callBool(d4off::IS_PED_HUMAN, ped) && hasAnyPedPropSlot(ped)) {
            callVoid(d4off::CLEAR_ALL_PED_PROPS, ped);
        }
        return "OK";
    }
    if (op == "ext_wardrobe_comp") {
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return "NO_PED";
        if (!isWardrobePedReady(ped)) return "NONE";
        int comp = toInt(p, 1, 0);
        int delta = toInt(p, 2, 1);
        if (comp < 0 || comp > 11) return "NONE";
        bool isFemale = false;
        bool isFm = isFreemodePedModel(ped, isFemale);
        if (isFm && comp == 0) return "OK";
        int maxD = callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, comp);
        if (maxD <= 0) return "NONE";
        int cur = callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, comp);
        int tex = 0;
        int cand = findNearestValidDrawableWithTex(ped, comp, wardIndex(cur, maxD, delta), maxD, delta >= 0 ? 1 : -1, tex);
        if (cand < 0) return "NONE";
        if (cur != cand || callInt(d4off::GET_PED_TEXTURE_VARIATION, ped, comp) != tex)
            callVoid(d4off::SET_PED_COMPONENT_VARIATION, ped, comp, cand, tex, 0);
        pinWardrobeComp(ped, comp, cand, tex);
        applyWardrobeCompanionCompat(ped, comp, cand, tex, isFm, isFemale, nullptr, nullptr);
        return "OK";
    }
    if (op == "ext_wardrobe_prop") {
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return "NO_PED";
        if (!isWardrobePedReady(ped) || !callBool(d4off::IS_PED_HUMAN, ped)) return "NONE";
        int prop = toInt(p, 1, 0);
        int delta = toInt(p, 2, 1);
        if (!isValidWardPropAnchor(prop)) return "NONE";
        int maxP = callInt(d4off::GET_NUMBER_OF_PED_PROP_DRAWABLE_VARIATIONS, ped, prop);
        if (maxP <= 0) return "NONE";
        int cur = callInt(d4off::GET_PED_PROP_INDEX, ped, prop);
        int nxt = cur + delta;
        if (nxt >= maxP || nxt < 0) {
            unpinWardrobeProp(ped, prop);
            callVoid(d4off::CLEAR_PED_PROP, ped, prop);
        } else {
            int cand = findNearestValidProp(ped, prop, nxt, maxP, delta >= 0 ? 1 : -1);
            if (cand < 0) {
                unpinWardrobeProp(ped, prop);
                callVoid(d4off::CLEAR_PED_PROP, ped, prop);
            } else {
                callVoid(d4off::SET_PED_PROP_INDEX, ped, prop, cand, 0, 1);
                pinWardrobeProp(ped, prop, cand, 0);
            }
        }
        return "OK";
    }
    if (op == "ext_wardrobe_random") {
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return "NO_PED";
        if (!isWardrobePedReady(ped)) return "OK";
        for (int c = 0; c < 12; ++c) {
            g_st.wardPinCompSet[c] = false;
            g_st.wardCompWatch[c] = {};
        }
        recomputeWardPinSummary();
        bool isFemale = false;
        bool isFm = isFreemodePedModel(ped, isFemale);
        static uint32_t sWardRng = 0x9E3779B9u;
        sWardRng ^= static_cast<uint32_t>(callInt(d4off::GET_FRAME_COUNT)) * 0x45D9F3Bu + static_cast<uint32_t>(ped);
        auto nextRnd = [&]() -> uint32_t {
            uint32_t x = sWardRng ? sWardRng : 0xA5A55A5Au;
            x ^= x << 13; x ^= x >> 17; x ^= x << 5;
            sWardRng = x;
            return x;
        };
        for (int comp = 0; comp < 12; ++comp) {
            if (isFm && comp == 0) continue;
            int maxD = callInt(d4off::GET_NUMBER_OF_PED_DRAWABLE_VARIATIONS, ped, comp);
            if (maxD <= 0) continue;
            for (int attempt = 0; attempt < 8; ++attempt) {
                int d = static_cast<int>(nextRnd() % static_cast<uint32_t>(maxD));
                int maxT = callInt(d4off::GET_NUMBER_OF_PED_TEXTURE_VARIATIONS, ped, comp, d);
                if (maxT <= 0) continue;
                int t = static_cast<int>(nextRnd() % static_cast<uint32_t>(maxT));
                if (isSafeCompVariation(ped, comp, d, t)) {
                    callVoid(d4off::SET_PED_COMPONENT_VARIATION, ped, comp, d, t, 0);
                    pinWardrobeComp(ped, comp, d, t);
                    break;
                }
            }
        }
        // Post-pass body-integrity pairing so randomized outfits never leave invisible arms/ankles
        if (isFm) {
            int topD = callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, 11);
            int topT = callInt(d4off::GET_PED_TEXTURE_VARIATION, ped, 11);
            if (topD >= 0) applyWardrobeCompanionCompat(ped, 11, topD, topT >= 0 ? topT : 0, true, isFemale, nullptr, nullptr);
        } else {
            int upD = callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, 3);
            int upT = callInt(d4off::GET_PED_TEXTURE_VARIATION, ped, 3);
            if (upD >= 0) applyWardrobeCompanionCompat(ped, 3, upD, upT >= 0 ? upT : 0, false, false, nullptr, nullptr);
            int lwD = callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, 4);
            int lwT = callInt(d4off::GET_PED_TEXTURE_VARIATION, ped, 4);
            if (lwD >= 0) applyWardrobeCompanionCompat(ped, 4, lwD, lwT >= 0 ? lwT : 0, false, false, nullptr, nullptr);
        }
        g_lowMem.onAssetChurnEvent();
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_wardrobe_default") {
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return "NO_PED";
        clearWardrobePins(ped);
        g_st.pendingPedAppearKeepWard = false;
        if (isWardrobePedReady(ped)) {
            uint32_t curMdl = callU32(d4off::GET_ENTITY_MODEL, ped);
            initAppliedPlayerPedAppearance(ped, curMdl, g_st.activeHeritagePreset);
            if (callBool(d4off::IS_PED_HUMAN, ped) && hasAnyPedPropSlot(ped)) {
                callVoid(d4off::CLEAR_ALL_PED_PROPS, ped);
            }
        }
        return "OK";
    }
    if (op == "ext_ped_clean") {
        if (ped) {
            callVoid(d4off::CLEAR_PED_BLOOD_DAMAGE, ped);
            callVoid(d4off::RESET_PED_VISIBLE_DAMAGE, ped);
            callVoid(d4off::CLEAR_PED_WETNESS, ped);
        }
        return "OK";
    }
    if (op == "ext_player_ghost_rider") {
        g_st.ghostRiderOn = (toInt(p, 1, 0) != 0);
        if (g_st.ghostRiderOn) {
            if (ped) {
                applyPlayerProofs(ped);
                tickGhostRider(0, ped, veh);
            }
        } else {
            stopGhostRiderFx(ped, veh);
            if (ped) applyPlayerProofs(ped);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_player_super_swim") {
        g_st.superSwimOn = (toInt(p, 1, 0) != 0);
        callVoid(d4off::SET_SWIM_MULTIPLIER_FOR_PLAYER, player, f2u(g_st.superSwimOn ? 1.49f : 1.0f));
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_player_ragdoll") {
        if (ped) callVoid(d4off::SET_PED_TO_RAGDOLL, ped, 2500, 2500, 0, 0, 0, 0);
        return "OK";
    }
    if (op == "ext_player_suicide") {
        if (ped) {
            callVoid(d4off::SET_ENTITY_INVINCIBLE, ped, 0);
            callVoid(d4off::SET_ENTITY_HEALTH, ped, 0, 0);
        }
        return "OK";
    }
    if (op == "ext_player_add_cash") {
        if (!ped) return "NO_PED";
        int amount = toInt(p, 1, 100000);
        uint32_t mdl = callU32(d4off::GET_ENTITY_MODEL, ped);
        uint32_t hMich = callU32(d4off::GET_HASH_KEY, ptrArg("player_zero"));
        uint32_t hFran = callU32(d4off::GET_HASH_KEY, ptrArg("player_one"));
        uint32_t hTrev = callU32(d4off::GET_HASH_KEY, ptrArg("player_two"));
        auto addStatCash = [&](const char* statName) {
            uint32_t statHash = callU32(d4off::GET_HASH_KEY, ptrArg(statName));
            int32_t curCash = 0;
            callBool(d4off::STAT_GET_INT, statHash, ptrArg(&curCash), -1);
            int64_t nextCash = static_cast<int64_t>(curCash) + amount;
            if (nextCash > 2147000000LL) nextCash = 2147000000LL;
            if (nextCash < 0) nextCash = 0;
            callBool(d4off::STAT_SET_INT, statHash, static_cast<int32_t>(nextCash), 1);
        };
        if (mdl == hMich) addStatCash("SP0_TOTAL_CASH");
        else if (mdl == hFran) addStatCash("SP1_TOTAL_CASH");
        else if (mdl == hTrev) addStatCash("SP2_TOTAL_CASH");
        else {
            addStatCash("SP0_TOTAL_CASH");
            addStatCash("SP1_TOTAL_CASH");
            addStatCash("SP2_TOTAL_CASH");
        }
        return "OK";
    }

    // --- Weapons (Separate Gravity Gun & Forge Gun + Full PC Parity) ---
    if (op == "ext_weap_gravity_gun") {
        g_st.gravGunOn = (toInt(p, 1, 0) != 0);
        if (g_st.gravGunOn && g_st.forgeGunOn) {
            releaseForgeEnt(false);
            g_st.forgeGunOn = false;
        }
        if (!g_st.gravGunOn) g_st.gravEnt = 0;
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_forge_gun") {
        g_st.forgeGunOn = (toInt(p, 1, 0) != 0);
        if (g_st.forgeGunOn && g_st.gravGunOn) {
            g_st.gravEnt = 0;
            g_st.gravGunOn = false;
        }
        if (!g_st.forgeGunOn) {
            releaseForgeEnt(false);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_magnet_gun") {
        g_st.magnetGunOn = (toInt(p, 1, 0) != 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_player_set_model") {
        if (g_st.pendingSpawnType == 6) return "BUSY";
        std::string mdl = p.size() > 1 ? p[1] : "";
        if (mdl.empty()) return "INVALID_MODEL";
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped) || isRespawnInProgress() || isCutsceneOrSwitchActive() ||
            callBool(d4off::IS_PLAYER_DEAD, player) || callBool(d4off::IS_ENTITY_DEAD, ped, 0) ||
            callBool(d4off::IS_PED_FATALLY_INJURED, ped) || callBool(d4off::IS_PLAYER_BEING_ARRESTED, player, 1)) {
            return "NO_PED";
        }
        uint32_t rawHash = parseModelCodeOrHash(mdl.c_str(), mdl.size());
        if (!rawHash) return "INVALID_MODEL";
        uint32_t hash = rawHash;
        int heritagePreset = 0;
        resolveHeritagePedModel(rawHash, hash, heritagePreset);
        if (!hash || !callBool(d4off::IS_MODEL_IN_CDIMAGE, hash) || !callBool(d4off::IS_MODEL_VALID, hash) ||
            !callBool(d4off::IS_MODEL_A_PED, hash)) {
            return "INVALID_MODEL";
        }
        callVoid(d4off::REQUEST_MODEL, hash);
        if (callBool(d4off::HAS_MODEL_LOADED, hash)) {
            if (g_st.pendingSpawnType == 5 && g_st.pendingSpawnHash != 0) {
                if (g_st.pendingSpawnHash != hash) {
                    callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.pendingSpawnHash);
                }
                g_st.pendingSpawnHash = 0;
                g_st.pendingSpawnType = 0;
                g_st.pendingSpawnFlags = 0;
                g_st.pendingSpawnHeritagePreset = 0;
                g_st.pendingSpawnTicks = 0;
            }
            uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
            ScrVec3 prevPos = ped ? callVec3(d4off::GET_ENTITY_COORDS, ped, 1) : ScrVec3{};
            float   prevHdg = ped ? callFloat(d4off::GET_ENTITY_HEADING, ped) : 0.0f;
            if (ped) capturePedWeaponLoadout(base, ped, g_st.savedWeaponLoadout);
            if (ped && !g_st.noClipOn) callVoid(d4off::SET_ENTITY_COLLISION, ped, 1, 1);
            recordPlayerModelChange(ped, hash, heritagePreset);
            callVoid(d4off::SET_PLAYER_MODEL, player, hash);
            int newPed = callInt(d4off::PLAYER_PED_ID);
            initAppliedPlayerPedAppearance(newPed, hash, heritagePreset);
            if (hasAnyProof()) applyPlayerProofs(newPed);
            if (g_st.tinyPedOn) applyTinyPed(base, newPed);
            float tmpGz = 0.0f, tmpFoot = 1.0f;
            stabilizeAppliedPlayerPed(base, player, newPed, hash, prevPos, prevHdg, false, tmpGz, tmpFoot);
            if (newPed && g_st.savedWeaponLoadout.isNonEmpty() && callBool(d4off::IS_PED_HUMAN, newPed)) {
                restorePedWeaponLoadout(newPed, g_st.savedWeaponLoadout, true, false);
                armWeaponRestoreGuard(newPed, 60);
            }
            if (newPed) {
                g_st.soulLastPed = newPed;
                g_st.soulLastInvCount = readPedInventoryCount(base, newPed);
                g_st.soulLastSelectedWpn = callU32(d4off::GET_SELECTED_PED_WEAPON, newPed);
            }
            callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, hash);
            refreshContinuousFlag();
        } else {
            if (g_st.pendingSpawnHash != 0 && g_st.pendingSpawnHash != hash) {
                callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.pendingSpawnHash);
            }
            g_st.pendingSpawnHash = hash;
            g_st.pendingSpawnType = 5;
            g_st.pendingSpawnHeritagePreset = heritagePreset;
            g_st.pendingSpawnTicks = 0;
            refreshContinuousFlag();
        }
        return "OK";
    }
    if (op == "ext_weap_veh_shooter") {
        std::string mdl = p.size() > 1 ? p[1] : "";
        uint32_t prevHash = g_st.vehShooterHash;
        if (mdl.empty() || mdl == "off" || mdl == "0") {
            g_st.vehShooterHash = 0;
        } else {
            uint32_t nh = callU32(d4off::GET_HASH_KEY, ptrArg(mdl.c_str()));
            if (nh && !isGen9StubVehicleHash(nh) &&
                callBool(d4off::IS_MODEL_IN_CDIMAGE, nh) &&
                callBool(d4off::IS_MODEL_VALID, nh) &&
                callBool(d4off::IS_MODEL_A_VEHICLE, nh)) {
                g_st.vehShooterHash = nh;
                callVoid(d4off::REQUEST_MODEL, g_st.vehShooterHash);
            } else {
                g_st.vehShooterHash = 0;
            }
        }
        if (prevHash != 0 && prevHash != g_st.vehShooterHash) {
            callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, prevHash);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_ped_shooter") {
        std::string mdl = p.size() > 1 ? p[1] : "";
        uint32_t prevHash = g_st.pedShooterHash;
        if (mdl.empty() || mdl == "off" || mdl == "0") {
            g_st.pedShooterHash = 0;
            g_st.pedShooterHeritagePreset = 0;
        } else {
            uint32_t rawH = callU32(d4off::GET_HASH_KEY, ptrArg(mdl.c_str()));
            uint32_t nh = rawH;
            int preset = 0;
            if (rawH) resolveHeritagePedModel(rawH, nh, preset);
            if (nh && callBool(d4off::IS_MODEL_IN_CDIMAGE, nh) &&
                callBool(d4off::IS_MODEL_VALID, nh) &&
                callBool(d4off::IS_MODEL_A_PED, nh)) {
                g_st.pedShooterHash = nh;
                g_st.pedShooterHeritagePreset = preset;
                callVoid(d4off::REQUEST_MODEL, g_st.pedShooterHash);
            } else {
                g_st.pedShooterHash = 0;
                g_st.pedShooterHeritagePreset = 0;
            }
        }
        if (prevHash != 0 && prevHash != g_st.pedShooterHash) {
            callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, prevHash);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_bullet_swap") {
        std::string wname = p.size() > 1 ? p[1] : "";
        uint32_t prevHash = g_st.bulletSwapHash;
        if (wname.empty() || wname == "off" || wname == "0") {
            g_st.bulletSwapHash = 0;
        } else {
            g_st.bulletSwapHash = callU32(d4off::GET_HASH_KEY, ptrArg(wname.c_str()));
            callVoid(d4off::REQUEST_WEAPON_ASSET, g_st.bulletSwapHash, 31, 0);
        }
        if (prevHash != 0 && prevHash != g_st.bulletSwapHash &&
            prevHash != g_st.pendingWeaponHash && prevHash != g_st.releaseWeaponAssetHash) {
            callVoid(d4off::REMOVE_WEAPON_ASSET, prevHash);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_triggerbot") {
        g_st.triggerBotOn = (toInt(p, 1, 0) != 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_force_gun") {
        g_st.forceGunOn = (toInt(p, 1, 0) != 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_soul_switch") {
        g_st.soulSwitchGunOn = (toInt(p, 1, 0) != 0);
        if (g_st.soulSwitchGunOn && ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
            uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
            g_st.soulLastPed = ped;
            g_st.soulWasSwitching = false;
            if (capturePedWeaponLoadout(base, ped, g_st.savedWeaponLoadout)) {
                g_st.soulLastInvCount = readPedInventoryCount(base, ped);
                g_st.soulLastSelectedWpn = callU32(d4off::GET_SELECTED_PED_WEAPON, ped);
            }
        } else if (!g_st.soulSwitchGunOn) {
            g_st.soulWasSwitching = false;
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_fx_gun") {
        g_st.triggerFxGunMode = toInt(p, 1, 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_inf_ammo") {
        g_st.infAmmoOn = (toInt(p, 1, 0) != 0);
        if (ped) {
            callVoid(d4off::SET_PED_INFINITE_AMMO, ped, g_st.infAmmoOn ? 1 : 0, 0);
            callVoid(d4off::SET_PED_INFINITE_AMMO_CLIP, ped, g_st.infAmmoOn ? 1 : 0);
            uint32_t curW = callU32(d4off::GET_SELECTED_PED_WEAPON, ped);
            if (curW != 0 && curW != 0xA2719263U) {
                callVoid(d4off::SET_PED_INFINITE_AMMO, ped, g_st.infAmmoOn ? 1 : 0, curW);
            }
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_invis") {
        g_st.invisWeapOn = (toInt(p, 1, 0) != 0);
        if (g_st.invisWeapOn) {
            if (ped) applyInvisWeapTick(ped);
        } else {
            restoreInvisWeap(ped);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_revival_gun") {
        g_st.revivalGunOn = (toInt(p, 1, 0) != 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_kaboom_gun") {
        g_st.kaboomGunOn = (toInt(p, 1, 0) != 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_one_hit_kill") {
        g_st.oneHitKillOn = (toInt(p, 1, 0) != 0);
        callVoid(d4off::SET_PLAYER_WEAPON_DAMAGE_MODIFIER, player, f2u(g_st.oneHitKillOn ? 100.0f : 1.0f));
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_autokill_enemies") {
        g_st.autoKillEnemiesOn = (toInt(p, 1, 0) != 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_weap_remove_all") {
        if (ped) callVoid(d4off::REMOVE_ALL_PED_WEAPONS, ped, 1);
        g_st.savedWeaponLoadout.clear();
        g_st.weapRestoreGuardFrames = 0;
        g_st.weapRestoreGuardPed = 0;
        g_st.soulLastInvCount = 0;
        g_st.soulLastSelectedWpn = d4persist::WEAPON_UNARMED_HASH;
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_wp_give") {
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped) || callBool(d4off::IS_ENTITY_DEAD, ped, 0)) return "NO_PED";
        if (!callBool(d4off::IS_PED_HUMAN, ped)) return "NO_HUMAN_PED";
        std::string raw = p.size() > 1 ? p[1] : "";
        while (!raw.empty() && (raw.front() == ' ' || raw.front() == '\t')) raw.erase(raw.begin());
        while (!raw.empty() && (raw.back() == ' ' || raw.back() == '\t')) raw.pop_back();
        if (raw.empty()) return "INVALID_WEAPON";

        auto resolveWeaponHash = [&](const std::string& code, bool& validOut) -> uint32_t {
            validOut = false;
            if (code.size() > 2 && code[0] == '0' && (code[1] == 'x' || code[1] == 'X')) {
                char* endp = nullptr;
                unsigned long parsed = std::strtoul(code.c_str() + 2, &endp, 16);
                if (endp && *endp == '\0' && parsed != 0) {
                    uint32_t hh = static_cast<uint32_t>(parsed);
                    validOut = (hh == 0xFBAB5776U || hh == 0xA2719263U || callBool(d4off::IS_WEAPON_VALID, hh));
                    return hh;
                }
            }
            uint32_t h = callU32(d4off::GET_HASH_KEY, ptrArg(code.c_str()));
            if (h == 0xFBAB5776U || h == 0xA2719263U || (h != 0 && callBool(d4off::IS_WEAPON_VALID, h))) {
                validOut = true;
                return h;
            }
            std::string up = code;
            for (char& ch : up) {
                if (ch >= 'a' && ch <= 'z') ch = static_cast<char>(ch - 'a' + 'A');
            }
            if (up.rfind("WEAPON_", 0) != 0 && up.rfind("GADGET_", 0) != 0) {
                std::string wPref = "WEAPON_" + up;
                uint32_t h2 = callU32(d4off::GET_HASH_KEY, ptrArg(wPref.c_str()));
                if (h2 != 0 && callBool(d4off::IS_WEAPON_VALID, h2)) {
                    validOut = true;
                    return h2;
                }
                std::string gPref = "GADGET_" + up;
                uint32_t h3 = callU32(d4off::GET_HASH_KEY, ptrArg(gPref.c_str()));
                if (h3 == 0xFBAB5776U || (h3 != 0 && callBool(d4off::IS_WEAPON_VALID, h3))) {
                    validOut = true;
                    return h3;
                }
            }
            return h;
        };

        bool valid = false;
        uint32_t h = resolveWeaponHash(raw, valid);
        if (!valid || h == 0) return "INVALID_WEAPON";

        // Unarmed
        if (h == 0xA2719263U) {
            callVoid(d4off::SET_CURRENT_PED_WEAPON, ped, h, 1);
            return "OK";
        }
        // Parachute gadget (never force in hand)
        if (h == 0xFBAB5776U) {
            callVoid(d4off::GIVE_WEAPON_TO_PED, ped, h, 1, 0, 0);
            callVoid(d4off::SET_PLAYER_HAS_RESERVE_PARACHUTE, player);
            return "OK";
        }
        // Night Vision gadget (never force in hand)
        if (h == 0xA720365CU) {
            callVoid(d4off::GIVE_WEAPON_TO_PED, ped, h, 1, 0, 0);
            return "OK";
        }

        // CRITICAL: Verify weapon has a real 3D model present in CDIMAGE before streaming or equipping!
        // Rejects cut/stub/missing-DLC/broken-mod weapons that pass IS_WEAPON_VALID but would be invisible & crash.
        uint32_t wModel = callU32(d4off::GET_WEAPONTYPE_MODEL, h);
        if (wModel == 0 || !callBool(d4off::IS_MODEL_IN_CDIMAGE, wModel) || !callBool(d4off::IS_MODEL_VALID, wModel)) {
            return "INVALID_WEAPON";
        }

        alignas(8) int32_t maxAmmo = 0;
        int ammo = 999;
        if (callBool(d4off::GET_MAX_AMMO, ped, h, ptrArg(&maxAmmo)) && maxAmmo > 0) {
            ammo = (maxAmmo > 9999) ? 9999 : static_cast<int>(maxAmmo);
        } else {
            uint32_t grp = callU32(d4off::GET_WEAPONTYPE_GROUP, h);
            if (grp == 0xD49321D4U || grp == 0xA00FC1E4U) {
                ammo = 1; // Melee / Unarmed
            } else if (grp == 0x5C4C5883U) {
                ammo = 25; // Throwables
            } else if (h == 0x34A67B97U || h == 0xBA536372U || h == 0x184140A1U || h == 0x060EC506U) {
                ammo = 4500; // Jerry Can / Hazard Can / Fertilizer Can / Fire Extinguisher
            } else {
                ammo = 999;
            }
        }

        cancelPendingWeaponRefs(h, "CANCELLED");
        if (g_st.releaseWeaponAssetHash != 0 && g_st.releaseWeaponAssetHash != h) {
            callVoid(d4off::REMOVE_WEAPON_ASSET, g_st.releaseWeaponAssetHash);
            g_st.releaseWeaponAssetHash = 0;
            g_st.releaseWeaponAssetTicks = 0;
        }

        callVoid(d4off::REQUEST_MODEL, wModel);
        callVoid(d4off::REQUEST_WEAPON_ASSET, h, 31, 0);

        if (callBool(d4off::HAS_MODEL_LOADED, wModel) && callBool(d4off::HAS_WEAPON_ASSET_LOADED, h)) {
            return equipLoadedWeapon(ped, h, wModel, ammo) ? "OK" : "INVALID_WEAPON";
        }
        g_st.pendingWeaponHash = h;
        g_st.pendingWeaponModel = wModel;
        g_st.pendingWeaponAmmo = ammo;
        g_st.pendingWeaponTicks = 0;
        g_st.pendingWeaponStartMs = gpNowMs();
        refreshContinuousFlag();
        return "__DEFER_WEAPON__";
    }
    if (op == "ext_weap_tint") {
        if (!ped) return "NO_PED";
        uint32_t w = callU32(d4off::GET_SELECTED_PED_WEAPON, ped);
        callVoid(d4off::SET_PED_WEAPON_TINT_INDEX, ped, w, toInt(p, 1, 2));
        return "OK";
    }
    if (op == "ext_weap_attachments") {
        if (!ped) return "NO_PED";
        uint32_t w = callU32(d4off::GET_SELECTED_PED_WEAPON, ped);
        static const char* kComps[] = {
            "COMPONENT_AT_PI_SUPP", "COMPONENT_AT_PI_SUPP_02", "COMPONENT_AT_AR_SUPP",
            "COMPONENT_AT_AR_SUPP_02", "COMPONENT_AT_SR_SUPP", "COMPONENT_AT_PI_FLSH",
            "COMPONENT_AT_AR_FLSH", "COMPONENT_AT_AR_AFGRIP", "COMPONENT_AT_SCOPE_MEDIUM",
            "COMPONENT_AT_SCOPE_MACRO", "COMPONENT_AT_SCOPE_LARGE",
            "COMPONENT_PISTOL_CLIP_02", "COMPONENT_COMBATPISTOL_CLIP_02", "COMPONENT_APPISTOL_CLIP_02",
            "COMPONENT_MICROSMG_CLIP_02", "COMPONENT_SMG_CLIP_02", "COMPONENT_ASSAULTRIFLE_CLIP_02",
            "COMPONENT_CARBINERIFLE_CLIP_02", "COMPONENT_ADVANCEDRIFLE_CLIP_02",
            "COMPONENT_SPECIALCARBINE_CLIP_02", "COMPONENT_MG_CLIP_02", "COMPONENT_COMBATMG_CLIP_02"
        };
        for (const char* cn : kComps) {
            uint32_t ch = callU32(d4off::GET_HASH_KEY, ptrArg(cn));
            callVoid(d4off::GIVE_WEAPON_COMPONENT_TO_PED, ped, w, ch);
        }
        return "OK";
    }

    // --- Object Spooner (Built-in FreeCam + Full Properties + Spawner + Attach) ---
    if (op == "ext_scene_state") return !g_st.scene.empty() ? "WAIT" : (g_st.sceneResult==1 ? "OK" : "FAILED");
    if (op == "ext_scene_capture") return captureScene();
    if (op == "ext_scene_load") {
        if (!ped || isRespawnInProgress() || !g_st.scene.empty() || g_st.pendingSpawnHash) return "BUSY";
        std::vector<ScenePlacement> items;
        if (p.size()!=2 || !parseScene(p[1],items)) return "INVALID";
        g_st.spoonerSpawned.erase(std::remove_if(g_st.spoonerSpawned.begin(),g_st.spoonerSpawned.end(),
            [](int e){return !e || !callBool(d4off::DOES_ENTITY_EXIST,e);}),g_st.spoonerSpawned.end());
        if (items.size()+g_st.spoonerSpawned.size()>128) return "LIMIT";
        g_st.scene.swap(items);
        g_st.sceneResult=0;
        refreshContinuousFlag();
        return "WAIT";
    }
    if (op == "ext_spooner_mode") {
        bool on = (toInt(p, 1, 0) != 0);
        if (on) {
            g_st.spoonerOn = true;
            g_st.spoonerObjMode = false;
            releaseSpoonerCarry();
            g_st.spoonerDist = 10.0f;
            if (ensureFreeCamCreated()) {
                g_st.spoonerCamOn = true;
            }
        } else {
            releaseSpoonerCarry();
            g_st.spoonerOn = false;
            g_st.spoonerCamOn = false;
            g_st.spoonerObjMode = false;
            g_st.spoonerEnt = 0;
            if (!g_st.freeCamOn) {
                destroyFreeCamHandle();
            }
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_spooner_cam") {
        bool on = (toInt(p, 1, 0) != 0);
        if (on) {
            if (ensureFreeCamCreated()) {
                g_st.spoonerCamOn = true;
                g_st.spoonerObjMode = false;
            }
        } else {
            releaseSpoonerCarry();
            g_st.spoonerCamOn = false;
            if (!g_st.freeCamOn) {
                destroyFreeCamHandle();
            }
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_spooner_submode") {
        bool obj = (toInt(p, 1, 0) != 0);
        if (obj) releaseSpoonerCarry();
        g_st.spoonerObjMode = obj;
        return "OK";
    }
    if (op == "ext_spooner_spawn") {
        if (g_st.pendingSpawnType == 6) return "BUSY";
        int stype = toInt(p, 1, 1); // 1=obj, 2=veh, 3=ped
        std::string mdl = p.size() > 2 ? p[2] : "prop_mp_ramp_01";
        const char* ms = mdl.c_str();
        size_t mlen = mdl.size();
        while (mlen > 0 && (*ms == ' ' || *ms == '\t' || *ms == '\r' || *ms == '\n')) { ++ms; --mlen; }
        while (mlen > 0 && (ms[mlen - 1] == ' ' || ms[mlen - 1] == '\t' || ms[mlen - 1] == '\r' || ms[mlen - 1] == '\n')) { --mlen; }
        auto validateSpoonerHash = [&](uint32_t cand, int& outPreset) -> uint32_t {
            outPreset = 0;
            if (cand == 0U) return 0U;
            if (stype == 3) {
                uint32_t resolved = cand;
                resolveHeritagePedModel(cand, resolved, outPreset);
                cand = resolved;
            }
            bool typeOk = (stype == 1) ||
                          (stype == 2 && !isGen9StubVehicleHash(cand) && callBool(d4off::IS_MODEL_A_VEHICLE, cand)) ||
                          (stype == 3 && callBool(d4off::IS_MODEL_A_PED, cand));
            if (typeOk && callBool(d4off::IS_MODEL_IN_CDIMAGE, cand) && callBool(d4off::IS_MODEL_VALID, cand)) {
                return cand;
            }
            return 0U;
        };
        int preset = 0;
        uint32_t rawH = mlen > 0 ? parseModelCodeOrHash(ms, mlen) : 0U;
        uint32_t h = validateSpoonerHash(rawH, preset);
        if (h == 0U && mlen > 0) {
            // Numeric-name JOAAT fallback matching resolveValidVehicleHash (e.g. >=7-digit numeric add-on model names)
            uint32_t jh = joaatLowerSpan(ms, mlen);
            if (jh != rawH) {
                h = validateSpoonerHash(jh, preset);
            }
        }
        if (h != 0U) {
            if (g_st.pendingSpawnHash != 0 && g_st.pendingSpawnHash != h) {
                callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.pendingSpawnHash);
            }
            callVoid(d4off::REQUEST_MODEL, h);
            g_st.pendingSpawnHash = h;
            g_st.pendingSpawnType = stype;
            g_st.pendingSpawnHeritagePreset = (stype == 3) ? preset : 0;
            g_st.pendingSpawnTicks = 0;
            g_st.spoonerOn = true;
            refreshContinuousFlag();
            return "OK";
        }
        return "INVALID_MODEL";
    }
    if (op == "ext_spooner_select_aim") {
        int hit = raycastFromCam(60.0f, ped, nullptr);
        if (hit && hit != ped) {
            g_st.spoonerEnt = hit;
            g_st.spoonerOn = true;
            g_st.spoonerEntInvinc = false;
            g_st.spoonerEntInvis = !callBool(d4off::IS_ENTITY_VISIBLE, hit);
            g_st.spoonerEntNoGrav = false;
            g_st.spoonerEntNoColl = false;
            g_st.spoonerEntAttached = false;
            callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, hit, 1, 1);
            refreshContinuousFlag();
            return "SELECTED";
        }
        return "NO_TARGET";
    }
    if (op == "ext_spooner_freeze") {
        if (g_st.spoonerEnt && callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) {
            g_st.spoonerFrozen = !g_st.spoonerFrozen;
            callVoid(d4off::FREEZE_ENTITY_POSITION, g_st.spoonerEnt, g_st.spoonerFrozen ? 1 : 0);
            return g_st.spoonerFrozen ? "FROZEN" : "UNFROZEN";
        }
        return "NO_TARGET";
    }
    if (op == "ext_spooner_invinc") {
        if (!g_st.spoonerEnt || !callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) return "NO_TARGET";
        g_st.spoonerEntInvinc = !g_st.spoonerEntInvinc;
        callVoid(d4off::SET_ENTITY_INVINCIBLE, g_st.spoonerEnt, g_st.spoonerEntInvinc ? 1 : 0);
        return "OK";
    }
    if (op == "ext_spooner_invis") {
        if (!g_st.spoonerEnt || !callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) return "NO_TARGET";
        g_st.spoonerEntInvis = !g_st.spoonerEntInvis;
        callVoid(d4off::SET_ENTITY_VISIBLE, g_st.spoonerEnt, g_st.spoonerEntInvis ? 0 : 1, 0);
        return "OK";
    }
    if (op == "ext_spooner_gravity") {
        if (!g_st.spoonerEnt || !callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) return "NO_TARGET";
        g_st.spoonerEntNoGrav = !g_st.spoonerEntNoGrav;
        callVoid(d4off::SET_ENTITY_HAS_GRAVITY, g_st.spoonerEnt, g_st.spoonerEntNoGrav ? 0 : 1);
        return "OK";
    }
    if (op == "ext_spooner_collision") {
        if (!g_st.spoonerEnt || !callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) return "NO_TARGET";
        g_st.spoonerEntNoColl = !g_st.spoonerEntNoColl;
        callVoid(d4off::SET_ENTITY_COLLISION, g_st.spoonerEnt, g_st.spoonerEntNoColl ? 0 : 1, 1);
        return "OK";
    }
    if (op == "ext_spooner_alpha") {
        if (!g_st.spoonerEnt || !callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) return "NO_TARGET";
        int a = toInt(p, 1, 255);
        if (a >= 255) callVoid(d4off::RESET_ENTITY_ALPHA, g_st.spoonerEnt);
        else callVoid(d4off::SET_ENTITY_ALPHA, g_st.spoonerEnt, a, 0);
        return "OK";
    }
    if (op == "ext_spooner_tp_to") {
        if (!ped || !g_st.spoonerEnt || !callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) return "NO_TARGET";
        ScrVec3 ep = callVec3(d4off::GET_ENTITY_COORDS, g_st.spoonerEnt, 1);
        return startSafeTeleport(ped, ep.x, ep.y, ep.z + 1.5f, -1.0f, false, false) ? "OK" : "NO_PED";
    }
    if (op == "ext_spooner_bring") {
        if (!ped || !g_st.spoonerEnt || !callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) return "NO_TARGET";
        ScrVec3 fp;
        if (isAnyFreeCamActive()) {
            ScrVec3 d = rotToDir(g_st.freeCamPitch, g_st.freeCamYaw);
            fp = ScrVec3(g_st.freeCamPos.x + d.x * 8.0f, g_st.freeCamPos.y + d.y * 8.0f, g_st.freeCamPos.z + d.z * 8.0f);
        } else {
            fp = callVec3(d4off::GET_OFFSET_FROM_ENTITY_IN_WORLD_COORDS, ped, f2u(0.0f), f2u(3.5f), f2u(0.2f));
        }
        callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, g_st.spoonerEnt, f2u(fp.x), f2u(fp.y), f2u(fp.z), 0, 0, 0);
        return "OK";
    }
    if (op == "ext_spooner_attach") {
        if (!ped || !g_st.spoonerEnt || !callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) return "NO_TARGET";
        if (g_st.spoonerEntAttached) {
            callVoid(d4off::DETACH_ENTITY, g_st.spoonerEnt, 1, 1);
            g_st.spoonerEntAttached = false;
        } else {
            int hostEnt = veh ? veh : ped;
            callVoid(d4off::ATTACH_ENTITY_TO_ENTITY, g_st.spoonerEnt, hostEnt, 0,
                     f2u(0.0f), f2u(0.0f), f2u(veh ? 1.8f : 1.2f),
                     f2u(0.0f), f2u(0.0f), f2u(0.0f), 0, 0, 0, 0, 2, 1);
            g_st.spoonerEntAttached = true;
        }
        return "OK";
    }
    if (op == "ext_spooner_clone") {
        if (g_st.pendingSpawnType == 6) return "BUSY";
        if (!g_st.spoonerEnt || !callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) return "NO_TARGET";
        int e = g_st.spoonerEnt;
        uint32_t mdl = callU32(d4off::GET_ENTITY_MODEL, e);
        if (g_st.pendingSpawnHash != 0 && g_st.pendingSpawnHash != mdl) {
            callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.pendingSpawnHash);
        }
        callVoid(d4off::REQUEST_MODEL, mdl);
        g_st.pendingSpawnHash = mdl;
        g_st.pendingSpawnType = callBool(d4off::IS_ENTITY_A_VEHICLE, e) ? 2 : (callBool(d4off::IS_ENTITY_A_PED, e) ? 3 : 1);
        g_st.pendingSpawnHeritagePreset = 0;
        g_st.pendingSpawnTicks = 0;
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_spooner_drop") {
        if (g_st.spoonerEnt && callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) {
            callVoid(d4off::FREEZE_ENTITY_POSITION, g_st.spoonerEnt, 0);
            g_st.spoonerFrozen = false;
            if (callBool(d4off::IS_ENTITY_A_VEHICLE, g_st.spoonerEnt)) {
                callVoid(d4off::SET_VEHICLE_ON_GROUND_PROPERLY, g_st.spoonerEnt, f2u(5.0f));
            } else if (callBool(d4off::IS_ENTITY_AN_OBJECT, g_st.spoonerEnt)) {
                callVoid(d4off::PLACE_OBJECT_ON_GROUND_PROPERLY, g_st.spoonerEnt);
            }
            return "OK";
        }
        return "NO_TARGET";
    }
    if (op == "ext_spooner_delete") {
        if (g_st.spoonerEnt && callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) {
            releaseSpoonerCarry();
            int32_t e = g_st.spoonerEnt;
            callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, e, 1, 1);
            callVoid(d4off::DELETE_ENTITY, ptrArg(&e));
            g_st.spoonerEnt = 0;
            return "DELETED";
        }
        return "NO_TARGET";
    }
    if (op == "ext_spooner_delete_all") {
        if (!g_st.scene.empty()) finishScene(false);
        releaseSpoonerCarry();
        for (int e : g_st.spoonerSpawned) {
            if (e && callBool(d4off::DOES_ENTITY_EXIST, e)) {
                int32_t h = e;
                callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, h, 1, 1);
                callVoid(d4off::DELETE_ENTITY, ptrArg(&h));
            }
        }
        g_st.spoonerSpawned.clear();
        g_st.spoonerEnt = 0;
        return "OK";
    }

    // --- Direct Coordinates Teleport & Quick TP Actions (Unified Streaming Engine) ---
    if (op == "ext_tp_get_pos") {
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return "NO_PED";
        if (isRespawnInProgress() || callBool(d4off::IS_ENTITY_DEAD, ped, 0) ||
            callBool(d4off::IS_PED_FATALLY_INJURED, ped)) {
            return "NO_PED";
        }
        int activeVeh = getCurrentDrivenVeh(ped);
        int tgt = activeVeh ? activeVeh : ped;
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, tgt, 1);
        if (!std::isfinite(me.x) || !std::isfinite(me.y) || !std::isfinite(me.z)) return "NO_PED";
        float hd = callFloat(d4off::GET_ENTITY_HEADING, tgt);
        if (!std::isfinite(hd)) hd = 0.0f;
        while (hd < 0.0f) hd += 360.0f;
        while (hd >= 360.0f) hd -= 360.0f;
        char buf[96];
        std::snprintf(buf, sizeof(buf), "OK:%.2f:%.2f:%.2f:%.1f", me.x, me.y, me.z, hd);
        return std::string(buf);
    }
    if (op == "ext_tp_xyz") {
        if (!ped) return "NO_PED";
        float tx = toFloat(p, 1, 0.0f);
        float ty = toFloat(p, 2, 0.0f);
        float tz = toFloat(p, 3, 50.0f);
        float hd = (p.size() > 4) ? toFloat(p, 4, -1.0f) : -1.0f;
        return startSafeTeleport(ped, tx, ty, tz, hd, false, false) ? "OK" : "NO_PED";
    }
    if (op == "ext_tp_waypoint") {
        if (!ped) return "NO_PED";
        if (!callBool(d4off::IS_WAYPOINT_ACTIVE)) return "NO_WAYPOINT";
        int blip = callInt(d4off::GET_FIRST_BLIP_INFO_ID, 8);
        if (!blip || !callBool(d4off::DOES_BLIP_EXIST, blip)) return "NO_WAYPOINT";
        ScrVec3 bc = callVec3(d4off::GET_BLIP_INFO_ID_COORD, blip);
        if (!std::isfinite(bc.x) || !std::isfinite(bc.y)) return "NO_WAYPOINT";
        return startSafeTeleport(ped, bc.x, bc.y, 100.0f, -1.0f, true, false) ? "OK" : "NO_PED";
    }
    if (op == "ext_tp_objective") {
        if (!ped) return "NO_PED";
        static constexpr int kObjSprites[6] = { 1, 66, 38, 143, 309, 430 };
        ScrVec3 target{};
        bool found = false;
        for (int si = 0; si < 6 && !found; ++si) {
            int blip = callInt(d4off::GET_FIRST_BLIP_INFO_ID, kObjSprites[si]);
            for (int guard = 0; guard < 16 && blip && callBool(d4off::DOES_BLIP_EXIST, blip); ++guard) {
                ScrVec3 bc = callVec3(d4off::GET_BLIP_INFO_ID_COORD, blip);
                if (std::isfinite(bc.x) && std::isfinite(bc.y) &&
                    (std::fabs(bc.x) > 0.01f || std::fabs(bc.y) > 0.01f)) {
                    target = bc;
                    found = true;
                    break;
                }
                blip = callInt(d4off::GET_NEXT_BLIP_INFO_ID, kObjSprites[si]);
            }
        }
        if (!found) return "NO_OBJECTIVE";
        bool needGround = (std::fabs(target.z) < 0.05f);
        float tz = needGround ? 100.0f : (target.z + 1.2f);
        return startSafeTeleport(ped, target.x, target.y, tz, -1.0f, needGround, false) ? "OK" : "NO_PED";
    }
    if (op == "ext_tp_forward") {
        if (!ped) return "NO_PED";
        int activeVeh = getCurrentDrivenVeh(ped);
        int tgt = activeVeh ? activeVeh : ped;
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, tgt, 1);
        ScrVec3 fwd = callVec3(d4off::GET_ENTITY_FORWARD_VECTOR, tgt);
        float tx = me.x + fwd.x * 5.0f;
        float ty = me.y + fwd.y * 5.0f;
        float tz = me.z + fwd.z * 5.0f;
        return startSafeTeleport(ped, tx, ty, tz, -1.0f, false, false) ? "OK" : "NO_PED";
    }
    if (op == "ext_tp_up") {
        if (!ped) return "NO_PED";
        int activeVeh = getCurrentDrivenVeh(ped);
        int tgt = activeVeh ? activeVeh : ped;
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, tgt, 1);
        float dz = toFloat(p, 1, 50.0f);
        return startSafeTeleport(ped, me.x, me.y, me.z + dz, -1.0f, false, false) ? "OK" : "NO_PED";
    }
    if (op == "ext_tp_ground") {
        if (!ped) return "NO_PED";
        int activeVeh = getCurrentDrivenVeh(ped);
        int tgt = activeVeh ? activeVeh : ped;
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, tgt, 1);
        float gz = me.z;
        if (callBool(d4off::GET_GROUND_Z_FOR_3D_COORD, f2u(me.x), f2u(me.y), f2u(me.z + 200.0f), ptrArg(&gz), 0, 0) &&
            gz > -190.0f) {
            return startSafeTeleport(ped, me.x, me.y, gz + (activeVeh ? 0.65f : 1.0f), -1.0f, false, false) ? "OK" : "NO_PED";
        }
        return startSafeTeleport(ped, me.x, me.y, me.z, -1.0f, true, false) ? "OK" : "NO_PED";
    }
    if (op == "ext_tp_wp_here") {
        if (!ped) return "NO_PED";
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        callVoid(d4off::SET_NEW_WAYPOINT, f2u(me.x), f2u(me.y));
        return "OK";
    }
    if (op == "ext_wpn_tp_gun") {
        g_st.tpGunOn = (toInt(p, 1, 0) != 0);
        g_st.hasLastImpact = false;
        refreshContinuousFlag();
        return "OK";
    }

    // --- IPL Loader + Teleport ---
    if (op == "ext_ipl_load") {
        std::string id = p.size() > 1 ? p[1] : "";
        int tp = toInt(p, 2, 1);
        float tx = 0, ty = 0, tz = 0;
        bool hasTp = false;
        if (id == "north_yankton") {
            static const char* kNY[] = {
                "plg_01","prologue01","prologue01_lod","prologue01c","prologue01c_lod",
                "prologue01d","prologue01d_lod","prologue01e","prologue01e_lod",
                "prologue01f","prologue01f_lod","prologue01g","prologue01h","prologue01h_lod",
                "prologue01i","prologue01i_lod","prologue01j","prologue01j_lod",
                "prologue01k","prologue01k_lod","prologue01z","prologue01z_lod",
                "plg_02","prologue02","prologue02_lod","plg_03","prologue03","prologue03_lod",
                "plg_04","prologue04","prologue04_lod","plg_05","prologue05","prologue05_lod",
                "plg_06","prologue06","prologue06_lod","prologue_occl","prologuerd","prologuerdb"
            };
            for (const char* ipl : kNY) callVoid(d4off::REQUEST_IPL, ptrArg(ipl));
            tx = 3360.19f; ty = -4849.67f; tz = 111.8f; hasTp = true;
        } else if (id == "carrier") {
            static const char* kCar[] = {
                "hei_carrier","hei_carrier_DistantLights","hei_Carrier_int1",
                "hei_Carrier_int2","hei_Carrier_int3","hei_Carrier_int4",
                "hei_Carrier_int5","hei_Carrier_int6","hei_carrier_LODLights"
            };
            for (const char* ipl : kCar) callVoid(d4off::REQUEST_IPL, ptrArg(ipl));
            tx = 3069.33f; ty = -4632.4f; tz = 16.0f; hasTp = true;
        } else if (id == "yacht") {
            static const char* kY[] = {
                "hei_yacht_heist","hei_yacht_heist_Bar","hei_yacht_heist_Bedrm",
                "hei_yacht_heist_Bridge","hei_yacht_heist_DistantLights",
                "hei_yacht_heist_enginrm","hei_yacht_heist_LODLights","hei_yacht_heist_Lounge"
            };
            for (const char* ipl : kY) callVoid(d4off::REQUEST_IPL, ptrArg(ipl));
            tx = -2043.97f; ty = -1031.58f; tz = 11.98f; hasTp = true;
        } else if (id == "cluckin_bell") {
            static const char* kCB[] = {"CS1_02_cf_onmission1","CS1_02_cf_onmission2","CS1_02_cf_onmission3","CS1_02_cf_onmission4"};
            for (const char* ipl : kCB) callVoid(d4off::REQUEST_IPL, ptrArg(ipl));
            callVoid(d4off::REMOVE_IPL, ptrArg("CS1_02_cf_offmission"));
            tx = -146.38f; ty = 6161.5f; tz = 31.2f; hasTp = true;
        } else if (id == "jewelry") {
            callVoid(d4off::REQUEST_IPL, ptrArg("post_hiest_unload"));
            callVoid(d4off::REMOVE_IPL, ptrArg("jewel2fake"));
            callVoid(d4off::REMOVE_IPL, ptrArg("bh1_16_refurb"));
            tx = -630.4f; ty = -236.7f; tz = 38.05f; hasTp = true;
        } else if (id == "hospital") {
            callVoid(d4off::REQUEST_IPL, ptrArg("RC12B_HospitalInterior"));
            callVoid(d4off::REMOVE_IPL, ptrArg("RC12B_Default"));
            callVoid(d4off::REMOVE_IPL, ptrArg("RC12B_Destroyed"));
            callVoid(d4off::REMOVE_IPL, ptrArg("RC12B_FixedInsurance"));
            tx = 356.8f; ty = -590.1f; tz = 43.3f; hasTp = true;
        } else if (id == "morgue") {
            callVoid(d4off::REQUEST_IPL, ptrArg("Coroner_Int_on"));
            callVoid(d4off::REMOVE_IPL, ptrArg("Coroner_Int_off"));
            tx = 244.9f; ty = -1374.7f; tz = 39.5f; hasTp = true;
        } else if (id == "lifeinvader") {
            callVoid(d4off::REQUEST_IPL, ptrArg("facelobby"));
            tx = -1047.9f; ty = -233.0f; tz = 39.0f; hasTp = true;
        } else if (id == "cargoship") {
            callVoid(d4off::REMOVE_IPL, ptrArg("sunkcargoship"));
            callVoid(d4off::REQUEST_IPL, ptrArg("cargoship"));
            tx = -163.36f; ty = -2385.16f; tz = 10.0f; hasTp = true;
        }
        if (tp && hasTp && ped) {
            if (!startSafeTeleport(ped, tx, ty, tz, -1.0f, false, true)) return "NO_PED";
        }
        return "OK";
    }

    // --- Weather, Time, World, Camera & Misc ---
    if (op == "ext_wth_snow") {
        bool on = (toInt(p, 1, 0) != 0);
        g_st.snowOnTerrain.store(on, std::memory_order_release);
        if (on) {
            callVoid(d4off::REQUEST_NAMED_PTFX_ASSET, ptrArg("core_snow"));
        }
        applySnowOnTerrain(on);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_cloud_hat") {
        std::string name = p.size() > 1 ? p[1] : "";
        if (name.empty() || name == "clear") callVoid(d4off::UNLOAD_ALL_CLOUD_HATS);
        else callVoid(d4off::LOAD_CLOUD_HAT, ptrArg(name.c_str()), f2u(0.5f));
        return "OK";
    }
    if (op == "ext_time_pause") {
        callVoid(d4off::PAUSE_CLOCK, toInt(p, 1, 0));
        return "OK";
    }
    if (op == "ext_time_sync_sys") {
        g_st.syncSysClockOn = (toInt(p, 1, 0) != 0);
        if (g_st.syncSysClockOn) {
            std::time_t now = std::time(nullptr);
            struct tm lt{};
            localtime_r(&now, &lt);
            callVoid(d4off::SET_CLOCK_TIME, lt.tm_hour, lt.tm_min, lt.tm_sec);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_time_scale") {
        float sc = toFloat(p, 1, 1.0f);
        if (sc < 0.05f) sc = 0.05f;
        if (sc > 1.0f) sc = 1.0f;
        callVoid(d4off::SET_TIME_SCALE, f2u(sc));
        return "OK";
    }
    if (op == "ext_time_set") {
        int h = toInt(p, 1, 12);
        int m = toInt(p, 2, 0);
        if (h < 0) h = 0; else if (h > 23) h = 23;
        if (m < 0) m = 0; else if (m > 59) m = 59;
        if (g_st.syncSysClockOn) {
            g_st.syncSysClockOn = false;
            refreshContinuousFlag();
        }
        callVoid(d4off::SET_CLOCK_TIME, h, m, 0);
        return "OK";
    }
    if (op == "ext_time_set_hour") {
        int h = toInt(p, 1, 12);
        if (h < 0) h = 0; else if (h > 23) h = 23;
        int m = callInt(d4off::GET_CLOCK_MINUTES);
        if (m < 0 || m > 59) m = 0;
        if (g_st.syncSysClockOn) {
            g_st.syncSysClockOn = false;
            refreshContinuousFlag();
        }
        callVoid(d4off::SET_CLOCK_TIME, h, m, 0);
        return "OK";
    }
    if (op == "ext_time_set_min") {
        int m = toInt(p, 1, 0);
        if (m < 0) m = 0; else if (m > 59) m = 59;
        int h = callInt(d4off::GET_CLOCK_HOURS);
        if (h < 0 || h > 23) h = 12;
        if (g_st.syncSysClockOn) {
            g_st.syncSysClockOn = false;
            refreshContinuousFlag();
        }
        callVoid(d4off::SET_CLOCK_TIME, h, m, 0);
        return "OK";
    }
    if (op == "ext_world_veh_density") {
        float v = toFloat(p, 1, 1.0f);
        g_st.customVehDensity = (std::fabs(v - 1.0f) < 0.04f) ? -1.0f : v;
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_world_ped_density") {
        float v = toFloat(p, 1, 1.0f);
        g_st.customPedDensity = (std::fabs(v - 1.0f) < 0.04f) ? -1.0f : v;
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_world_emp") {
        g_st.empModeOn = (toInt(p, 1, 0) != 0);
        callVoid(d4off::SET_ARTIFICIAL_LIGHTS_STATE, g_st.empModeOn ? 1 : 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_world_riot") {
        g_st.riotModeOn = (toInt(p, 1, 0) != 0);
        callVoid(d4off::SET_RIOT_MODE_ENABLED, g_st.riotModeOn ? 1 : 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_world_freeze_peds") {
        g_st.freezePedsOn = (toInt(p, 1, 0) != 0);
        if (g_st.freezePedsOn) freezeNearbyPedsPass(ped);
        else unfreezeTrackedPeds();
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_world_fireworks") {
        g_st.fireworksOn = (toInt(p, 1, 0) != 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_world_meteors") {
        g_st.meteorsOn = (toInt(p, 1, 0) != 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_world_jump_around") {
        g_st.jumpAroundOn = (toInt(p, 1, 0) != 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_world_clear_area") {
        if (!ped) return "NO_PED";
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        callVoid(d4off::CLEAR_AREA_OF_VEHICLES, f2u(me.x), f2u(me.y), f2u(me.z), f2u(120.0f), 0, 0, 0, 0, 0, 0, 0);
        callVoid(d4off::CLEAR_AREA_OF_PEDS, f2u(me.x), f2u(me.y), f2u(me.z), f2u(120.0f), 1);
        callVoid(d4off::CLEAR_AREA_OF_COPS, f2u(me.x), f2u(me.y), f2u(me.z), f2u(120.0f), 0);
        callVoid(d4off::CLEAR_AREA_OF_PROJECTILES, f2u(me.x), f2u(me.y), f2u(me.z), f2u(120.0f), 0);
        return "OK";
    }
    if (op == "ext_world_fireworks_burst") {
        if (!ped) return "NO_PED";
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        for (int i = 0; i < 6; ++i) {
            float ang = static_cast<float>(i) * 1.0471975f;
            float fx = me.x + std::cos(ang) * 16.0f;
            float fy = me.y + std::sin(ang) * 16.0f;
            float fz = me.z + 22.0f + static_cast<float>(i % 3) * 3.5f;
            callVoid(d4off::ADD_EXPLOSION, f2u(fx), f2u(fy), f2u(fz), 38, f2u(1.0f), 1, 0, f2u(0.0f), 0);
        }
        return "OK";
    }
    if (op == "ext_world_meteor_strike") {
        if (!ped) return "NO_PED";
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        for (int i = 0; i < 3; ++i) {
            float ang = static_cast<float>(i) * 2.0943951f + 0.4f;
            float mxp = me.x + std::cos(ang) * (20.0f + static_cast<float>(i) * 6.0f);
            float myp = me.y + std::sin(ang) * (20.0f + static_cast<float>(i) * 6.0f);
            float gz = me.z;
            callBool(d4off::GET_GROUND_Z_FOR_3D_COORD, f2u(mxp), f2u(myp), f2u(me.z + 60.0f), ptrArg(&gz), 0, 0);
            callVoid(d4off::ADD_EXPLOSION, f2u(mxp), f2u(myp), f2u(gz), 29, f2u(2.0f), 1, 0, f2u(0.75f), 0);
        }
        return "OK";
    }
    if (op == "ext_world_bounce_vehs") {
        if (!ped) return "NO_PED";
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        int curV = getCurrentDrivenVeh(ped);
        PoolEnt vehs[64];
        int n = collectVehiclesNear(base, me, 85.0f, curV, vehs, 64);
        for (int i = 0; i < n; ++i) {
            int nv = vehs[i].handle;
            if (nv && nv != curV && nv != veh && callBool(d4off::DOES_ENTITY_EXIST, nv)) {
                callVoid(d4off::APPLY_FORCE_TO_ENTITY, nv, 1, f2u(0), f2u(0), f2u(9.5f),
                         f2u(0), f2u(0), f2u(0), 0, 0, 1, 1, 0, 1);
            }
        }
        return "OK";
    }
    if (op == "ext_world_kill_enemies") {
        if (!ped) return "NO_PED";
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        PoolEnt peds[64];
        int n = collectPedsNear(base, me, 110.0f, ped, peds, 64);
        for (int i = 0; i < n; ++i) {
            int np = peds[i].handle;
            if (np && np != ped && callBool(d4off::DOES_ENTITY_EXIST, np) &&
                !callBool(d4off::IS_PED_A_PLAYER, np) &&
                !callBool(d4off::IS_ENTITY_DEAD, np, 0) &&
                callBool(d4off::IS_PED_IN_COMBAT, np, ped)) {
                callVoid(d4off::SET_ENTITY_HEALTH, np, 0, 0);
            }
        }
        return "OK";
    }
    if (op == "ext_world_explode_vehs") {
        if (!ped) return "NO_PED";
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        int curV = getCurrentDrivenVeh(ped);
        PoolEnt vehs[64];
        int n = collectVehiclesNear(base, me, 95.0f, curV, vehs, 64);
        for (int i = 0; i < n; ++i) {
            int nv = vehs[i].handle;
            if (nv && nv != curV && nv != veh &&
                callBool(d4off::DOES_ENTITY_EXIST, nv) &&
                !callBool(d4off::IS_ENTITY_DEAD, nv, 0)) {
                callVoid(d4off::EXPLODE_VEHICLE, nv, 1, 0);
            }
        }
        return "OK";
    }
    if (op == "ext_misc_mobile_radio") {
        g_st.mobileRadioOn = (toInt(p, 1, 0) != 0);
        callVoid(d4off::SET_MOBILE_RADIO_ENABLED_DURING_GAMEPLAY, g_st.mobileRadioOn ? 1 : 0);
        callVoid(d4off::SET_MOBILE_PHONE_RADIO_STATE, g_st.mobileRadioOn ? 1 : 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_misc_radio_skip") {
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        if (!base) return "NO_RADIO";
        uint8_t* station = *reinterpret_cast<uint8_t* const*>(base + OFF_PLAYER_RADIO_STATION);
        if (reinterpret_cast<uintptr_t>(station) <= 0x10000ULL) return "NO_RADIO";
        if (ensureRadioHookInstalled(base)) {
            g_radioSkipRequested.store(true, std::memory_order_release);
            return "OK";
        }
        return "NO_RADIO";
    }
    if (op == "ext_misc_hide_radar") {
        g_st.hideRadarOn = (toInt(p, 1, 0) != 0);
        callVoid(d4off::DISPLAY_RADAR, g_st.hideRadarOn ? 0 : 1);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_misc_hide_hud") {
        g_st.hideFullHudOn = (toInt(p, 1, 0) != 0);
        callVoid(d4off::DISPLAY_HUD, g_st.hideFullHudOn ? 0 : 1);
        callVoid(d4off::DISPLAY_RADAR, (g_st.hideFullHudOn || g_st.hideRadarOn) ? 0 : 1);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_misc_bigmap") {
        g_st.bigMapOn = (toInt(p, 1, 0) != 0);
        callVoid(d4off::SET_BIGMAP_ACTIVE, g_st.bigMapOn ? 1 : 0, 0);
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_misc_cam_mode") {
        int m = toInt(p, 1, 0); // 0=Near, 1=Mid, 2=Far, 3->4=First Person
        int mode = (m == 3) ? 4 : std::max(0, std::min(2, m));
        // Clear GTA V's global view-mode override context slots so camControlHelper::Update
        // reads ms_ViewModesForContexts[ctx] for Near/Mid/Far even when Independent Camera Modes is OFF
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        if (base) {
            *reinterpret_cast<int32_t*>(base + OFF_CAM_OVERRIDE_FP_CTX)  = -1;
            *reinterpret_cast<int32_t*>(base + OFF_CAM_OVERRIDE_TP_CTX)  = -1;
            *reinterpret_cast<int32_t*>(base + OFF_CAM_OVERRIDE_TP_MODE) = (mode == 4) ? 0 : mode;
        }
        for (int ctx = 0; ctx < 8; ++ctx) {
            callVoid(d4off::SET_CAM_VIEW_MODE_FOR_CONTEXT, ctx, mode);
        }
        callVoid(d4off::SET_FOLLOW_PED_CAM_VIEW_MODE, mode);
        callVoid(d4off::SET_FOLLOW_VEHICLE_CAM_VIEW_MODE, mode);
        if (base) {
            *reinterpret_cast<int32_t*>(base + OFF_CAM_OVERRIDE_FP_CTX)  = -1;
            *reinterpret_cast<int32_t*>(base + OFF_CAM_OVERRIDE_TP_CTX)  = -1;
            *reinterpret_cast<int32_t*>(base + OFF_CAM_OVERRIDE_TP_MODE) = (mode == 4) ? 0 : mode;
        }
        return "OK";
    }
    if (op == "ext_misc_cinematic") {
        bool on = toInt(p, 1, 0) != 0;
        if (on) stopTopDown();
        g_st.cinematicCamOn = on;
        if (on) {
            g_st.cinematicCamShotIdx = 0;
            g_st.cinematicCamShotTicks = 0;
            g_st.cinematicCamHasPos = false;
            callVoid(d4off::SET_CINEMATIC_BUTTON_ACTIVE, 1);
            callVoid(d4off::SET_CINEMATIC_MODE_ACTIVE, 1);
            callVoid(d4off::FORCE_CINEMATIC_RENDERING_THIS_UPDATE, 1);
        } else {
            disableCinematicScriptCam();
            callVoid(d4off::FORCE_CINEMATIC_RENDERING_THIS_UPDATE, 0);
            callVoid(d4off::SET_CINEMATIC_MODE_ACTIVE, 0);
        }
        refreshContinuousFlag();
        return "OK";
    }
    if (op == "ext_misc_stop_shake") {
        if (p.size() > 1) {
            bool on = toInt(p, 1, 0) != 0;
            g_st.noCamShakeOn = on;
            if (on) suppressAllCameraShakes(true);
            refreshContinuousFlag();
        } else {
            suppressAllCameraShakes(true);
        }
        return "OK";
    }
    if (op == "ext_misc_play_cutscene") {
        std::string name = p.size() > 1 ? p[1] : "";
        if (!name.empty()) {
            if (g_st.cutState != 0 || callBool(d4off::IS_CUTSCENE_ACTIVE)) {
                callVoid(d4off::STOP_CUTSCENE_IMMEDIATELY);
                cleanupCutsceneResources();
            }
            disableCinematicScriptCam();
            bool hadTouchMode = g_st.freeCamOn || g_st.noClipOn || g_st.vehFlyOn || g_st.spoonerOn || g_st.spoonerCamOn;
            if (g_st.freeCamHandle != -1 || g_st.freeCamOn || g_st.spoonerCamOn) {
                disableFreeCam();
            } else if (g_st.spoonerGrabbed) {
                releaseSpoonerCarry();
            }
            if (g_st.noClipOn) {
                disableNoClip(ped);
            }
            if (g_st.vehFlyOn) {
                g_st.vehFlyOn = false;
            }
            if (g_st.spoonerOn) {
                g_st.spoonerOn = false;
                g_st.spoonerObjMode = false;
                g_st.spoonerEnt = 0;
            }
            if (hadTouchMode) {
                if (D4NitroHudShm* shm = ensureNitroHudShm()) {
                    shm->touchAbortSeq = shm->touchAbortSeq + 1U;
                }
            }
            if (g_st.tpState != 0 || g_st.tpPinnedInterior != 0) {
                abortSafeTeleport(true);
            }
            g_st.pendingCutscene = name;
            g_st.pendingCutsceneTicks = 0;
            g_st.cutState = 1;
            g_st.cutTicks = 0;
            g_st.cutLastSec = -1;
            // Pre-request North Yankton IPLs immediately for Prologue cutscenes so they stream in parallel
            if (name.rfind("pro_", 0) == 0) {
                ensureNorthYanktonIplsForCutscene();
            } else if (name.rfind("trv_1_", 0) == 0) {
                ensureTrevorTrailerIplForCutscene();
            }
            callVoid(d4off::REQUEST_CUTSCENE, ptrArg(name.c_str()), 8);
            refreshContinuousFlag();
        }
        return "OK";
    }
    if (op == "ext_misc_stop_cutscene") {
        callVoid(d4off::STOP_CUTSCENE_IMMEDIATELY);
        cleanupCutsceneResources();
        return "OK";
    }
    if (op == "ext_misc_fake_wanted") {
        callVoid(d4off::SET_FAKE_WANTED_LEVEL, toInt(p, 1, 0));
        return "OK";
    }
    if (op == "ext_misc_reset_all") {
        stopTopDown();
        disableFreeCam();
        g_st.cinematicCamOn = false;
        disableCinematicScriptCam();
        callVoid(d4off::FORCE_CINEMATIC_RENDERING_THIS_UPDATE, 0);
        callVoid(d4off::SET_CINEMATIC_MODE_ACTIVE, 0);
        g_st.noCamShakeOn = false;
        if (g_st.cutState != 0 || callBool(d4off::IS_CUTSCENE_ACTIVE)) {
            callVoid(d4off::STOP_CUTSCENE_IMMEDIATELY);
            cleanupCutsceneResources();
        }
        disableNoClip(ped);
        releaseForgeEnt(false);
        g_gpCfg.forgeHolding.store(false, std::memory_order_relaxed);
        g_st.vehFlyOn = false;
        releaseSpoonerCarry();
        g_st.spoonerOn = false;
        g_st.spoonerCamOn = false;
        g_st.spoonerObjMode = false;
        g_st.spoonerEnt = 0;
        finishSpawn();
        g_st.spawnWatchFrames = g_st.spawnSettleFrames = 0;
        g_st.spawnSettleVeh = g_st.spawnPrevVeh = g_st.lastHandledSpawnVeh = 0;
        g_st.spawnSettleModel = 0;
        g_st.gravGunOn = false;
        g_st.forgeGunOn = false;
        g_st.gravEnt = 0;
        g_st.magnetGunOn = false;
        g_st.revivalGunOn = false;
        g_st.kaboomGunOn = false;
        g_st.oneHitKillOn = false;
        g_st.autoKillEnemiesOn = false;
        g_st.triggerBotOn = false;
        g_st.forceGunOn = false;
        g_st.soulSwitchGunOn = false;
        g_st.weapRestoreGuardFrames = 0;
        g_st.weapRestoreGuardPed = 0;
        g_st.soulLastPed = 0;
        g_st.soulWasSwitching = false;
        g_st.triggerFxGunMode = 0;
        if (g_st.bulletSwapHash != 0) {
            callVoid(d4off::REMOVE_WEAPON_ASSET, g_st.bulletSwapHash);
            g_st.bulletSwapHash = 0;
        }
        if (g_st.pedShooterHash != 0) {
            callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.pedShooterHash);
            g_st.pedShooterHash = 0;
        }
        if (g_st.vehShooterHash != 0) {
            callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.vehShooterHash);
            g_st.vehShooterHash = 0;
        }
        g_st.seatbeltOn = false;
        g_st.noRagdollOn = false;
        g_st.infAmmoOn = false;
        g_st.invisWeapOn = false;
        g_st.proofBullet = g_st.proofFire = g_st.proofExplosion = false;
        g_st.proofCollision = g_st.proofMelee = g_st.proofDrown = false;
        g_st.tinyPedOn = false;
        g_st.freezePlayerOn = false;
        g_st.tpGunOn = false;
        cancelPendingPvAction();
        if (g_st.tpState != 0 || g_st.tpPinnedInterior != 0) {
            abortSafeTeleport(true);
        }
        if (g_st.respawnLayer2LoadScene && callBool(d4off::IS_NEW_LOAD_SCENE_ACTIVE)) {
            callVoid(d4off::NEW_LOAD_SCENE_STOP);
        }
        g_st.respawnLayer2LoadScene = false;
        if (g_st.respawnLayer2Frozen || g_st.respawnFrozenWait > 0) {
            if (ped && callBool(d4off::DOES_ENTITY_EXIST, ped)) {
                callVoid(d4off::FREEZE_ENTITY_POSITION, ped, 0);
                callVoid(d4off::SET_ENTITY_COLLISION, ped, 1, 1);
                callVoid(d4off::SET_PLAYER_CONTROL, player, 1, 0);
            }
            g_st.respawnLayer2Frozen = false;
            g_st.respawnFrozenWait = 0;
            if (isRespawnInProgress()) {
                if (g_st.respawnGuardState == 1 && g_st.savedStoryModel != 0) {
                    callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.savedStoryModel);
                }
                if (g_st.respawnPreRequested && g_st.activeCustomModel != 0) {
                    callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.activeCustomModel);
                }
                g_st.respawnPreRequested = false;
                g_st.respawnGuardState = 0;
                g_st.respawnStateTicks = 0;
                g_st.respawnStateStartMs = 0;
                g_st.respawnLastTickMs = 0;
            }
            if (callBool(d4off::IS_SCREEN_FADED_OUT) || callBool(d4off::IS_SCREEN_FADING_OUT)) {
                callVoid(d4off::DO_SCREEN_FADE_IN, 500);
            }
        }
        g_st.scubaBreathOn = false;
        g_st.fastRegenOn = false;
        g_st.noHeadshotOn = false;
        g_st.supermanOn = false;
        g_st.ghostRiderOn = false;
        stopGhostRiderFx(ped, veh);
        g_st.superSwimOn = false;
        g_st.rainbowNeonOn = false;
        restoreNeon();
        g_st.vehReduceGripOn = false;
        g_st.vehSlidyTyresOn = false;
        restoreDriftOnVeh(veh ? veh : g_st.lastDriftVeh);
        g_st.lastDriftVeh = 0;
        g_st.cruiseOn = false;
        g_st.cruiseVeh = 0;
        g_st.cruiseSpeed = 0.0f;
        g_st.towModeOn = false;
        detachTowedVehicle();
        g_st.childLocksOn = false;
        restoreChildLocks(veh);
        g_st.increasedMassOn = false;
        restoreVehicleMass(g_gtavBase.load(std::memory_order_acquire));
        g_st.driveOnWaterOn = false;
        cleanupWaterPlatform();
        g_st.vehJumpMode = 0;
        g_st.forcefieldMode = 0;
        g_st.rapidFireOn = false;
        g_st.burnModeOn = false;
        stopBurnModeFx(ped);
        g_st.walkUnderwaterOn = false;
        g_st.ignoredByAllOn = false;
        g_st.ignorePedOn = false;
        g_st.neverWantedOn = false;
        g_st.freezeWantedOn = false;
        g_st.frozenWantedLevel = 0;
        g_st.noRestrictedAreasOn = false;
        callVoid(d4off::SET_MAX_WANTED_LEVEL, 5);
        callVoid(d4off::SET_WANTED_LEVEL_MULTIPLIER, f2u(1.0f));
        callVoid(d4off::SET_DISPATCH_COPS_FOR_PLAYER, player, 1);
        callVoid(d4off::SET_POLICE_IGNORE_PLAYER, player, 0);
        callVoid(d4off::SET_EVERYONE_IGNORE_PLAYER, player, 0);
        callVoid(d4off::SET_IGNORE_LOW_PRIORITY_SHOCKING_EVENTS, player, 0);
        callVoid(d4off::SET_PLAYER_CAN_BE_HASSLED_BY_GANGS, player, 1);
        if (ped && callInt(d4off::GET_PLAYER_WANTED_LEVEL, player) != 0) {
            callVoid(d4off::CLEAR_PLAYER_WANTED_LEVEL, player);
            callVoid(d4off::SET_PLAYER_WANTED_LEVEL, player, 0, 0);
            callVoid(d4off::SET_PLAYER_WANTED_LEVEL_NOW, player, 0);
        }
        g_st.vehInfRocketOn = false;
        g_st.empModeOn = false;
        g_st.riotModeOn = false;
        g_st.freezePedsOn = false;
        unfreezeTrackedPeds();
        g_st.fireworksOn = false;
        g_st.meteorsOn = false;
        g_st.jumpAroundOn = false;
        g_st.hideRadarOn = false;
        g_st.hideFullHudOn = false;
        g_st.bigMapOn = false;
        callVoid(d4off::SET_BIGMAP_ACTIVE, 0, 0);
        g_st.mobileRadioOn = false;
        callVoid(d4off::SET_MOBILE_RADIO_ENABLED_DURING_GAMEPLAY, 0);
        g_st.syncSysClockOn = false;
        if (g_st.snowOnTerrain.exchange(false, std::memory_order_acq_rel)) {
            applySnowOnTerrain(false);
        }
        g_st.loopPtfxMode = 0;
        g_st.pendingPtfxMode = 0;
        g_st.pendingAnimDict.clear();
        g_st.pendingAnimName.clear();
        g_st.pendingAnimTicks = 0;
        if (!g_st.loadedAnimDict.empty()) {
            callVoid(d4off::REMOVE_ANIM_DICT, ptrArg(g_st.loadedAnimDict.c_str()));
            g_st.loadedAnimDict.clear();
        }
        g_st.customVehDensity = -1.0f;
        g_st.customPedDensity = -1.0f;
        g_st.torqueMult = 1.0f;
        g_st.powerMult = 0.0f;
        g_st.nitroOn = false;
        resetNitroSession(true);
        if (g_nitroShm) {
            g_nitroShm->nitroConfig &= ~(1U << 7);
            g_nitroShm->wantTelemetry &= ~2U;
        }
        g_gpCfg.nitroArmed.store(false, std::memory_order_relaxed);
        g_gpCfg.nitroHeld.store(false, std::memory_order_relaxed);
        if (g_st.lastPowerVeh) restoreTopSpeedOnVeh(g_st.lastPowerVeh);
        if (veh && veh != g_st.lastPowerVeh) restoreTopSpeedOnVeh(veh);
        g_st.lastPowerVeh = 0;
        g_st.lastPowerApplied = 0.0f;
        if (veh && callBool(d4off::DOES_ENTITY_EXIST, veh)) {
            callVoid(d4off::SET_VEHICLE_CHEAT_POWER_INCREASE, veh, f2u(1.0f));
            callVoid(d4off::SET_VEHICLE_INDICATOR_LIGHTS, veh, 0, 0);
            callVoid(d4off::SET_VEHICLE_INDICATOR_LIGHTS, veh, 1, 0);
        }
        g_st.pendingWalkClip.clear();
        cancelPendingWeaponRefs();
        if (g_st.releaseWeaponAssetHash != 0) {
            callVoid(d4off::REMOVE_WEAPON_ASSET, g_st.releaseWeaponAssetHash);
            g_st.releaseWeaponAssetHash = 0;
            g_st.releaseWeaponAssetTicks = 0;
        }
        g_st.lastPedStateApplied = 0;
        callVoid(d4off::SET_PLAYER_WEAPON_DAMAGE_MODIFIER, player, f2u(1.0f));
        callVoid(d4off::SET_PLAYER_HEALTH_RECHARGE_MULTIPLIER, player, f2u(1.0f));
        callVoid(d4off::SET_SWIM_MULTIPLIER_FOR_PLAYER, player, f2u(1.0f));
        callVoid(d4off::SET_ARTIFICIAL_LIGHTS_STATE, 0);
        callVoid(d4off::SET_RIOT_MODE_ENABLED, 0);
        callVoid(d4off::DISPLAY_RADAR, 1);
        callVoid(d4off::DISPLAY_HUD, 1);
        callVoid(d4off::SET_NIGHTVISION, 0);
        callVoid(d4off::SET_SEETHROUGH, 0);
        callVoid(d4off::CLEAR_TIMECYCLE_MODIFIER);
        callVoid(d4off::UNLOAD_ALL_CLOUD_HATS);
        callVoid(d4off::SET_FAKE_WANTED_LEVEL, 0);
        callVoid(d4off::SET_TIME_SCALE, f2u(1.0f));
        callVoid(d4off::PAUSE_CLOCK, 0);
        clearWardrobePins(ped);
        g_st.pendingPedAppearKeepWard = false;
        if (ped) {
            applyPlayerProofs(ped);
            restoreTinyPed(g_gtavBase.load(std::memory_order_acquire));
            callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 223, 0);
            callVoid(d4off::FREEZE_ENTITY_POSITION, ped, 0);
            callVoid(d4off::SET_ENABLE_SCUBA, ped, 0);
            callVoid(d4off::SET_PED_DIES_IN_WATER, ped, 1);
            callVoid(d4off::SET_PED_DIES_IN_SINKING_VEHICLE, ped, 1);
            callVoid(d4off::SET_PED_MAX_TIME_UNDERWATER, ped, f2u(10.0f));
            callVoid(d4off::SET_PED_SUFFERS_CRITICAL_HITS, ped, 1);
            callVoid(d4off::CLEAR_FACIAL_IDLE_ANIM_OVERRIDE, ped);
            callVoid(d4off::RESET_PED_MOVEMENT_CLIPSET, ped, f2u(0.25f));
            callVoid(d4off::CLEAR_PED_WETNESS, ped);
            callVoid(d4off::SET_PED_INFINITE_AMMO, ped, 0, 0);
            {
                uint32_t curW = callU32(d4off::GET_SELECTED_PED_WEAPON, ped);
                if (curW != 0 && curW != 0xA2719263U) {
                    callVoid(d4off::SET_PED_INFINITE_AMMO, ped, 0, curW);
                }
            }
            callVoid(d4off::SET_PED_INFINITE_AMMO_CLIP, ped, 0);
            restoreInvisWeap(ped);
            callVoid(d4off::STOP_ENTITY_FIRE, ped);
            callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 32, 1);
            callVoid(d4off::SET_PED_CAN_BE_KNOCKED_OFF_VEHICLE, ped, 0);
            callVoid(d4off::SET_PED_CAN_BE_DRAGGED_OUT, ped, 1);
            callVoid(d4off::SET_PED_STAY_IN_VEHICLE_WHEN_JACKED, ped, 0);
            if (g_st.seatbeltBlockedRagdoll) {
                callVoid(d4off::SET_PED_RAGDOLL_ON_COLLISION, ped, 1);
                callVoid(d4off::SET_PED_CAN_RAGDOLL, ped, 1);
                callVoid(d4off::SET_PED_CAN_RAGDOLL_FROM_PLAYER_IMPACT, ped, 1);
                g_st.seatbeltBlockedRagdoll = false;
            }
        } else {
            g_st.seatbeltBlockedRagdoll = false;
        }
        refreshContinuousFlag();
        return "OK";
    }
    return "ERR:unknown_op:" + op;
}

static void tickContinuous(int frame) {
    if (!g_st.scene.empty()) tickScene();
    // 0a. Ped-independent lightweight world/HUD/weather ticks (zero ped/vehicle/weapon natives!)
    if (g_st.customVehDensity >= 0.0f) {
        callVoid(d4off::SET_VEHICLE_DENSITY_MULTIPLIER_THIS_FRAME, f2u(g_st.customVehDensity));
        callVoid(d4off::SET_RANDOM_VEHICLE_DENSITY_MULTIPLIER_THIS_FRAME, f2u(g_st.customVehDensity));
        callVoid(d4off::SET_PARKED_VEHICLE_DENSITY_MULTIPLIER_THIS_FRAME, f2u(g_st.customVehDensity));
    }
    if (g_st.customPedDensity >= 0.0f) {
        callVoid(d4off::SET_PED_DENSITY_MULTIPLIER_THIS_FRAME, f2u(g_st.customPedDensity));
        callVoid(d4off::SET_SCENARIO_PED_DENSITY_MULTIPLIER_THIS_FRAME, f2u(g_st.customPedDensity), f2u(g_st.customPedDensity));
    }
    if (g_st.snowOnTerrain.load(std::memory_order_relaxed) && ((frame & 63U) == 0)) {
        applySnowOnTerrain(true);
    }
    if (g_st.hideFullHudOn) {
        callVoid(d4off::HIDE_HUD_AND_RADAR_THIS_FRAME);
    } else if (g_st.hideRadarOn) {
        callVoid(d4off::DISPLAY_RADAR, 0);
    } else if (g_st.bigMapOn && (frame % 30 == 0)) {
        callVoid(d4off::SET_BIGMAP_ACTIVE, 1, 0);
    }
    if (g_st.syncSysClockOn && (frame % 60 == 0)) {
        std::time_t now = std::time(nullptr);
        struct tm lt{};
        localtime_r(&now, &lt);
        callVoid(d4off::SET_CLOCK_TIME, lt.tm_hour, lt.tm_min, lt.tm_sec);
    }
    if (g_st.noCamShakeOn) {
        suppressAllCameraShakes(false);
    }
    if (g_st.cutState != 0) {
        tickCutscenePlayer();
    }

    // Fast exit when no ped/vehicle/weapon continuous feature is active
    if (g_st.topDownCam != -1 && !updateTopDown(callInt(d4off::PLAYER_PED_ID), false, frame)) stopTopDown();
    bool needPedWork =
        (g_st.spawnWatchFrames > 0) || (g_st.spawnSettleFrames > 0) ||
        (g_st.pvPendingAction != 0) || g_st.pvPendingSeatAfterTp || (g_st.pvLiveHandle != 0 && (frame % 45) == 0) ||
        (g_st.tpState != 0) || g_st.tpGunOn ||
        (g_st.pendingSpawnHash != 0) || (g_st.pendingPedAppearFrames > 0) ||
        g_st.wardPinActive ||
        (g_st.pendingWeaponHash != 0) || (g_st.releaseWeaponAssetHash != 0) ||
        !g_st.pendingWalkClip.empty() ||
        g_st.cinematicCamOn ||
        g_st.freeCamOn || g_st.noClipOn || g_st.vehFlyOn ||
        g_st.spoonerOn || g_st.gravGunOn || g_st.forgeGunOn ||
        (std::fabs(g_st.torqueMult - 1.0f) > 0.05f) ||
        (std::fabs(g_st.powerMult) > 0.5f) ||
        g_st.vehInfRocketOn || g_st.rainbowNeonOn ||
        g_st.vehReduceGripOn || g_st.vehSlidyTyresOn ||
        g_st.cruiseOn || g_st.towModeOn || g_st.childLocksOn ||
        g_st.increasedMassOn || g_st.driveOnWaterOn || (g_st.vehJumpMode > 0) ||
        (g_st.forcefieldMode > 0) || g_st.burnModeOn ||
        g_st.walkUnderwaterOn || g_st.ignoredByAllOn || g_st.ignorePedOn ||
        g_st.neverWantedOn || g_st.freezeWantedOn ||
        (g_st.activeCustomModel != 0) || (g_st.respawnGuardState != 0) ||
        g_st.seatbeltOn || g_st.supermanOn ||
        hasAnyProof() || g_st.tinyPedOn ||
        g_st.scubaBreathOn || g_st.noHeadshotOn || g_st.freezePlayerOn ||
        (g_st.pendingPtfxMode > 0) || (g_st.loopPtfxMode > 0) ||
        !g_st.pendingAnimDict.empty() ||
        g_st.oneHitKillOn || g_st.invisWeapOn || g_st.infAmmoOn || g_st.rapidFireOn ||
        (g_st.shooterCooldown > 0) ||
        g_st.kaboomGunOn || (g_st.triggerFxGunMode > 0) ||
        g_st.triggerBotOn || (g_st.bulletSwapHash != 0) ||
        g_st.forceGunOn || g_st.soulSwitchGunOn || (g_st.weapRestoreGuardFrames > 0) || g_st.revivalGunOn ||
        (g_st.vehShooterHash != 0) || (g_st.pedShooterHash != 0) ||
        g_st.magnetGunOn || g_st.ghostRiderOn ||
        g_st.autoKillEnemiesOn || g_st.freezePedsOn ||
        g_st.jumpAroundOn || g_st.fireworksOn || g_st.meteorsOn ||
        g_st.speedoHudOn || g_st.nitroOn || g_st.nitroIntensity > 0.005f || g_st.nitroFxCount > 0;
    if (!needPedWork) return;

    int ped = callInt(d4off::PLAYER_PED_ID);
    int player = callInt(d4off::PLAYER_ID);
    if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) {
        if (g_st.pendingSpawnType == 6) finishSpawn("player unavailable");
        if (g_st.tpState != 0 && g_st.tpStartMs > 0 && (gpNowMs() - g_st.tpStartMs) > 6500) {
            bool takeover = isRespawnInProgress() || isCutsceneOrSwitchActive();
            abortSafeTeleport(!takeover, takeover);
        }
        if (g_st.pendingWeaponHash != 0) {
            cancelPendingWeaponRefs(0, "NO_PED");
            refreshContinuousFlag();
        }
        return;
    }

    // 0. Non-Story / Mod Ped Wasted & Busted Auto-Restore Guard (zero cost when playing Story protagonist)
    if (g_st.activeCustomModel != 0 || g_st.respawnGuardState != 0) {
        if (tickNonStoryRespawnGuard(g_gtavBase.load(std::memory_order_acquire), frame, player, ped)) {
            ped = callInt(d4off::PLAYER_PED_ID);
            if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped)) return;
        }
    }

    // 0-wpn. Weapon Loadout Persistence Guard (Soul-Switch Gun & Body/Character Swap)
    if (g_st.soulSwitchGunOn || g_st.weapRestoreGuardFrames > 0) {
        tickWeaponPersistence(g_gtavBase.load(std::memory_order_acquire), frame, player, ped);
    }

    bool needVeh =
        (g_st.spawnWatchFrames > 0) || (g_st.spawnSettleFrames > 0) ||
        g_st.cinematicCamOn ||
        (g_st.freeCamOn && g_st.freeCamHandle != -1) ||
        g_st.noClipOn || g_st.vehFlyOn ||
        (std::fabs(g_st.torqueMult - 1.0f) > 0.05f) ||
        (std::fabs(g_st.powerMult) > 0.5f) ||
        g_st.vehInfRocketOn || g_st.rainbowNeonOn ||
        g_st.vehReduceGripOn || g_st.vehSlidyTyresOn ||
        g_st.cruiseOn || g_st.towModeOn || g_st.childLocksOn ||
        g_st.increasedMassOn || g_st.driveOnWaterOn || (g_st.vehJumpMode > 0) ||
        (g_st.forcefieldMode > 0) || g_st.walkUnderwaterOn ||
        g_st.rapidFireOn ||
        g_st.supermanOn || (g_st.pendingPtfxMode > 0) ||
        (g_st.loopPtfxMode > 0) || g_st.magnetGunOn ||
        g_st.ghostRiderOn || g_st.jumpAroundOn ||
        (g_st.tpState != 0) || g_st.tpGunOn ||
        g_st.speedoHudOn || g_st.nitroOn || g_st.nitroIntensity > 0.005f || g_st.nitroFxCount > 0;
    int veh = needVeh ? getCurrentDrivenVeh(ped) : 0;

    // 0a. Unified Non-Blocking Streaming Teleport Engine
    if (g_st.tpState != 0) {
        tickSafeTeleport(frame, ped, veh, player);
    }

    // 0a-pv. Persistent Personal Vehicle Streaming & Live Tracking
    if (g_st.pvPendingAction != 0 || g_st.pvPendingSeatAfterTp || (g_st.pvLiveHandle != 0 && (frame % 45) == 0)) {
        tickPersonalVehicle(frame, player, ped);
    }

    // 0b. Trainer-spawned vehicle post-processor: Spawn at Player Position + Garage Saving + Zero Drift Settle
    if (g_st.spawnWatchFrames > 0) {
        --g_st.spawnWatchFrames;
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        int foundVeh = 0;
        if (veh && callBool(d4off::DOES_ENTITY_EXIST, veh)) {
            uintptr_t vPtr = resolveEntityPtr(base, veh);
            if ((vPtr && !wasVehPtrInSnapshot(vPtr)) ||
                (veh != g_st.spawnPrevVeh && veh != g_st.lastHandledSpawnVeh)) {
                foundVeh = veh;
            }
        }
        if (!foundVeh) {
            PoolEnt nearV[48];
            int n = collectVehiclesNear(base, g_st.spawnSnapPos, 35.0f, g_st.spawnPrevVeh, nearV, 48);
            float bestD2 = 1e12f;
            for (int i = 0; i < n; ++i) {
                if (!wasVehPtrInSnapshot(nearV[i].ptr) && nearV[i].distSq < bestD2 &&
                    callBool(d4off::DOES_ENTITY_EXIST, nearV[i].handle)) {
                    foundVeh = nearV[i].handle;
                    bestD2 = nearV[i].distSq;
                }
            }
        }
        if (foundVeh) {
            g_st.lastHandledSpawnVeh = foundVeh;
            g_st.spawnWatchFrames = 0;
            if (g_st.spawnAtPlayerPos.load(std::memory_order_relaxed)) {
                bool pedInside = (veh == foundVeh);
                bool oldStillHere = (g_st.spawnPrevVeh != 0 && g_st.spawnPrevVeh != foundVeh &&
                                     callBool(d4off::DOES_ENTITY_EXIST, g_st.spawnPrevVeh));
                ScrVec3 targetPos = g_st.spawnSnapPos;
                float targetHdg = g_st.spawnSnapHdg;
                if (oldStillHere) {
                    // deleteOld=OFF: place cleanly ahead of the existing vehicle using exact bounding boxes to prevent physics overlap
                    ScrVec3 oldMn{}, oldMx{}, newMn{}, newMx{};
                    callVoid(d4off::GET_MODEL_DIMENSIONS, callU32(d4off::GET_ENTITY_MODEL, g_st.spawnPrevVeh), ptrArg(&oldMn), ptrArg(&oldMx));
                    callVoid(d4off::GET_MODEL_DIMENSIONS, callU32(d4off::GET_ENTITY_MODEL, foundVeh), ptrArg(&newMn), ptrArg(&newMx));
                    float clearY = std::max(5.2f, (oldMx.y - oldMn.y) * 0.5f + (newMx.y - newMn.y) * 0.5f + 1.4f);
                    targetPos = callVec3(d4off::GET_OFFSET_FROM_ENTITY_IN_WORLD_COORDS, g_st.spawnPrevVeh, f2u(0.0f), f2u(clearY), f2u(0.15f));
                    targetHdg = callFloat(d4off::GET_ENTITY_HEADING, g_st.spawnPrevVeh);
                }
                callVoid(d4off::SET_ENTITY_VELOCITY, foundVeh, f2u(0.0f), f2u(0.0f), f2u(0.0f));
                callVoid(d4off::SET_VEHICLE_FORWARD_SPEED, foundVeh, f2u(0.0f));
                callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, foundVeh,
                         f2u(targetPos.x), f2u(targetPos.y), f2u(targetPos.z + 0.12f), 0, 0, 0);
                callVoid(d4off::SET_ENTITY_HEADING, foundVeh, f2u(targetHdg));
                callVoid(d4off::SET_VEHICLE_ON_GROUND_PROPERLY, foundVeh, f2u(5.0f));
                callVoid(d4off::SET_ENTITY_VELOCITY, foundVeh, f2u(0.0f), f2u(0.0f), f2u(0.0f));
                callVoid(d4off::SET_VEHICLE_FORWARD_SPEED, foundVeh, f2u(0.0f));
                if (!pedInside && !oldStillHere) {
                    ScrVec3 mn{}, mx{};
                    callVoid(d4off::GET_MODEL_DIMENSIONS, callU32(d4off::GET_ENTITY_MODEL, foundVeh), ptrArg(&mn), ptrArg(&mx));
                    float sideOff = std::min(-1.6f, mn.x - 0.85f);
                    ScrVec3 side = callVec3(d4off::GET_OFFSET_FROM_ENTITY_IN_WORLD_COORDS, foundVeh, f2u(sideOff), f2u(0.0f), f2u(0.15f));
                    callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, ped, f2u(side.x), f2u(side.y), f2u(side.z), 0, 0, 0);
                }
                g_st.spawnSettleVeh = foundVeh;
                g_st.spawnSettleModel = callU32(d4off::GET_ENTITY_MODEL, foundVeh);
                g_st.spawnSettleFrames = 5;
            }
            bool persistOn = g_st.spawnPersistent.load(std::memory_order_relaxed);
            makeVehicleGarageSaveable(foundVeh, !persistOn);
            refreshContinuousFlag();
        } else if (g_st.spawnWatchFrames == 0) {
            refreshContinuousFlag();
        }
    }
    // Keep newly spawned vehicle dead-stationary during initial suspension settle frames (unless driver presses gas/brake)
    if (g_st.spawnSettleFrames > 0) {
        --g_st.spawnSettleFrames;
        if (validSpawnVehicle(g_st.spawnSettleVeh, g_st.spawnSettleModel) &&
            !callInt(d4off::GET_PED_IN_VEHICLE_SEAT, g_st.spawnSettleVeh, -1, 0)) {
            float accel = callFloat(d4off::GET_CONTROL_NORMAL, 0, 71);
            float brake = callFloat(d4off::GET_CONTROL_NORMAL, 0, 72);
            if (accel > 0.1f || brake > 0.1f) {
                g_st.spawnSettleFrames = 0;
            } else {
                callVoid(d4off::SET_ENTITY_VELOCITY, g_st.spawnSettleVeh, f2u(0.0f), f2u(0.0f), f2u(0.0f));
                callVoid(d4off::SET_VEHICLE_FORWARD_SPEED, g_st.spawnSettleVeh, f2u(0.0f));
            }
        } else {
            g_st.spawnSettleFrames = 0;
        }
        if (g_st.spawnSettleFrames == 0) {
            g_st.spawnSettleVeh = 0;
            g_st.spawnSettleModel = 0;
            refreshContinuousFlag();
        }
    }

    // Deferred streamed-ped appearance init (retries for up to 60 frames if pDrawHandler wasn't ready on frame 0)
    if (g_st.pendingPedAppearFrames > 0) {
        --g_st.pendingPedAppearFrames;
        if (ped && callBool(d4off::DOES_ENTITY_EXIST, ped) &&
            callU32(d4off::GET_ENTITY_MODEL, ped) == g_st.pendingPedAppearHash) {
            if (applyPedAppearanceInternal(ped, g_st.pendingPedAppearHash, g_st.pendingPedAppearPreset,
                                           true, g_st.pendingPedAppearKeepWard)) {
                bool keepWard = g_st.pendingPedAppearKeepWard;
                uint32_t doneHash = g_st.pendingPedAppearHash;
                g_st.pendingPedAppearFrames = 0;
                g_st.pendingPedAppearHash = 0;
                g_st.pendingPedAppearPreset = 0;
                g_st.pendingPedAppearKeepWard = false;
                if (keepWard && g_st.wardPinActive && g_st.wardPinModelHash == doneHash) {
                    g_st.wardPinLastPed = 0;
                    for (int c = 0; c < 12; ++c) g_st.wardCompWatch[c] = {};
                    for (int p = 0; p < 5; ++p) g_st.wardPropWatch[p] = {};
                }
                refreshContinuousFlag();
            }
        } else if (g_st.pendingPedAppearFrames == 0) {
            g_st.pendingPedAppearHash = 0;
            g_st.pendingPedAppearPreset = 0;
            g_st.pendingPedAppearKeepWard = false;
            refreshContinuousFlag();
        }
        if (g_st.pendingPedAppearFrames == 0) {
            refreshContinuousFlag();
        }
    }

    // A request belongs to the original driver and vehicle until creation.
    if (g_st.pendingSpawnType == 6 && (g_st.spawnOwnerPed != ped ||
        callU32(d4off::GET_ENTITY_MODEL, ped) != g_st.spawnOwnerModel ||
        (g_st.spawnPrevVeh && !validSpawnVehicle(g_st.spawnPrevVeh, g_st.spawnPrevModel)) ||
        getCurrentDrivenVeh(ped) != g_st.spawnPrevVeh || isRespawnInProgress() ||
        isCutsceneOrSwitchActive() || callBool(d4off::IS_ENTITY_DEAD, ped, 0))) {
        finishSpawn("player or vehicle changed");
    }
    if (g_st.pendingSpawnHash != 0) {
        const bool vehicleSpawn = g_st.pendingSpawnType == 2 || g_st.pendingSpawnType == 4 || g_st.pendingSpawnType == 6;
        const bool loaded = callBool(d4off::HAS_MODEL_LOADED, g_st.pendingSpawnHash);
        if (loaded && vehicleSpawn && !isModelValidVehicle(g_st.pendingSpawnHash)) {
            finishSpawn("model no longer valid");
        } else if (loaded) {
            int spawned = 0;
            ScrVec3 pos;
            float hdg;
            if (isAnyFreeCamActive() && g_st.pendingSpawnType >= 1 && g_st.pendingSpawnType <= 3) {
                ScrVec3 d = rotToDir(g_st.freeCamPitch, g_st.freeCamYaw);
                ScrVec3 endPt{};
                int hit = raycastFromCam(16.0f, ped, &endPt);
                if (hit || (endPt.x != 0.0f || endPt.y != 0.0f || endPt.z != 0.0f)) {
                    float dx = endPt.x - g_st.freeCamPos.x;
                    float dy = endPt.y - g_st.freeCamPos.y;
                    float dz = endPt.z - g_st.freeCamPos.z;
                    float dist = std::sqrt(dx * dx + dy * dy + dz * dz);
                    float placeDist = std::max(3.5f, std::min(10.0f, dist - 1.2f));
                    pos = ScrVec3(g_st.freeCamPos.x + d.x * placeDist,
                                  g_st.freeCamPos.y + d.y * placeDist,
                                  g_st.freeCamPos.z + d.z * placeDist);
                } else {
                    pos = ScrVec3(g_st.freeCamPos.x + d.x * 8.5f,
                                  g_st.freeCamPos.y + d.y * 8.5f,
                                  g_st.freeCamPos.z + d.z * 8.5f);
                }
                hdg = g_st.freeCamYaw;
            } else {
                pos = (g_st.pendingSpawnType == 2 && g_st.spawnAtPlayerPos.load(std::memory_order_relaxed))
                    ? callVec3(d4off::GET_ENTITY_COORDS, ped, 1)
                    : callVec3(d4off::GET_OFFSET_FROM_ENTITY_IN_WORLD_COORDS, ped, f2u(0.0f), f2u(4.5f), f2u(0.3f));
                hdg = callFloat(d4off::GET_ENTITY_HEADING, ped);
            }
            if (g_st.pendingSpawnType == 1) {
                spawned = callInt(d4off::CREATE_OBJECT, g_st.pendingSpawnHash, f2u(pos.x), f2u(pos.y), f2u(pos.z), 1, 1, g_st.spnSpawnDynamic ? 1 : 0);
                if (spawned) {
                    callVoid(d4off::SET_ENTITY_DYNAMIC, spawned, g_st.spnSpawnDynamic ? 1 : 0);
                    if (!g_st.spnSpawnDynamic) {
                        callVoid(d4off::FREEZE_ENTITY_POSITION, spawned, 1);
                    }
                }
            } else if (g_st.pendingSpawnType == 2) {
                spawned = callInt(d4off::CREATE_VEHICLE, g_st.pendingSpawnHash, f2u(pos.x), f2u(pos.y), f2u(pos.z + 0.3f), f2u(hdg), 0, 0, 0);
                if (!validSpawnVehicle(spawned, g_st.pendingSpawnHash)) spawned = 0;
                if (spawned) {
                    callVoid(d4off::SET_VEHICLE_ON_GROUND_PROPERLY, spawned, f2u(5.0f));
                    makeVehicleGarageSaveable(spawned, !g_st.spawnPersistent.load(std::memory_order_relaxed));
                }
            } else if (g_st.pendingSpawnType == 3) {
                spawned = callInt(d4off::CREATE_PED, 4, g_st.pendingSpawnHash, f2u(pos.x), f2u(pos.y), f2u(pos.z), f2u(hdg), 1, 0);
                if (spawned) {
                    applyPedAppearanceInternal(spawned, g_st.pendingSpawnHash, g_st.pendingSpawnHeritagePreset, false);
                    if (g_st.spnSpawnStillPeds) {
                        callVoid(d4off::CLEAR_PED_TASKS_IMMEDIATELY, spawned);
                        callVoid(d4off::FREEZE_ENTITY_POSITION, spawned, 1);
                        callVoid(d4off::SET_PED_CONFIG_FLAG, spawned, 128, 0);
                        callVoid(d4off::SET_PED_CONFIG_FLAG, spawned, 208, 1);
                        callVoid(d4off::SET_PED_CONFIG_FLAG, spawned, 294, 1);
                    }
                }
            } else if (g_st.pendingSpawnType == 4 && validSpawnVehicle(g_st.pendingCloneSrc, g_st.pendingSpawnHash)) {
                ScrVec3 cp = callVec3(d4off::GET_OFFSET_FROM_ENTITY_IN_WORLD_COORDS, g_st.pendingCloneSrc, f2u(3.2f), f2u(0.0f), f2u(0.2f));
                float ch = callFloat(d4off::GET_ENTITY_HEADING, g_st.pendingCloneSrc);
                spawned = callInt(d4off::CREATE_VEHICLE, g_st.pendingSpawnHash, f2u(cp.x), f2u(cp.y), f2u(cp.z), f2u(ch), 0, 0, 0);
                if (!validSpawnVehicle(spawned, g_st.pendingSpawnHash)) spawned = 0;
                if (spawned) {
                    int32_t pri = 0, sec = 0, pearl = 0, whl = 0;
                    callVoid(d4off::GET_VEHICLE_COLOURS, g_st.pendingCloneSrc, ptrArg(&pri), ptrArg(&sec));
                    callVoid(d4off::GET_VEHICLE_EXTRA_COLOURS, g_st.pendingCloneSrc, ptrArg(&pearl), ptrArg(&whl));
                    callVoid(d4off::SET_VEHICLE_COLOURS, spawned, pri, sec);
                    callVoid(d4off::SET_VEHICLE_EXTRA_COLOURS, spawned, pearl, whl);
                    callVoid(d4off::SET_VEHICLE_MOD_KIT, spawned, 0);
                    int wt = callInt(d4off::GET_VEHICLE_WHEEL_TYPE, g_st.pendingCloneSrc);
                    callVoid(d4off::SET_VEHICLE_WHEEL_TYPE, spawned, wt);
                    callVoid(d4off::SET_VEHICLE_WINDOW_TINT, spawned, callInt(d4off::GET_VEHICLE_WINDOW_TINT, g_st.pendingCloneSrc));
                    for (int sl = 0; sl <= 48; ++sl) {
                        int mv = callInt(d4off::GET_VEHICLE_MOD, g_st.pendingCloneSrc, sl);
                        if (mv >= 0) callVoid(d4off::SET_VEHICLE_MOD, spawned, sl, mv, 0);
                    }
                    makeVehicleGarageSaveable(spawned, true);
                }
            } else if (g_st.pendingSpawnType == 5) {
                if (ped && callBool(d4off::DOES_ENTITY_EXIST, ped) && !isRespawnInProgress() && !isCutsceneOrSwitchActive() &&
                    !callBool(d4off::IS_PLAYER_DEAD, player) && !callBool(d4off::IS_ENTITY_DEAD, ped, 0) &&
                    !callBool(d4off::IS_PED_FATALLY_INJURED, ped) && !callBool(d4off::IS_PLAYER_BEING_ARRESTED, player, 1)) {
                    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
                    ScrVec3 prevPos = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
                    float   prevHdg = callFloat(d4off::GET_ENTITY_HEADING, ped);
                    capturePedWeaponLoadout(base, ped, g_st.savedWeaponLoadout);
                    if (!g_st.noClipOn) callVoid(d4off::SET_ENTITY_COLLISION, ped, 1, 1);
                    recordPlayerModelChange(ped, g_st.pendingSpawnHash, g_st.pendingSpawnHeritagePreset);
                    callVoid(d4off::SET_PLAYER_MODEL, player, g_st.pendingSpawnHash);
                    int newPed = callInt(d4off::PLAYER_PED_ID);
                    if (newPed && callBool(d4off::DOES_ENTITY_EXIST, newPed)) {
                        initAppliedPlayerPedAppearance(newPed, g_st.pendingSpawnHash, g_st.pendingSpawnHeritagePreset);
                        if (hasAnyProof()) applyPlayerProofs(newPed);
                        if (g_st.tinyPedOn) applyTinyPed(base, newPed);
                        float tmpGz = 0.0f, tmpFoot = 1.0f;
                        stabilizeAppliedPlayerPed(base, player, newPed, g_st.pendingSpawnHash, prevPos, prevHdg, false, tmpGz, tmpFoot);
                        if (g_st.savedWeaponLoadout.isNonEmpty() && callBool(d4off::IS_PED_HUMAN, newPed)) {
                            restorePedWeaponLoadout(newPed, g_st.savedWeaponLoadout, true, false);
                            armWeaponRestoreGuard(newPed, 60);
                        }
                        g_st.soulLastPed = newPed;
                        g_st.soulLastInvCount = readPedInventoryCount(base, newPed);
                        g_st.soulLastSelectedWpn = callU32(d4off::GET_SELECTED_PED_WEAPON, newPed);
                        ped = newPed;
                        veh = needVeh ? getCurrentDrivenVeh(ped) : 0;
                    }
                }
            } else if (g_st.pendingSpawnType == 6) {
                uint32_t sf = g_st.pendingSpawnFlags;
                bool autoSit    = (sf & 1U) != 0U;
                bool deleteOld  = (sf & 2U) != 0U;
                bool invincible = (sf & 4U) != 0U;
                bool preUpgrade = (sf & 8U) != 0U;
                bool persistent = ((sf & 16U) != 0U) || g_st.spawnPersistent.load(std::memory_order_relaxed);
                bool atPlayer   = g_st.spawnAtPlayerPos.load(std::memory_order_relaxed);

                int oldVeh = getCurrentDrivenVeh(ped);
                // A passenger must never remove the vehicle belonging to a different driver.
                if (oldVeh && callInt(d4off::GET_PED_IN_VEHICLE_SEAT, oldVeh, -1, 0) != ped)
                    deleteOld = false;
                int refEnt = oldVeh ? oldVeh : ped;
                float spHdg = callFloat(d4off::GET_ENTITY_HEADING, refEnt);
                bool keepOldVeh = (!deleteOld && oldVeh && callBool(d4off::DOES_ENTITY_EXIST, oldVeh));
                ScrVec3 spPos{};
                if (atPlayer && !keepOldVeh) {
                    spPos = callVec3(d4off::GET_ENTITY_COORDS, refEnt, 1);
                } else if (keepOldVeh) {
                    ScrVec3 oldMn{}, oldMx{}, newMn{}, newMx{};
                    callVoid(d4off::GET_MODEL_DIMENSIONS, callU32(d4off::GET_ENTITY_MODEL, oldVeh), ptrArg(&oldMn), ptrArg(&oldMx));
                    callVoid(d4off::GET_MODEL_DIMENSIONS, g_st.pendingSpawnHash, ptrArg(&newMn), ptrArg(&newMx));
                    float clearY = std::max(5.2f, (oldMx.y - oldMn.y) * 0.5f + (newMx.y - newMn.y) * 0.5f + 1.4f);
                    spPos = callVec3(d4off::GET_OFFSET_FROM_ENTITY_IN_WORLD_COORDS, oldVeh, f2u(0.0f), f2u(clearY), f2u(0.25f));
                } else {
                    spPos = callVec3(d4off::GET_OFFSET_FROM_ENTITY_IN_WORLD_COORDS, refEnt, f2u(0.0f), f2u(4.5f), f2u(0.25f));
                }
                callVoid(d4off::REQUEST_COLLISION_AT_COORD, f2u(spPos.x), f2u(spPos.y), f2u(spPos.z));
                spawned = callInt(d4off::CREATE_VEHICLE, g_st.pendingSpawnHash,
                                  f2u(spPos.x), f2u(spPos.y), f2u(spPos.z + 0.15f), f2u(spHdg), 0, 0, 0);
                if (spawned == oldVeh || !validSpawnVehicle(spawned, g_st.pendingSpawnHash)) spawned = 0;
                if (spawned && autoSit && !callBool(d4off::IS_VEHICLE_DRIVEABLE, spawned, 0)) {
                    LOGE("Spawn model=%08x returned undriveable vehicle", g_st.pendingSpawnHash);
                    callVoid(d4off::DELETE_VEHICLE, ptrArg(&spawned));
                    spawned = 0;
                }
                if (spawned) {
                    callVoid(d4off::SET_ENTITY_HEADING, spawned, f2u(spHdg));
                    callVoid(d4off::SET_VEHICLE_ON_GROUND_PROPERLY, spawned, f2u(5.0f));
                    callVoid(d4off::SET_ENTITY_VELOCITY, spawned, f2u(0.0f), f2u(0.0f), f2u(0.0f));
                    callVoid(d4off::SET_VEHICLE_FORWARD_SPEED, spawned, f2u(0.0f));
                    callVoid(d4off::SET_VEHICLE_ENGINE_ON, spawned, 1, 1, 0);
                    if (invincible) {
                        callVoid(d4off::SET_ENTITY_INVINCIBLE, spawned, 1);
                        callVoid(d4off::SET_VEHICLE_TYRES_CAN_BURST, spawned, 0);
                    }
                    if (preUpgrade) {
                        callVoid(d4off::SET_VEHICLE_MOD_KIT, spawned, 0);
                        static const int kPerfSlots[5] = { 11, 12, 13, 15, 16 };
                        for (int s : kPerfSlots) {
                            int cnt = callInt(d4off::GET_NUM_VEHICLE_MODS, spawned, s);
                            if (cnt > 0) callVoid(d4off::SET_VEHICLE_MOD, spawned, s, cnt - 1, 0);
                        }
                        callVoid(d4off::TOGGLE_VEHICLE_MOD, spawned, 18, 1); // Turbo
                        callVoid(d4off::TOGGLE_VEHICLE_MOD, spawned, 22, 1); // Xenon
                        callVoid(d4off::SET_VEHICLE_TYRES_CAN_BURST, spawned, 0);
                        callVoid(d4off::SET_VEHICLE_FIXED, spawned);
                    }
                    if (autoSit) {
                        callVoid(d4off::SET_PED_INTO_VEHICLE, ped, spawned, -1);
                        if (callInt(d4off::GET_PED_IN_VEHICLE_SEAT, spawned, -1, 0) != ped) {
                            LOGE("Spawn model=%08x driver seat assignment failed", g_st.pendingSpawnHash);
                            callVoid(d4off::DELETE_VEHICLE, ptrArg(&spawned));
                            spawned = 0;
                        }
                    }
                }
                if (spawned) {
                    if (deleteOld && oldVeh && validSpawnVehicle(oldVeh, g_st.spawnPrevModel)) {
                        int delH = oldVeh;
                        callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, delH, 1, 1);
                        callVoid(d4off::DELETE_VEHICLE, ptrArg(&delH));
                    }
                    veh = getCurrentDrivenVeh(ped);
                    if (!autoSit && atPlayer && !keepOldVeh) {
                        ScrVec3 mn{}, mx{};
                        callVoid(d4off::GET_MODEL_DIMENSIONS, g_st.pendingSpawnHash, ptrArg(&mn), ptrArg(&mx));
                        float sideOff = std::min(-1.6f, mn.x - 0.85f);
                        ScrVec3 side = callVec3(d4off::GET_OFFSET_FROM_ENTITY_IN_WORLD_COORDS, spawned, f2u(sideOff), f2u(0.0f), f2u(0.15f));
                        callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, ped, f2u(side.x), f2u(side.y), f2u(side.z), 0, 0, 0);
                    }
                    makeVehicleGarageSaveable(spawned, !persistent);
                    g_st.lastHandledSpawnVeh = spawned;
                    if (!autoSit) {
                        g_st.spawnSettleVeh = spawned;
                        g_st.spawnSettleModel = g_st.pendingSpawnHash;
                        g_st.spawnSettleFrames = 5;
                    }
                }
            }
            if (spawned && g_st.pendingSpawnType != 4 && g_st.pendingSpawnType != 5 && g_st.pendingSpawnType != 6) {
                if (g_st.pendingSpawnType != 2) {
                    callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, spawned, 1, 1);
                }
                if (g_st.spnSpawnInvinc) {
                    callVoid(d4off::SET_ENTITY_INVINCIBLE, spawned, 1);
                }
                g_st.spoonerEnt = spawned;
                g_st.spoonerEntInvinc = g_st.spnSpawnInvinc;
                g_st.spoonerFrozen = (g_st.pendingSpawnType == 1 && !g_st.spnSpawnDynamic) ||
                                     (g_st.pendingSpawnType == 3 && g_st.spnSpawnStillPeds);
                g_st.spoonerEntInvis = false;
                g_st.spoonerEntNoGrav = false;
                g_st.spoonerEntNoColl = false;
                g_st.spoonerEntAttached = false;
                // Prune entries already deleted/despawned so the list stays bounded
                if (g_st.spoonerSpawned.size() >= 32) {
                    g_st.spoonerSpawned.erase(std::remove_if(g_st.spoonerSpawned.begin(), g_st.spoonerSpawned.end(),
                        [](int e) { return e == 0 || !callBool(d4off::DOES_ENTITY_EXIST, e); }), g_st.spoonerSpawned.end());
                }
                g_st.spoonerSpawned.push_back(spawned);
            }
            finishSpawn(!spawned && (g_st.pendingSpawnType == 2 || g_st.pendingSpawnType == 4 ||
                        g_st.pendingSpawnType == 6) ? "vehicle initialization failed" : nullptr);
        } else if (++g_st.pendingSpawnTicks > 180) {
            finishSpawn("model streaming timeout");
        }
    }

    // Pending walk clipset
    if (!g_st.pendingWalkClip.empty()) {
        if (callBool(d4off::HAS_ANIM_SET_LOADED, ptrArg(g_st.pendingWalkClip.c_str()))) {
            callVoid(d4off::SET_PED_MOVEMENT_CLIPSET, ped, ptrArg(g_st.pendingWalkClip.c_str()), f2u(0.25f));
            g_st.pendingWalkClip.clear();
            refreshContinuousFlag();
        } else if (++g_st.pendingWalkTicks > 120) {
            g_st.pendingWalkClip.clear();
            refreshContinuousFlag();
        }
    }

    // Pending async weapon streaming (only equips after model + weapon asset are resident & validated)
    if (g_st.pendingWeaponHash != 0) {
        if (!ped || !callBool(d4off::DOES_ENTITY_EXIST, ped) || callBool(d4off::IS_ENTITY_DEAD, ped, 0) ||
            !callBool(d4off::IS_PED_HUMAN, ped)) {
            cancelPendingWeaponRefs(0, "NO_PED");
            refreshContinuousFlag();
        } else {
            bool mdlReady = callBool(d4off::HAS_MODEL_LOADED, g_st.pendingWeaponModel);
            bool assetReady = callBool(d4off::HAS_WEAPON_ASSET_LOADED, g_st.pendingWeaponHash);
            int64_t elapsedMs = (g_st.pendingWeaponStartMs > 0) ? (gpNowMs() - g_st.pendingWeaponStartMs) : 0;
            if ((mdlReady && assetReady) || (mdlReady && g_st.pendingWeaponTicks >= 45)) {
                uint32_t wh = g_st.pendingWeaponHash;
                uint32_t wm = g_st.pendingWeaponModel;
                int wa = g_st.pendingWeaponAmmo;
                g_st.pendingWeaponHash = 0;
                g_st.pendingWeaponModel = 0;
                g_st.pendingWeaponAmmo = 0;
                g_st.pendingWeaponTicks = 0;
                g_st.pendingWeaponStartMs = 0;
                bool ok = equipLoadedWeapon(ped, wh, wm, wa);
                finishPendingWeaponCmd(ok ? "OK" : "INVALID_WEAPON");
            } else if (++g_st.pendingWeaponTicks > 120 || elapsedMs >= 2000) {
                LOGI("Weapon streaming timed out (mdl=%d asset=%d): hash=0x%08X model=0x%08X",
                     mdlReady ? 1 : 0, assetReady ? 1 : 0, g_st.pendingWeaponHash, g_st.pendingWeaponModel);
                cancelPendingWeaponRefs(0, "INVALID_WEAPON");
                refreshContinuousFlag();
            }
        }
    }
    if (g_st.releaseWeaponAssetHash != 0) {
        if (--g_st.releaseWeaponAssetTicks <= 0) {
            uint32_t rh = g_st.releaseWeaponAssetHash;
            g_st.releaseWeaponAssetHash = 0;
            g_st.releaseWeaponAssetTicks = 0;
            if (rh != g_st.pendingWeaponHash && rh != g_st.bulletSwapHash) {
                callVoid(d4off::REMOVE_WEAPON_ASSET, rh);
            }
            refreshContinuousFlag();
        }
    }

    // Cinematic Camera (native in-vehicle + smooth multi-angle on-foot)
    if (g_st.cinematicCamOn) {
        tickCinematicCam(player, ped, veh);
    }

    // Read touch inputs + screen-swipe look deltas + gamepad analog inputs lazily only when active
    float mx = 0.0f, my = 0.0f, mz = 0.0f, lx = 0.0f, ly = 0.0f, spd = 1.0f;
    float swipeDx = 0.0f, swipeDy = 0.0f;
    int act = 0;
    int holdAct = 0;
    if (g_st.freeCamOn || g_st.noClipOn || g_st.vehFlyOn || g_st.spoonerOn ||
        g_st.gravGunOn || g_st.forgeGunOn || g_st.magnetGunOn) {
        mx = g_touch.mx.load(std::memory_order_relaxed);
        my = g_touch.my.load(std::memory_order_relaxed);
        mz = g_touch.mz.load(std::memory_order_relaxed);
        lx = g_touch.lx.load(std::memory_order_relaxed);
        ly = g_touch.ly.load(std::memory_order_relaxed);
        swipeDx = g_touch.lookDeltaX.exchange(0.0f, std::memory_order_acq_rel);
        swipeDy = g_touch.lookDeltaY.exchange(0.0f, std::memory_order_acq_rel);
        swipeDx = std::max(-45.0f, std::min(45.0f, swipeDx));
        swipeDy = std::max(-45.0f, std::min(45.0f, swipeDy));
        spd = g_touch.speed.load(std::memory_order_relaxed);
        if (spd < 0.1f) spd = 1.0f;
        if (g_touch.actions.load(std::memory_order_relaxed) != 0) {
            act = g_touch.actions.exchange(0, std::memory_order_acq_rel);
        }

        if (g_gpCfg.enabled.load(std::memory_order_relaxed) &&
            g_gpCfg.analogModes.load(std::memory_order_relaxed) &&
            !g_gpCfg.menuOpen.load(std::memory_order_relaxed)) {
            float gmx = g_gpAnalog.mx.load(std::memory_order_relaxed);
            float gmy = g_gpAnalog.my.load(std::memory_order_relaxed);
            float gmz = g_gpAnalog.mz.load(std::memory_order_relaxed);
            float glx = g_gpAnalog.lx.load(std::memory_order_relaxed);
            float gly = g_gpAnalog.ly.load(std::memory_order_relaxed);
            mx = std::max(-1.0f, std::min(1.0f, mx + gmx));
            my = std::max(-1.0f, std::min(1.0f, my + gmy));
            mz = std::max(-1.0f, std::min(1.0f, mz + gmz));
            lx = std::max(-1.0f, std::min(1.0f, lx + glx));
            ly = std::max(-1.0f, std::min(1.0f, ly + gly));
            if (g_gpAnalog.speedModified.load(std::memory_order_relaxed)) {
                spd = g_gpAnalog.speed.load(std::memory_order_relaxed);
            }
            if (g_gpAnalog.actions.load(std::memory_order_relaxed) != 0) {
                act |= g_gpAnalog.actions.exchange(0, std::memory_order_acq_rel);
            }
            holdAct = g_gpAnalog.holdActions.load(std::memory_order_relaxed);
        }
    }

    // 0c. Auto-release FreeCam / Spooner / No-Clip / Vehicle Fly / Forge Gun hold immediately on player death or arrest so
    // hospital/police respawn NEVER stalls streaming focus or leaves grabbed objects frozen without collision!
    if (g_st.freeCamOn || g_st.noClipOn || g_st.vehFlyOn || g_st.spoonerOn || g_st.freeCamHandle != -1 || g_st.forgeEnt != 0) {
        bool playerDying = callBool(d4off::IS_PLAYER_DEAD, player) ||
                           callBool(d4off::IS_ENTITY_DEAD, ped, 0) ||
                           callBool(d4off::IS_PED_FATALLY_INJURED, ped) ||
                           callBool(d4off::IS_PLAYER_BEING_ARRESTED, player, 1);
        if (playerDying) {
            bool hadTouchMode = g_st.freeCamOn || g_st.noClipOn || g_st.vehFlyOn || g_st.spoonerOn || g_st.spoonerCamOn;
            if (g_st.spoonerGrabbed) {
                releaseSpoonerCarry();
            }
            if (g_st.forgeEnt != 0) {
                releaseForgeEnt(false);
                g_gpCfg.forgeHolding.store(false, std::memory_order_relaxed);
            }
            if (g_st.freeCamHandle != -1 || g_st.freeCamOn || g_st.spoonerCamOn) {
                g_st.freeCamOn = false;
                g_st.spoonerCamOn = false;
                destroyFreeCamHandle();
            }
            if (g_st.noClipOn) {
                disableNoClip(ped);
            }
            if (g_st.vehFlyOn) {
                g_st.vehFlyOn = false;
            }
            if (g_st.spoonerOn) {
                g_st.spoonerOn = false;
                g_st.spoonerObjMode = false;
                g_st.spoonerEnt = 0;
            }
            if (hadTouchMode) {
                if (D4NitroHudShm* shm = ensureNitroHudShm()) {
                    shm->touchAbortSeq = shm->touchAbortSeq + 1U;
                }
            }
            refreshContinuousFlag();
            LOGI("Released Spooner/FreeCam/NoClip/VehFly cleanly on player death/arrest");
        }
    }

    // 1. Standalone FreeCam driven by Screen Swipe + Touch Stick / Gamepad
    if (g_st.freeCamOn && !g_st.spoonerOn && g_st.freeCamHandle != -1) {
        updateFreeCamMotion(mx, my, mz, lx, ly, swipeDx, swipeDy, spd);
        if (act & 1) {
            startSafeTeleport(ped, g_st.freeCamPos.x, g_st.freeCamPos.y, g_st.freeCamPos.z,
                              g_st.freeCamYaw, false, false);
        }
    }

    // 2. No-Clip Air Walk driven by Screen Swipe + Touch Stick / Gamepad
    if (g_st.noClipOn && !isTeleportInProgress()) {
        int ent = veh ? veh : ped;
        if (ent != g_st.noClipEnt) {
            if (g_st.noClipEnt && callBool(d4off::DOES_ENTITY_EXIST, g_st.noClipEnt)) {
                callVoid(d4off::FREEZE_ENTITY_POSITION, g_st.noClipEnt, 0);
                callVoid(d4off::SET_ENTITY_COLLISION, g_st.noClipEnt, 1, 1);
            }
            g_st.noClipEnt = ent;
            g_st.noClipPos = callVec3(d4off::GET_ENTITY_COORDS, ent, 1);
            ScrVec3 cr = callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2);
            g_st.noClipYaw = cr.z;
            g_st.noClipPitch = std::max(-75.0f, std::min(75.0f, cr.x));
            callVoid(d4off::FREEZE_ENTITY_POSITION, ent, 1);
            callVoid(d4off::SET_ENTITY_COLLISION, ent, 0, 0);
        }
        bool hasLook = (std::fabs(lx) > 0.01f || std::fabs(ly) > 0.01f ||
                        std::fabs(swipeDx) > 0.001f || std::fabs(swipeDy) > 0.001f);
        if (hasLook) {
            g_st.noClipYaw -= (lx * 3.5f + swipeDx);
            g_st.noClipPitch = std::max(-75.0f, std::min(75.0f, g_st.noClipPitch + ly * 2.2f + swipeDy));
        } else {
            ScrVec3 camRot = callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2);
            g_st.noClipYaw = camRot.z;
            g_st.noClipPitch = std::max(-75.0f, std::min(75.0f, camRot.x));
        }
        ScrVec3 fwd = rotToDir(g_st.noClipPitch, g_st.noClipYaw);
        ScrVec3 right = rotToDir(0.0f, g_st.noClipYaw - 90.0f);
        float step = 0.65f * spd;
        g_st.noClipPos.x += (fwd.x * my + right.x * mx) * step;
        g_st.noClipPos.y += (fwd.y * my + right.y * mx) * step;
        g_st.noClipPos.z += (fwd.z * my + mz) * step;
        callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, ent, f2u(g_st.noClipPos.x), f2u(g_st.noClipPos.y), f2u(g_st.noClipPos.z), 0, 0, 0);
        callVoid(d4off::SET_ENTITY_HEADING, ent, f2u(g_st.noClipYaw));
        if (hasLook) {
            callVoid(d4off::SET_GAMEPLAY_CAM_RELATIVE_HEADING, f2u(0.0f));
        }
    }

    // 3. Vehicle Fly driven by Screen Swipe + Touch Stick / Gamepad
    if (g_st.vehFlyOn && veh && !isTeleportInProgress()) {
        ScrVec3 rot = callVec3(d4off::GET_ENTITY_ROTATION, veh, 2);
        if (act & 1) { // Gamepad A / HUD FLIP: Flip Upright / Level Pitch & Roll
            rot.x = 0.0f;
            callVoid(d4off::SET_ENTITY_ROTATION, veh, f2u(0.0f), f2u(0.0f), f2u(rot.z), 2, 1);
            callVoid(d4off::SET_VEHICLE_ON_GROUND_PROPERLY, veh, f2u(5.0f));
        }
        rot.z -= (lx * 2.5f + swipeDx);
        rot.x = std::max(-60.0f, std::min(60.0f, rot.x + ly * 2.0f + swipeDy));
        callVoid(d4off::SET_ENTITY_ROTATION, veh, f2u(rot.x), f2u(0.0f), f2u(rot.z), 2, 1);
        if (std::fabs(swipeDx) > 0.001f || std::fabs(lx) > 0.01f) {
            callVoid(d4off::SET_GAMEPLAY_CAM_RELATIVE_HEADING, f2u(0.0f));
        }
        ScrVec3 fwd = rotToDir(rot.x, rot.z);
        ScrVec3 right = rotToDir(0.0f, rot.z - 90.0f);
        float vSpd = 28.0f * spd;
        ScrVec3 vel(
            (fwd.x * my + right.x * mx) * vSpd,
            (fwd.y * my + right.y * mx) * vSpd,
            (fwd.z * my + mz * 0.7f) * vSpd + 0.16f
        );
        callVoid(d4off::SET_ENTITY_VELOCITY, veh, f2u(vel.x), f2u(vel.y), f2u(vel.z));
    }

    // 4. Object Spooner (Built-in FreeCam + CAM/OBJ Modes + Screen Swipe + Gamepad)
    if (g_st.spoonerOn) {
        if (act & 128) { // Toggle CAM <-> OBJ submode (Gamepad L3 or HUD button)
            g_st.spoonerObjMode = !g_st.spoonerObjMode;
            if (g_st.spoonerObjMode) releaseSpoonerCarry();
        }
        if (act & 256) g_st.spoonerDist = std::min(55.0f, g_st.spoonerDist + 1.5f);
        else if (holdAct & 256) g_st.spoonerDist = std::min(55.0f, g_st.spoonerDist + 0.35f);
        if (act & 512) g_st.spoonerDist = std::max(2.5f, g_st.spoonerDist - 1.5f);
        else if (holdAct & 512) g_st.spoonerDist = std::max(2.5f, g_st.spoonerDist - 0.35f);

        bool camControlActive = (g_st.spoonerCamOn && g_st.freeCamHandle != -1 && !g_st.spoonerObjMode);

        // GRAB / CARRY / RELEASE
        if (act & 1) {
            if (camControlActive && g_st.spoonerGrabbed &&
                g_st.spoonerEnt && callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) {
                releaseSpoonerCarry();
            } else {
                int hit = raycastFromCam(85.0f, ped, nullptr);
                if (hit && hit != ped) {
                    releaseSpoonerCarry();
                    g_st.spoonerEnt = hit;
                    callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, hit, 1, 1);
                    if (camControlActive) {
                        ScrVec3 ep = callVec3(d4off::GET_ENTITY_COORDS, hit, 1);
                        float dx = ep.x - g_st.freeCamPos.x;
                        float dy = ep.y - g_st.freeCamPos.y;
                        float dz = ep.z - g_st.freeCamPos.z;
                        float d = std::sqrt(dx * dx + dy * dy + dz * dz);
                        g_st.spoonerDist = std::max(3.5f, std::min(45.0f, d));
                        g_st.spoonerGrabbed = true;
                        if (!g_st.spoonerEntNoColl) {
                            callVoid(d4off::SET_ENTITY_COLLISION, hit, 0, 0);
                            g_st.spoonerCarryNoColl = true;
                        }
                    }
                }
            }
        }

        // Fly Spooner FreeCam in CAM mode (Left Stick + Up/Down + 1:1 Screen Swipe + Right Stick)
        if (camControlActive) {
            updateFreeCamMotion(mx, my, mz, lx, ly, swipeDx, swipeDy, spd);
        } else if (g_st.spoonerCamOn && g_st.freeCamHandle != -1 && (++g_st.freeCamFocusTick & 31) == 0 &&
                   !g_st.cutHasFocus &&
                   !callBool(d4off::IS_SCREEN_FADING_OUT) &&
                   !callBool(d4off::IS_SCREEN_FADED_OUT) &&
                   !callBool(d4off::GET_IS_LOADING_SCREEN_ACTIVE)) {
            callVoid(d4off::SET_FOCUS_POS_AND_VEL,
                     f2u(g_st.freeCamPos.x), f2u(g_st.freeCamPos.y), f2u(g_st.freeCamPos.z),
                     f2u(0.0f), f2u(0.0f), f2u(0.0f));
        }

        if (g_st.spoonerEnt && callBool(d4off::DOES_ENTITY_EXIST, g_st.spoonerEnt)) {
            int e = g_st.spoonerEnt;
            if (act & 64) { // DELETE entity
                releaseSpoonerCarry();
                int32_t delH = e;
                callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, delH, 1, 1);
                callVoid(d4off::DELETE_ENTITY, ptrArg(&delH));
                g_st.spoonerSpawned.erase(
                    std::remove(g_st.spoonerSpawned.begin(), g_st.spoonerSpawned.end(), e),
                    g_st.spoonerSpawned.end());
                g_st.spoonerEnt = 0;
            } else if (act & 32) { // DROP / Place on ground
                releaseSpoonerCarry();
                callVoid(d4off::FREEZE_ENTITY_POSITION, e, 0);
                g_st.spoonerFrozen = false;
                if (callBool(d4off::IS_ENTITY_A_VEHICLE, e)) {
                    callVoid(d4off::SET_VEHICLE_ON_GROUND_PROPERLY, e, f2u(5.0f));
                } else if (callBool(d4off::IS_ENTITY_AN_OBJECT, e)) {
                    callVoid(d4off::PLACE_OBJECT_ON_GROUND_PROPERLY, e);
                }
            } else {
                bool rollL = ((act & 8) != 0) || ((holdAct & 8) != 0);
                bool rollR = ((act & 16) != 0) || ((holdAct & 16) != 0);

                if (camControlActive && g_st.spoonerGrabbed) {
                    // Carry entity smoothly in front of Spooner FreeCam crosshair
                    ScrVec3 d = rotToDir(g_st.freeCamPitch, g_st.freeCamYaw);
                    ScrVec3 tgt(g_st.freeCamPos.x + d.x * g_st.spoonerDist,
                                g_st.freeCamPos.y + d.y * g_st.spoonerDist,
                                g_st.freeCamPos.z + d.z * g_st.spoonerDist);
                    callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, e, f2u(tgt.x), f2u(tgt.y), f2u(tgt.z), 0, 0, 0);
                    callVoid(d4off::SET_ENTITY_VELOCITY, e, f2u(0), f2u(0), f2u(0));
                    if (rollL || rollR) {
                        ScrVec3 er = callVec3(d4off::GET_ENTITY_ROTATION, e, 2);
                        if (rollL) er.z -= (act & 8) ? 8.0f : 2.5f;
                        if (rollR) er.z += (act & 16) ? 8.0f : 2.5f;
                        callVoid(d4off::SET_ENTITY_ROTATION, e, f2u(er.x), f2u(er.y), f2u(er.z), 2, 1);
                    }
                    callVoid(d4off::DRAW_MARKER, 2, f2u(tgt.x), f2u(tgt.y), f2u(tgt.z + 2.0f),
                             f2u(0), f2u(0), f2u(0), f2u(180.0f), f2u(0), f2u(0),
                             f2u(0.45f), f2u(0.45f), f2u(0.45f), 40, 235, 165, 225, 1, 1, 2, 0, 0, 0, 0);
                } else {
                    ScrVec3 ep = callVec3(d4off::GET_ENTITY_COORDS, e, 1);
                    ScrVec3 er = callVec3(d4off::GET_ENTITY_ROTATION, e, 2);
                    callVoid(d4off::DRAW_MARKER, 2, f2u(ep.x), f2u(ep.y), f2u(ep.z + 2.2f),
                             f2u(0), f2u(0), f2u(0), f2u(180.0f), f2u(0), f2u(0),
                             f2u(0.45f), f2u(0.45f), f2u(0.45f), 0, 210, 255, 210, 1, 1, 2, 0, 0, 0, 0);
                    if (!camControlActive) {
                        // OBJ mode (or FreeCam OFF): move & rotate selected entity precisely relative to active cam
                        if (std::fabs(mx) > 0.01f || std::fabs(my) > 0.01f || std::fabs(mz) > 0.01f) {
                            float refYaw = isAnyFreeCamActive()
                                         ? g_st.freeCamYaw
                                         : callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2).z;
                            ScrVec3 fwd = rotToDir(0.0f, refYaw);
                            ScrVec3 right = rotToDir(0.0f, refYaw - 90.0f);
                            float st = 0.25f * spd;
                            ep.x += (fwd.x * my + right.x * mx) * st;
                            ep.y += (fwd.y * my + right.y * mx) * st;
                            ep.z += mz * st;
                            callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, e, f2u(ep.x), f2u(ep.y), f2u(ep.z), 0, 0, 0);
                            callVoid(d4off::SET_ENTITY_VELOCITY, e, f2u(0), f2u(0), f2u(0));
                            if (g_st.spnFreezeOnMove && !g_st.spoonerFrozen) {
                                callVoid(d4off::FREEZE_ENTITY_POSITION, e, 1);
                                g_st.spoonerFrozen = true;
                            }
                        }
                        if (std::fabs(lx) > 0.01f || std::fabs(ly) > 0.01f ||
                            std::fabs(swipeDx) > 0.001f || std::fabs(swipeDy) > 0.001f ||
                            rollL || rollR) {
                            er.z -= (lx * 2.5f * spd + swipeDx);
                            er.x += (ly * 2.5f * spd + swipeDy);
                            if (rollL) er.y -= (act & 8) ? 5.0f : 2.2f;
                            if (rollR) er.y += (act & 16) ? 5.0f : 2.2f;
                            callVoid(d4off::SET_ENTITY_ROTATION, e, f2u(er.x), f2u(er.y), f2u(er.z), 2, 1);
                        }
                    }
                }
                if (act & 1024) { // Gamepad R3 tap: level pitch & roll upright cleanly
                    ScrVec3 er = callVec3(d4off::GET_ENTITY_ROTATION, e, 2);
                    callVoid(d4off::SET_ENTITY_ROTATION, e, f2u(0.0f), f2u(0.0f), f2u(er.z), 2, 1);
                }
                if (act & 4) {
                    releaseSpoonerCarry();
                    g_st.spoonerFrozen = !g_st.spoonerFrozen;
                    callVoid(d4off::FREEZE_ENTITY_POSITION, e, g_st.spoonerFrozen ? 1 : 0);
                }
                if ((act & 2) && g_st.pendingSpawnType != 6) {
                    releaseSpoonerCarry();
                    uint32_t mdl = callU32(d4off::GET_ENTITY_MODEL, e);
                    if (g_st.pendingSpawnHash != 0 && g_st.pendingSpawnHash != mdl) {
                        callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, g_st.pendingSpawnHash);
                    }
                    callVoid(d4off::REQUEST_MODEL, mdl);
                    g_st.pendingSpawnHash = mdl;
                    g_st.pendingSpawnType = callBool(d4off::IS_ENTITY_A_VEHICLE, e) ? 2 : (callBool(d4off::IS_ENTITY_A_PED, e) ? 3 : 1);
                    g_st.pendingSpawnHeritagePreset = 0;
                    g_st.pendingSpawnTicks = 0;
                }
            }
        } else {
            g_st.spoonerGrabbed = false;
            g_st.spoonerCarryNoColl = false;
            g_st.spoonerEnt = 0;
        }
    }

    // 5a. Gravity Gun (MODE 5 — dedicated physics telekinesis HUD!)
    if (g_st.gravGunOn) {
        if (act & 32) g_st.gravDist = std::max(3.0f, g_st.gravDist - 2.2f);
        else if (holdAct & 32) g_st.gravDist = std::max(3.0f, g_st.gravDist - 0.35f);
        if (act & 64) g_st.gravDist = std::min(45.0f, g_st.gravDist + 2.2f);
        else if (holdAct & 64) g_st.gravDist = std::min(45.0f, g_st.gravDist + 0.35f);
        if (act & 1) { // GRAB / DROP toggle
            if (g_st.gravEnt) {
                callVoid(d4off::FREEZE_ENTITY_POSITION, g_st.gravEnt, 0);
                g_st.gravEnt = 0;
            } else {
                int32_t aimEnt = 0;
                if (!callBool(d4off::GET_ENTITY_PLAYER_IS_FREE_AIMING_AT, player, ptrArg(&aimEnt)) || !aimEnt) {
                    aimEnt = raycastFromCam(55.0f, ped, nullptr);
                }
                if (aimEnt && aimEnt != ped && callBool(d4off::DOES_ENTITY_EXIST, aimEnt)) {
                    g_st.gravEnt = aimEnt;
                    g_st.gravDist = 9.0f;
                    callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, aimEnt, 1, 1);
                }
            }
        }
        if (g_st.gravEnt && callBool(d4off::DOES_ENTITY_EXIST, g_st.gravEnt)) {
            int e = g_st.gravEnt;
            ScrVec3 cp = callVec3(d4off::GET_GAMEPLAY_CAM_COORD);
            ScrVec3 cr = callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2);
            ScrVec3 dir = rotToDir(cr.x, cr.z);
            ScrVec3 target(cp.x + dir.x * g_st.gravDist, cp.y + dir.y * g_st.gravDist, cp.z + dir.z * g_st.gravDist);
            if (act & 2) { // THROW / LAUNCH
                callVoid(d4off::FREEZE_ENTITY_POSITION, e, 0);
                callVoid(d4off::SET_ENTITY_VELOCITY, e, f2u(dir.x * 80.0f), f2u(dir.y * 80.0f), f2u(dir.z * 80.0f + 6.0f));
                g_st.gravEnt = 0;
            } else if (act & 8) { // DROP
                callVoid(d4off::FREEZE_ENTITY_POSITION, e, 0);
                g_st.gravEnt = 0;
            } else {
                callVoid(d4off::FREEZE_ENTITY_POSITION, e, 0);
                ScrVec3 cur = callVec3(d4off::GET_ENTITY_COORDS, e, 1);
                callVoid(d4off::SET_ENTITY_VELOCITY, e,
                         f2u((target.x - cur.x) * 8.5f),
                         f2u((target.y - cur.y) * 8.5f),
                         f2u((target.z - cur.z) * 8.5f));
                callVoid(d4off::DRAW_MARKER, 28, f2u(cur.x), f2u(cur.y), f2u(cur.z),
                         f2u(0), f2u(0), f2u(0), f2u(0), f2u(0), f2u(0),
                         f2u(0.35f), f2u(0.35f), f2u(0.35f), 255, 165, 0, 190, 0, 0, 2, 0, 0, 0, 0);
            }
        } else {
            g_st.gravEnt = 0;
        }
        g_gpCfg.gravHolding.store(g_st.gravEnt != 0, std::memory_order_relaxed);
    } else {
        g_gpCfg.gravHolding.store(false, std::memory_order_relaxed);
    }

    // 5b. Forge Gun (MODE 6 — dedicated precision placement & rotation HUD!)
    if (g_st.forgeGunOn) {
        // Continuous near/far via mz hold buttons OR D-Pad hold/tap bits 32/64
        if (std::fabs(mz) > 0.05f) {
            g_st.forgeDist = std::max(2.5f, std::min(55.0f, g_st.forgeDist + mz * 0.45f));
        }
        if (act & 32) g_st.forgeDist = std::max(2.5f, g_st.forgeDist - 2.0f);
        else if (holdAct & 32) g_st.forgeDist = std::max(2.5f, g_st.forgeDist - 0.35f);
        if (act & 64) g_st.forgeDist = std::min(55.0f, g_st.forgeDist + 2.0f);
        else if (holdAct & 64) g_st.forgeDist = std::min(55.0f, g_st.forgeDist + 0.35f);

        if (act & 1) { // PICK / PLACE toggle
            if (g_st.forgeEnt) {
                releaseForgeEnt(false);
            } else {
                int32_t aimEnt = 0;
                if (!callBool(d4off::GET_ENTITY_PLAYER_IS_FREE_AIMING_AT, player, ptrArg(&aimEnt)) || !aimEnt) {
                    aimEnt = raycastFromCam(65.0f, ped, nullptr);
                }
                if (aimEnt && aimEnt != ped && callBool(d4off::DOES_ENTITY_EXIST, aimEnt)) {
                    g_st.forgeEnt = aimEnt;
                    g_st.forgeRot = callVec3(d4off::GET_ENTITY_ROTATION, aimEnt, 2);
                    ScrVec3 cp = callVec3(d4off::GET_GAMEPLAY_CAM_COORD);
                    ScrVec3 ep = callVec3(d4off::GET_ENTITY_COORDS, aimEnt, 1);
                    float d = std::sqrt((ep.x - cp.x)*(ep.x - cp.x) + (ep.y - cp.y)*(ep.y - cp.y) + (ep.z - cp.z)*(ep.z - cp.z));
                    g_st.forgeDist = std::max(4.0f, std::min(40.0f, d));
                    callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, aimEnt, 1, 1);
                    callVoid(d4off::SET_ENTITY_COLLISION, aimEnt, 0, 0);
                    callVoid(d4off::FREEZE_ENTITY_POSITION, aimEnt, 1);
                }
            }
        }
        if (g_st.forgeEnt && callBool(d4off::DOES_ENTITY_EXIST, g_st.forgeEnt)) {
            int e = g_st.forgeEnt;
            if (act & 4) { // LOCK / FREEZE in mid-air & release
                releaseForgeEnt(true);
            } else if (act & 2) { // SNAP to ground & release
                callVoid(d4off::SET_ENTITY_COLLISION, e, 1, 1);
                callVoid(d4off::FREEZE_ENTITY_POSITION, e, 0);
                if (callBool(d4off::IS_ENTITY_A_VEHICLE, e)) {
                    callVoid(d4off::SET_VEHICLE_ON_GROUND_PROPERLY, e, f2u(5.0f));
                } else if (callBool(d4off::IS_ENTITY_AN_OBJECT, e)) {
                    callVoid(d4off::PLACE_OBJECT_ON_GROUND_PROPERLY, e);
                }
                g_st.forgeEnt = 0;
            } else if (act & 16) { // DELETE
                int32_t h = e;
                callVoid(d4off::DELETE_ENTITY, ptrArg(&h));
                g_st.forgeEnt = 0;
            } else {
                ScrVec3 cp = callVec3(d4off::GET_GAMEPLAY_CAM_COORD);
                ScrVec3 cr = callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2);
                ScrVec3 dir = rotToDir(cr.x, cr.z);
                ScrVec3 target(cp.x + dir.x * g_st.forgeDist, cp.y + dir.y * g_st.forgeDist, cp.z + dir.z * g_st.forgeDist);
                if (std::fabs(lx) > 0.01f || std::fabs(ly) > 0.01f ||
                    std::fabs(swipeDx) > 0.001f || std::fabs(swipeDy) > 0.001f) {
                    g_st.forgeRot.z -= (lx * 2.8f + swipeDx);
                    g_st.forgeRot.x += (ly * 2.4f + swipeDy);
                }
                callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, e, f2u(target.x), f2u(target.y), f2u(target.z), 0, 0, 0);
                callVoid(d4off::SET_ENTITY_ROTATION, e, f2u(g_st.forgeRot.x), f2u(g_st.forgeRot.y), f2u(g_st.forgeRot.z), 2, 1);
                callVoid(d4off::SET_ENTITY_VELOCITY, e, f2u(0), f2u(0), f2u(0));
                callVoid(d4off::DRAW_MARKER, 2, f2u(target.x), f2u(target.y), f2u(target.z + 1.8f),
                         f2u(0), f2u(0), f2u(0), f2u(180.0f), f2u(0), f2u(0),
                         f2u(0.42f), f2u(0.42f), f2u(0.42f), 80, 215, 255, 220, 1, 1, 2, 0, 0, 0, 0);
            }
        } else {
            g_st.forgeEnt = 0;
        }
        g_gpCfg.forgeHolding.store(g_st.forgeEnt != 0, std::memory_order_relaxed);
    } else {
        g_gpCfg.forgeHolding.store(false, std::memory_order_relaxed);
    }

    // 6. Vehicle continuous extras & audited base replacements
    if (g_st.vehReduceGripOn || g_st.vehSlidyTyresOn) {
        tickDriftAndSlidy(frame, veh);
    }
    if (g_st.cruiseOn) {
        tickCruiseControl(veh);
    }
    if (g_st.towModeOn) {
        tickTowMode(g_gtavBase.load(std::memory_order_acquire), player, veh);
    }
    if (g_st.childLocksOn) {
        tickChildLocks(frame, veh);
    }
    if (g_st.increasedMassOn) {
        tickIncreasedMass(frame, g_gtavBase.load(std::memory_order_acquire), veh);
    }
    if (g_st.driveOnWaterOn) {
        tickDriveOnWater(veh);
    }
    if (g_st.vehJumpMode > 0) {
        tickVehicleJump(player, veh);
    }
    if (veh) {
        if (std::fabs(g_st.torqueMult - 1.0f) > 0.05f && !g_st.vehReduceGripOn && !g_st.vehSlidyTyresOn &&
            !(g_st.nitroActiveVeh == veh && g_st.nitroIntensity > 0.005f)) {
            callVoid(d4off::SET_VEHICLE_CHEAT_POWER_INCREASE, veh, f2u(g_st.torqueMult));
        }
        if (std::fabs(g_st.powerMult) > 0.5f &&
            !(g_st.nitroActiveVeh == veh && g_st.nitroIntensity > 0.005f) &&
            (veh != g_st.lastPowerVeh || std::fabs(g_st.powerMult - g_st.lastPowerApplied) > 0.5f)) {
            if (g_st.lastPowerVeh && g_st.lastPowerVeh != veh) {
                restoreTopSpeedOnVeh(g_st.lastPowerVeh);
            }
            callVoid(d4off::MODIFY_VEHICLE_TOP_SPEED, veh, f2u(g_st.powerMult));
            g_st.lastPowerVeh = veh;
            g_st.lastPowerApplied = g_st.powerMult;
        }
        if (g_st.vehInfRocketOn && callBool(d4off::GET_HAS_ROCKET_BOOST, veh)) {
            callVoid(d4off::SET_ROCKET_BOOST_FILL, veh, f2u(1.25f));
        }
    }

    if (g_st.rainbowNeonOn) tickRainbowNeon(veh,frame);

    if (g_st.speedoHudOn || g_st.nitroOn || g_st.nitroIntensity > 0.005f || g_st.nitroFxCount > 0) {
        tickNitroAndHud(g_gtavBase.load(std::memory_order_acquire), frame, ped, veh);
    }

    // 7. Player continuous extras & audited base replacements
    if (g_st.forcefieldMode > 0) {
        tickForcefield(g_gtavBase.load(std::memory_order_acquire), frame, ped, veh);
    }
    if (g_st.burnModeOn) {
        tickBurnMode(frame, ped);
    }
    if (g_st.walkUnderwaterOn) {
        tickWalkUnderwater(frame, ped, veh);
    }
    if (g_st.ignoredByAllOn && (frame % 30 == 0)) {
        callVoid(d4off::SET_POLICE_IGNORE_PLAYER, player, 1);
        callVoid(d4off::SET_EVERYONE_IGNORE_PLAYER, player, 1);
    }
    if (g_st.ignoredByAllOn || g_st.ignorePedOn) {
        // Zero-loop O(1) engine-native civilian ignore (~5 ns/frame):
        // active for both "Ignored By Everyone" and "Ignore By Pedestrian Only"
        // (blocks random ambient ped events while preserving COP/SWAT/ARMY, mission peds & bodyguards).
        callVoid(d4off::SET_BLOCKING_OF_NON_TEMPORARY_EVENTS_FOR_AMBIENT_PEDS_THIS_FRAME, 1);
        callVoid(d4off::SUPPRESS_SHOCKING_EVENTS_NEXT_FRAME);
        callVoid(d4off::SUPPRESS_AGITATION_EVENTS_NEXT_FRAME);
        if (frame % 30 == 0) {
            callVoid(d4off::SET_IGNORE_LOW_PRIORITY_SHOCKING_EVENTS, player, 1);
            callVoid(d4off::SET_PLAYER_CAN_BE_HASSLED_BY_GANGS, player, 0);
        }
    }
    if (g_st.neverWantedOn) {
        if (callInt(d4off::GET_MAX_WANTED_LEVEL) != 0) {
            callVoid(d4off::SET_MAX_WANTED_LEVEL, 0);
        }
        if (frame % 30 == 0) {
            callVoid(d4off::SET_WANTED_LEVEL_MULTIPLIER, f2u(0.0f));
            callVoid(d4off::SET_POLICE_IGNORE_PLAYER, player, 1);
            callVoid(d4off::SET_DISPATCH_COPS_FOR_PLAYER, player, 0);
        }
        if (callInt(d4off::GET_PLAYER_WANTED_LEVEL, player) != 0) {
            callVoid(d4off::CLEAR_PLAYER_WANTED_LEVEL, player);
            callVoid(d4off::SET_PLAYER_WANTED_LEVEL, player, 0, 0);
            callVoid(d4off::SET_PLAYER_WANTED_LEVEL_NOW, player, 0);
        }
    } else if (g_st.freezeWantedOn) {
        int fl = g_st.frozenWantedLevel;
        if (fl < 0) fl = 0;
        if (fl > 5) fl = 5;
        if (callInt(d4off::GET_MAX_WANTED_LEVEL) != fl) {
            callVoid(d4off::SET_MAX_WANTED_LEVEL, fl);
        }
        if (frame % 30 == 0) {
            callVoid(d4off::SET_WANTED_LEVEL_MULTIPLIER, f2u(0.0f));
            if (fl == 0) {
                callVoid(d4off::SET_POLICE_IGNORE_PLAYER, player, 1);
                callVoid(d4off::SET_DISPATCH_COPS_FOR_PLAYER, player, 0);
            }
        }
        if (fl > 0) {
            callVoid(d4off::SUPPRESS_LOSING_WANTED_LEVEL_IF_HIDDEN_THIS_FRAME, player);
        }
        int cur = callInt(d4off::GET_PLAYER_WANTED_LEVEL, player);
        if (cur != fl) {
            bool canRaise = (fl == 0) ||
                (!isRespawnInProgress() &&
                 !callBool(d4off::IS_PLAYER_DEAD, player) &&
                 !callBool(d4off::IS_ENTITY_DEAD, ped, 0) &&
                 !callBool(d4off::IS_PLAYER_BEING_ARRESTED, player, 1) &&
                 callBool(d4off::IS_SCREEN_FADED_IN) &&
                 callBool(d4off::IS_PLAYER_CONTROL_ON, player));
            if (cur > fl || canRaise) {
                if (fl == 0) callVoid(d4off::CLEAR_PLAYER_WANTED_LEVEL, player);
                callVoid(d4off::SET_PLAYER_WANTED_LEVEL, player, fl, 0);
                callVoid(d4off::SET_PLAYER_WANTED_LEVEL_NOW, player, 0);
            }
        }
    }
    if (g_st.seatbeltOn) {
        callVoid(d4off::SET_PED_CONFIG_FLAG, ped, 32, 0);
        callVoid(d4off::SET_PED_CAN_BE_KNOCKED_OFF_VEHICLE, ped, 1);
        callVoid(d4off::SET_PED_CAN_BE_DRAGGED_OUT, ped, 0);
        callVoid(d4off::SET_PED_STAY_IN_VEHICLE_WHEN_JACKED, ped, 1);
        if (callBool(d4off::IS_PED_IN_ANY_VEHICLE, ped, 0)) {
            callVoid(d4off::SET_PED_RAGDOLL_ON_COLLISION, ped, 0);
            callVoid(d4off::SET_PED_CAN_RAGDOLL, ped, 0);
            callVoid(d4off::SET_PED_CAN_RAGDOLL_FROM_PLAYER_IMPACT, ped, 0);
            g_st.seatbeltBlockedRagdoll = true;
        } else if (g_st.seatbeltBlockedRagdoll) {
            if (!g_st.noRagdollOn) {
                callVoid(d4off::SET_PED_RAGDOLL_ON_COLLISION, ped, 1);
                callVoid(d4off::SET_PED_CAN_RAGDOLL, ped, 1);
                callVoid(d4off::SET_PED_CAN_RAGDOLL_FROM_PLAYER_IMPACT, ped, 1);
            }
            g_st.seatbeltBlockedRagdoll = false;
        }
    }
    if (g_st.supermanOn && !veh &&
        !isRespawnInProgress() &&
        !callBool(d4off::IS_PLAYER_DEAD, player) &&
        !callBool(d4off::IS_ENTITY_DEAD, ped, 0) &&
        !callBool(d4off::IS_PLAYER_BEING_ARRESTED, player, 1) &&
        callBool(d4off::IS_PLAYER_CONTROL_ON, player)) {
        ScrVec3 cr = callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2);
        ScrVec3 dir = rotToDir(cr.x, cr.z);
        callVoid(d4off::SET_ENTITY_VELOCITY, ped, f2u(dir.x * 36.0f), f2u(dir.y * 36.0f), f2u(dir.z * 36.0f + 1.2f));
    }
    if ((hasAnyProof() || g_st.tinyPedOn) && (frame % 15 == 0)) {
        if (hasAnyProof()) applyPlayerProofs(ped);
        if (g_st.tinyPedOn) applyTinyPed(g_gtavBase.load(std::memory_order_acquire), ped);
    }
    if (g_st.scubaBreathOn || g_st.noHeadshotOn || g_st.freezePlayerOn) {
        if (ped != g_st.lastPedStateApplied || (frame % 30 == 0)) {
            if (g_st.scubaBreathOn) applyWaterBreathState(ped);
            if (g_st.noHeadshotOn) callVoid(d4off::SET_PED_SUFFERS_CRITICAL_HITS, ped, 0);
            bool canMarkApplied = true;
            if (g_st.freezePlayerOn) {
                bool inRespawn = isRespawnInProgress() ||
                                 callBool(d4off::IS_PLAYER_DEAD, player) ||
                                 callBool(d4off::IS_ENTITY_DEAD, ped, 0) ||
                                 callBool(d4off::IS_PLAYER_BEING_ARRESTED, player, 1) ||
                                 !callBool(d4off::IS_PLAYER_CONTROL_ON, player) ||
                                 !callBool(d4off::IS_SCREEN_FADED_IN);
                if (!inRespawn) {
                    callVoid(d4off::FREEZE_ENTITY_POSITION, ped, 1);
                } else {
                    callVoid(d4off::FREEZE_ENTITY_POSITION, ped, 0);
                    canMarkApplied = false;
                }
            }
            if (canMarkApplied) {
                g_st.lastPedStateApplied = ped;
            }
        }
    }
    if (g_st.wardPinActive) {
        tickWardrobeGuard(frame, ped);
    }
    if (!g_st.pendingAnimDict.empty()) {
        if (callBool(d4off::HAS_ANIM_DICT_LOADED, ptrArg(g_st.pendingAnimDict.c_str()))) {
            if (!g_st.loadedAnimDict.empty() && g_st.loadedAnimDict != g_st.pendingAnimDict) {
                callVoid(d4off::REMOVE_ANIM_DICT, ptrArg(g_st.loadedAnimDict.c_str()));
            }
            g_st.loadedAnimDict = g_st.pendingAnimDict;
            callVoid(d4off::CLEAR_PED_TASKS, ped);
            callVoid(d4off::TASK_PLAY_ANIM, ped,
                     ptrArg(g_st.pendingAnimDict.c_str()), ptrArg(g_st.pendingAnimName.c_str()),
                     f2u(8.0f), f2u(-8.0f), -1, g_st.pendingAnimFlags, f2u(0.0f), 0, 0, 0);
            g_st.pendingAnimDict.clear();
            g_st.pendingAnimName.clear();
            g_st.pendingAnimTicks = 0;
            refreshContinuousFlag();
        } else if (++g_st.pendingAnimTicks > 180) {
            callVoid(d4off::REMOVE_ANIM_DICT, ptrArg(g_st.pendingAnimDict.c_str()));
            g_st.pendingAnimDict.clear();
            g_st.pendingAnimName.clear();
            g_st.pendingAnimTicks = 0;
            refreshContinuousFlag();
        }
    }
    if (g_st.pendingPtfxMode > 0) {
        if (triggerNamedPtfxOnEntity(veh ? veh : ped, g_st.pendingPtfxMode) || ++g_st.pendingPtfxTicks > 120) {
            g_st.pendingPtfxMode = 0;
            g_st.pendingPtfxTicks = 0;
            refreshContinuousFlag();
        }
    }
    if (g_st.loopPtfxMode > 0 && (frame % 10 == 0)) {
        triggerNamedPtfxOnEntity(veh ? veh : ped, g_st.loopPtfxMode);
    }

    // 8. Special Weapons & audited weapon ticks
    if (g_st.oneHitKillOn) {
        callVoid(d4off::SET_PLAYER_WEAPON_DAMAGE_MODIFIER, player, f2u(100.0f));
    }
    if (g_st.infAmmoOn && (frame % 30 == 0)) {
        callVoid(d4off::SET_PED_INFINITE_AMMO_CLIP, ped, 1);
        uint32_t curW = callU32(d4off::GET_SELECTED_PED_WEAPON, ped);
        if (curW != 0 && curW != 0xA2719263U) {
            callVoid(d4off::SET_PED_INFINITE_AMMO, ped, 1, curW);
        }
    }
    if (g_st.rapidFireOn) {
        tickRapidFire(ped, veh);
    }
    if (g_st.invisWeapOn) {
        applyInvisWeapTick(ped);
    }
    if (g_st.shooterCooldown > 0) --g_st.shooterCooldown;

    bool needShooting =
        g_st.kaboomGunOn || (g_st.triggerFxGunMode > 0) || g_st.tpGunOn ||
        (g_st.bulletSwapHash != 0) || g_st.forceGunOn ||
        g_st.soulSwitchGunOn || g_st.revivalGunOn ||
        (g_st.vehShooterHash != 0) || (g_st.pedShooterHash != 0) ||
        g_st.magnetGunOn;
    bool isShooting = needShooting ? callBool(d4off::IS_PED_SHOOTING, ped) : false;
    if (isShooting && (g_st.kaboomGunOn || g_st.triggerFxGunMode > 0 || g_st.tpGunOn)) {
        ScrVec3 imp{};
        if (callBool(d4off::GET_PED_LAST_WEAPON_IMPACT_COORD, ped, ptrArg(&imp))) {
            float dx = imp.x - g_st.lastImpact.x;
            float dy = imp.y - g_st.lastImpact.y;
            float dz = imp.z - g_st.lastImpact.z;
            if (!g_st.hasLastImpact || (dx * dx + dy * dy + dz * dz) > 0.04f) {
                g_st.lastImpact = imp;
                g_st.hasLastImpact = true;
                if (g_st.kaboomGunOn) {
                    callVoid(d4off::ADD_EXPLOSION, f2u(imp.x), f2u(imp.y), f2u(imp.z), 29, f2u(1.0f), 1, 0, f2u(0.5f), 0);
                }
                if (g_st.triggerFxGunMode > 0) {
                    triggerNamedPtfxAtCoord(imp, g_st.triggerFxGunMode);
                }
                if (g_st.tpGunOn && g_st.tpState == 0) {
                    startSafeTeleport(ped, imp.x, imp.y, imp.z + 1.0f, -1.0f, false, false);
                }
            }
        }
    }
    if (g_st.triggerBotOn && g_st.shooterCooldown == 0 && callBool(d4off::IS_PLAYER_FREE_AIMING, player)) {
        int32_t aimEnt = 0;
        if (callBool(d4off::GET_ENTITY_PLAYER_IS_FREE_AIMING_AT, player, ptrArg(&aimEnt)) &&
            aimEnt && aimEnt != ped && callBool(d4off::IS_ENTITY_A_PED, aimEnt) && !callBool(d4off::IS_ENTITY_DEAD, aimEnt, 0)) {
            uint32_t curW = callU32(d4off::GET_SELECTED_PED_WEAPON, ped);
            if (isFirearmShootableWeapon(curW)) {
                ScrVec3 head = callVec3(d4off::GET_PED_BONE_COORDS, aimEnt, 31086, f2u(0.0f), f2u(0.0f), f2u(0.0f));
                ScrVec3 cp = callVec3(d4off::GET_GAMEPLAY_CAM_COORD);
                callVoid(d4off::SHOOT_SINGLE_BULLET_BETWEEN_COORDS,
                         f2u(cp.x), f2u(cp.y), f2u(cp.z),
                         f2u(head.x), f2u(head.y), f2u(head.z),
                         250, 1, curW, ped, 1, 0, f2u(1000.0f));
                g_st.shooterCooldown = 6;
            }
        }
    }
    if (g_st.bulletSwapHash != 0 && isShooting && g_st.shooterCooldown == 0) {
        if (callBool(d4off::HAS_WEAPON_ASSET_LOADED, g_st.bulletSwapHash)) {
            ScrVec3 cp = callVec3(d4off::GET_GAMEPLAY_CAM_COORD);
            ScrVec3 cr = callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2);
            ScrVec3 dir = rotToDir(cr.x, cr.z);
            ScrVec3 s0(cp.x + dir.x * 2.5f, cp.y + dir.y * 2.5f, cp.z + dir.z * 2.5f);
            ScrVec3 s1(cp.x + dir.x * 140.0f, cp.y + dir.y * 140.0f, cp.z + dir.z * 140.0f);
            callVoid(d4off::SHOOT_SINGLE_BULLET_BETWEEN_COORDS,
                     f2u(s0.x), f2u(s0.y), f2u(s0.z),
                     f2u(s1.x), f2u(s1.y), f2u(s1.z),
                     250, 1, g_st.bulletSwapHash, ped, 1, 0, f2u(120.0f));
            g_st.shooterCooldown = 8;
        } else {
            callVoid(d4off::REQUEST_WEAPON_ASSET, g_st.bulletSwapHash, 31, 0);
        }
    }
    if (g_st.forceGunOn && isShooting) {
        int32_t aimEnt = 0;
        if (!callBool(d4off::GET_ENTITY_PLAYER_IS_FREE_AIMING_AT, player, ptrArg(&aimEnt)) || !aimEnt) {
            aimEnt = raycastFromCam(70.0f, ped, nullptr);
        }
        if (aimEnt && aimEnt != ped && callBool(d4off::DOES_ENTITY_EXIST, aimEnt)) {
            ScrVec3 cr = callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2);
            ScrVec3 dir = rotToDir(cr.x, cr.z);
            callVoid(d4off::SET_ENTITY_VELOCITY, aimEnt, f2u(dir.x * 65.0f), f2u(dir.y * 65.0f), f2u(dir.z * 65.0f + 22.0f));
        }
    }
    if (g_st.soulSwitchGunOn && isShooting && g_st.shooterCooldown == 0) {
        int32_t aimEnt = 0;
        if (!callBool(d4off::GET_ENTITY_PLAYER_IS_FREE_AIMING_AT, player, ptrArg(&aimEnt)) || !aimEnt) {
            aimEnt = raycastFromCam(60.0f, ped, nullptr);
        }
        if (aimEnt && aimEnt != ped &&
            callBool(d4off::IS_ENTITY_A_PED, aimEnt) &&
            !callBool(d4off::IS_PED_A_PLAYER, aimEnt) &&
            !callBool(d4off::IS_ENTITY_DEAD, aimEnt, 0) &&
            !callBool(d4off::IS_PED_IN_ANY_VEHICLE, aimEnt, 0)) {
            ScrVec3 tp = callVec3(d4off::GET_ENTITY_COORDS, aimEnt, 1);
            float th = callFloat(d4off::GET_ENTITY_HEADING, aimEnt);
            uint32_t mdl = callU32(d4off::GET_ENTITY_MODEL, aimEnt);
            if (callBool(d4off::IS_MODEL_VALID, mdl)) {
                callVoid(d4off::REQUEST_MODEL, mdl);
                if (callBool(d4off::HAS_MODEL_LOADED, mdl)) {
                    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
                    capturePedWeaponLoadout(base, ped, g_st.savedWeaponLoadout);
                    if (!g_st.noClipOn) callVoid(d4off::SET_ENTITY_COLLISION, ped, 1, 1);
                    recordPlayerModelChange(ped, mdl);
                    callVoid(d4off::SET_PLAYER_MODEL, player, mdl);
                    int newPed = callInt(d4off::PLAYER_PED_ID);
                    if (newPed && callBool(d4off::DOES_ENTITY_EXIST, newPed)) {
                        initAppliedPlayerPedAppearance(newPed, mdl);
                        if (hasAnyProof()) applyPlayerProofs(newPed);
                        if (g_st.tinyPedOn) applyTinyPed(base, newPed);
                        float tmpGz = 0.0f, tmpFoot = 1.0f;
                        stabilizeAppliedPlayerPed(base, player, newPed, mdl, tp, th, true, tmpGz, tmpFoot);
                        if (g_st.savedWeaponLoadout.isNonEmpty() && callBool(d4off::IS_PED_HUMAN, newPed)) {
                            restorePedWeaponLoadout(newPed, g_st.savedWeaponLoadout, true, false);
                            armWeaponRestoreGuard(newPed, 75);
                        }
                        g_st.soulLastPed = newPed;
                        g_st.soulLastInvCount = readPedInventoryCount(base, newPed);
                        g_st.soulLastSelectedWpn = callU32(d4off::GET_SELECTED_PED_WEAPON, newPed);
                        ped = newPed;
                        veh = 0;
                    }
                    int32_t old = aimEnt;
                    callVoid(d4off::SET_ENTITY_AS_MISSION_ENTITY, old, 1, 1);
                    callVoid(d4off::DELETE_ENTITY, ptrArg(&old));
                    callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, mdl);
                    refreshContinuousFlag();
                } else {
                    callVoid(d4off::SET_MODEL_AS_NO_LONGER_NEEDED, mdl);
                    callVoid(d4off::SET_ENTITY_COORDS_NO_OFFSET, ped, f2u(tp.x), f2u(tp.y), f2u(tp.z), 0, 0, 0);
                }
            }
            g_st.shooterCooldown = 20;
        }
    }
    if (g_st.revivalGunOn && isShooting) {
        int32_t aimEnt = 0;
        if (!callBool(d4off::GET_ENTITY_PLAYER_IS_FREE_AIMING_AT, player, ptrArg(&aimEnt)) || !aimEnt) {
            aimEnt = raycastFromCam(60.0f, ped, nullptr);
        }
        if (!aimEnt || !callBool(d4off::IS_ENTITY_A_PED, aimEnt)) {
            ScrVec3 imp{};
            if (callBool(d4off::GET_PED_LAST_WEAPON_IMPACT_COORD, ped, ptrArg(&imp))) {
                int32_t np = 0;
                if (callBool(d4off::GET_CLOSEST_PED, f2u(imp.x), f2u(imp.y), f2u(imp.z), f2u(4.0f), 1, 1, ptrArg(&np), 0, 1, -1)) {
                    aimEnt = np;
                }
            }
        }
        if (aimEnt && aimEnt != ped && callBool(d4off::IS_ENTITY_A_PED, aimEnt) && callBool(d4off::IS_ENTITY_DEAD, aimEnt, 0)) {
            callVoid(d4off::RESURRECT_PED, aimEnt);
            callVoid(d4off::CLEAR_PED_TASKS_IMMEDIATELY, aimEnt);
        }
    }
    if (g_st.vehShooterHash != 0 && g_st.shooterCooldown == 0 && isShooting) {
        if (callBool(d4off::HAS_MODEL_LOADED, g_st.vehShooterHash)) {
            ScrVec3 cp = callVec3(d4off::GET_GAMEPLAY_CAM_COORD);
            ScrVec3 cr = callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2);
            ScrVec3 dir = rotToDir(cr.x, cr.z);
            ScrVec3 sp(cp.x + dir.x * 7.0f, cp.y + dir.y * 7.0f, cp.z + dir.z * 7.0f);
            int sv = callInt(d4off::CREATE_VEHICLE, g_st.vehShooterHash, f2u(sp.x), f2u(sp.y), f2u(sp.z), f2u(cr.z), 0, 0, 0);
            if (sv) {
                callVoid(d4off::SET_ENTITY_VELOCITY, sv, f2u(dir.x * 85.0f), f2u(dir.y * 85.0f), f2u(dir.z * 85.0f));
                int32_t h = sv;
                callVoid(d4off::SET_VEHICLE_AS_NO_LONGER_NEEDED, ptrArg(&h));
            }
            g_st.shooterCooldown = 12;
        } else {
            callVoid(d4off::REQUEST_MODEL, g_st.vehShooterHash);
        }
    }
    if (g_st.pedShooterHash != 0 && g_st.shooterCooldown == 0 && isShooting) {
        if (callBool(d4off::HAS_MODEL_LOADED, g_st.pedShooterHash)) {
            ScrVec3 cp = callVec3(d4off::GET_GAMEPLAY_CAM_COORD);
            ScrVec3 cr = callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2);
            ScrVec3 dir = rotToDir(cr.x, cr.z);
            ScrVec3 sp(cp.x + dir.x * 4.0f, cp.y + dir.y * 4.0f, cp.z + dir.z * 4.0f);
            int spPed = callInt(d4off::CREATE_PED, 26, g_st.pedShooterHash, f2u(sp.x), f2u(sp.y), f2u(sp.z), f2u(cr.z), 0, 0);
            if (spPed) {
                applyPedAppearanceInternal(spPed, g_st.pedShooterHash, g_st.pedShooterHeritagePreset, false);
                callVoid(d4off::SET_ENTITY_VELOCITY, spPed, f2u(dir.x * 48.0f), f2u(dir.y * 48.0f), f2u(dir.z * 48.0f + 4.0f));
                int32_t h = spPed;
                callVoid(d4off::SET_ENTITY_AS_NO_LONGER_NEEDED, ptrArg(&h));
            }
            g_st.shooterCooldown = 10;
        } else {
            callVoid(d4off::REQUEST_MODEL, g_st.pedShooterHash);
        }
    }
    if (g_st.magnetGunOn && (isShooting || (act & 32))) {
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        ScrVec3 cr = callVec3(d4off::GET_GAMEPLAY_CAM_ROT, 2);
        ScrVec3 dir = rotToDir(cr.x, cr.z);
        ScrVec3 center(me.x + dir.x * 16.0f, me.y + dir.y * 16.0f, me.z + dir.z * 16.0f + 2.0f);
        PoolEnt vehs[16];
        int n = collectVehiclesNear(base, center, 42.0f, veh, vehs, 16);
        for (int i = 0; i < n; ++i) {
            int nv = vehs[i].handle;
            if (nv && nv != veh && callBool(d4off::DOES_ENTITY_EXIST, nv)) {
                callVoid(d4off::APPLY_FORCE_TO_ENTITY, nv, 1,
                         f2u((center.x - vehs[i].pos.x) * 1.4f),
                         f2u((center.y - vehs[i].pos.y) * 1.4f),
                         f2u((center.z - vehs[i].pos.z) * 1.4f),
                         f2u(0), f2u(0), f2u(0), 0, 0, 1, 1, 0, 1);
            }
        }
    }

    // 9. Periodic lightweight world & HUD effects
    if (g_st.ghostRiderOn) {
        tickGhostRider(frame, ped, veh);
    }
    if (g_st.autoKillEnemiesOn && (frame % 12 == 0)) {
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        PoolEnt peds[32];
        int n = collectPedsNear(base, me, 85.0f, ped, peds, 32);
        for (int i = 0; i < n; ++i) {
            int np = peds[i].handle;
            if (np && np != ped && callBool(d4off::DOES_ENTITY_EXIST, np) &&
                !callBool(d4off::IS_PED_A_PLAYER, np) &&
                !callBool(d4off::IS_ENTITY_DEAD, np, 0) &&
                callBool(d4off::IS_PED_IN_COMBAT, np, ped)) {
                callVoid(d4off::SET_ENTITY_HEALTH, np, 0, 0);
            }
        }
    }
    if (g_st.freezePedsOn && (frame % 12 == 0)) {
        freezeNearbyPedsPass(ped);
    }
    if (g_st.jumpAroundOn && (frame % 25 == 0)) {
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        PoolEnt vehs[24];
        int n = collectVehiclesNear(base, me, 60.0f, veh, vehs, 24);
        for (int i = 0; i < n; ++i) {
            int nv = vehs[i].handle;
            if (nv && nv != veh && callBool(d4off::DOES_ENTITY_EXIST, nv)) {
                callVoid(d4off::APPLY_FORCE_TO_ENTITY, nv, 1, f2u(0), f2u(0), f2u(7.5f), f2u(0), f2u(0), f2u(0), 0, 0, 1, 1, 0, 1);
            }
        }
    }
    if ((g_st.fireworksOn || g_st.meteorsOn) && (frame - g_st.lastFxFrame >= 35)) {
        g_st.lastFxFrame = frame;
        ScrVec3 me = callVec3(d4off::GET_ENTITY_COORDS, ped, 1);
        float ang = static_cast<float>(frame % 360) * 0.01745f;
        if (g_st.fireworksOn) {
            float fx = me.x + std::cos(ang) * 18.0f;
            float fy = me.y + std::sin(ang) * 18.0f;
            callVoid(d4off::ADD_EXPLOSION, f2u(fx), f2u(fy), f2u(me.z + 24.0f), 38, f2u(1.0f), 1, 0, f2u(0.0f), 0);
        }
        if (g_st.meteorsOn) {
            float mxp = me.x + std::cos(ang * 2.3f) * 32.0f;
            float myp = me.y + std::sin(ang * 2.3f) * 32.0f;
            float gz = me.z;
            callBool(d4off::GET_GROUND_Z_FOR_3D_COORD, f2u(mxp), f2u(myp), f2u(me.z + 50.0f), ptrArg(&gz), 0, 0);
            callVoid(d4off::ADD_EXPLOSION, f2u(mxp), f2u(myp), f2u(gz), 29, f2u(2.0f), 1, 0, f2u(0.8f), 0);
        }
    }
}

// ============================================================================
// GtaThread::Update Hook (Chain-Safe, Zero Idle Cost)
// ============================================================================

static inline bool isPlayerWantedStructReady(uintptr_t base) {
    if (!base || callBool(d4off::GET_IS_LOADING_SCREEN_ACTIVE)) return false;
    int ped = callInt(d4off::PLAYER_PED_ID);
    if (!ped) return false;
    uintptr_t pedPtr = resolveEntityPtr(base, ped);
    if (!pedPtr) return false;
    uintptr_t pInfo = *reinterpret_cast<const uintptr_t*>(pedPtr + 0x10c8);
    return pInfo > 0x10000ULL;
}

static inline void** resolveCurThreadTlsSlot(uintptr_t base) {
    uintptr_t tpidr = 0;
    asm volatile("mrs %0, tpidr_el0" : "=r"(tpidr));
    static uintptr_t s_cachedTlsTpidr = 0;
    static uintptr_t s_cachedTlsBase  = 0;
    static void**    s_cachedTlsSlot  = nullptr;
    void** tlsSlot = s_cachedTlsSlot;
    if (__builtin_expect(!tlsSlot || s_cachedTlsTpidr != tpidr || s_cachedTlsBase != base, 0)) {
        using TlsDescFn = uintptr_t (*)(void*);
        void* desc = reinterpret_cast<void*>(base + OFF_TLSDESC_CUR_THREAD);
        TlsDescFn resolver = *reinterpret_cast<TlsDescFn*>(desc);
        uintptr_t tlsOff = resolver(desc);
        tlsSlot = reinterpret_cast<void**>(tpidr + tlsOff);
        s_cachedTlsTpidr = tpidr;
        s_cachedTlsBase  = base;
        s_cachedTlsSlot  = tlsSlot;
    }
    return tlsSlot;
}

struct ScopedScriptThreadBind {
    void** tlsSlot     = nullptr;
    void** globalSlot  = nullptr;
    void*  savedTls    = nullptr;
    void*  savedGlobal = nullptr;
    bool   active      = false;

    ScopedScriptThreadBind(uintptr_t base, void* gtaThread) {
        if (base && gtaThread) {
            tlsSlot     = resolveCurThreadTlsSlot(base);
            globalSlot  = reinterpret_cast<void**>(base + OFF_GLOBAL_CUR_THREAD);
            savedTls    = *tlsSlot;
            savedGlobal = *globalSlot;
            *tlsSlot    = gtaThread;
            *globalSlot = gtaThread;
            active      = true;
        }
    }
    ~ScopedScriptThreadBind() {
        if (active) {
            *tlsSlot    = savedTls;
            *globalSlot = savedGlobal;
        }
    }
};

static uint32_t hookedGtaThreadUpdate(void* gtaThread) {
    bool wantedGuard = g_wantedThreadGuard.load(std::memory_order_relaxed);
    int  restrictedSavedMax = -1;
    bool isRestrictedThread = false;
    bool hasHandler = false;
    if (__builtin_expect(wantedGuard && gtaThread != nullptr && g_st.lastFrame > 0, 0)) {
        hasHandler = (*reinterpret_cast<void**>(reinterpret_cast<char*>(gtaThread) + 0x118) != nullptr);
        if (hasHandler) {
            const char* tname = reinterpret_cast<const char*>(gtaThread) + 0xd4;
            // Pre-hook runs ONLY for "restrictedareas" (1-byte fast-reject on all other ~50 threads!)
            if (__builtin_expect(tname[0] == 'r' && std::strncmp(tname, "restrictedareas", 16) == 0, 0)) {
                isRestrictedThread = true;
                uintptr_t guardBase = g_gtavBase.load(std::memory_order_acquire);
                ScopedScriptThreadBind preBind(guardBase, gtaThread);
                if (g_st.neverWantedOn) {
                    if (callInt(d4off::GET_MAX_WANTED_LEVEL) != 0) {
                        callVoid(d4off::SET_MAX_WANTED_LEVEL, 0);
                    }
                } else if (g_st.freezeWantedOn) {
                    int fl = g_st.frozenWantedLevel;
                    if (fl < 0) fl = 0;
                    if (fl > 5) fl = 5;
                    if (callInt(d4off::GET_MAX_WANTED_LEVEL) != fl) {
                        callVoid(d4off::SET_MAX_WANTED_LEVEL, fl);
                    }
                } else if (g_st.noRestrictedAreasOn) {
                    if (isPlayerWantedStructReady(guardBase)) {
                        int prevMax = callInt(d4off::GET_MAX_WANTED_LEVEL);
                        int curStars = callInt(d4off::GET_PLAYER_WANTED_LEVEL, 0);
                        if (curStars < 0) curStars = 0;
                        if (curStars > 5) curStars = 5;
                        if (prevMax > curStars) {
                            restrictedSavedMax = prevMax;
                            callVoid(d4off::SET_MAX_WANTED_LEVEL, curStars);
                        }
                    }
                }
            }
        }
    }

    uint32_t ret = g_origUpdate ? g_origUpdate(gtaThread) : 0;
    if (!gtaThread) return ret;

    if (__builtin_expect(wantedGuard && hasHandler && g_st.lastFrame > 0, 0)) {
        // Ultra-fast 1-load direct memory check on CWanted::ms_MaximumWantedLevel (~0.5ns):
        // skips ScopedScriptThreadBind + GET_MAX_WANTED_LEVEL native on 99.99% of script threads!
        uintptr_t guardBase = g_gtavBase.load(std::memory_order_acquire);
        if (g_st.neverWantedOn) {
            int32_t curMaxW = guardBase
                ? *reinterpret_cast<const int32_t*>(guardBase + OFF_MAX_WANTED_LEVEL)
                : 0;
            if (__builtin_expect(curMaxW != 0, 0)) {
                ScopedScriptThreadBind postBind(guardBase, gtaThread);
                callVoid(d4off::SET_MAX_WANTED_LEVEL, 0);
                if (isPlayerWantedStructReady(guardBase) && callInt(d4off::GET_PLAYER_WANTED_LEVEL, 0) != 0) {
                    callVoid(d4off::CLEAR_PLAYER_WANTED_LEVEL, 0);
                    callVoid(d4off::SET_PLAYER_WANTED_LEVEL, 0, 0, 0);
                    callVoid(d4off::SET_PLAYER_WANTED_LEVEL_NOW, 0, 0);
                }
            }
        } else if (g_st.freezeWantedOn) {
            int fl = g_st.frozenWantedLevel;
            if (fl < 0) fl = 0;
            if (fl > 5) fl = 5;
            int32_t curMaxW = guardBase
                ? *reinterpret_cast<const int32_t*>(guardBase + OFF_MAX_WANTED_LEVEL)
                : fl;
            if (__builtin_expect(curMaxW != fl, 0)) {
                ScopedScriptThreadBind postBind(guardBase, gtaThread);
                callVoid(d4off::SET_MAX_WANTED_LEVEL, fl);
                if (isPlayerWantedStructReady(guardBase) && callInt(d4off::GET_PLAYER_WANTED_LEVEL, 0) > fl) {
                    if (fl == 0) callVoid(d4off::CLEAR_PLAYER_WANTED_LEVEL, 0);
                    callVoid(d4off::SET_PLAYER_WANTED_LEVEL, 0, fl, 0);
                    callVoid(d4off::SET_PLAYER_WANTED_LEVEL_NOW, 0, 0);
                }
            }
        } else if (isRestrictedThread && restrictedSavedMax >= 0) {
            ScopedScriptThreadBind postBind(guardBase, gtaThread);
            callVoid(d4off::SET_MAX_WANTED_LEVEL, restrictedSavedMax);
        }
    }

    // 1-byte fast-reject ('m'): run once-per-frame guards ONLY on main_persistent (or main during early load),
    // eliminating ~60x redundant calls/frame across ~50-80 background script threads!
    const char* name = reinterpret_cast<const char*>(gtaThread) + 0xd4;
    bool isMainPersist = false;
    bool isMain = false;
    if (__builtin_expect(name[0] == 'm', 0)) {
        isMainPersist = (std::strncmp(name, "main_persistent", 16) == 0);
        if (!isMainPersist) {
            isMain = (std::strncmp(name, "main", 5) == 0);
        }
    }

    if (__builtin_expect(isMainPersist || (isMain && g_st.lastMainPersistFrame == 0), 0)) {
        float ar = g_st.aspectRatio.load(std::memory_order_relaxed);
        if (ar > 0.01f) {
            static uint32_t s_aspectCheck = 0;
            if ((s_aspectCheck++ & 15U) == 0U) {
                uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
                if (base) applyAspectRatioFast(base, ar);
            }
        }

        static uint32_t s_mpVehCheck = 0;
        const uint32_t mpMask = (g_shopProgScanned == 0) ? 15U : 63U;
        if ((s_mpVehCheck++ & mpMask) == 0U) {
            uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
            if (base) maintainMpVehiclesInSp(base);
        }
    }

    int pending = g_qCount.load(std::memory_order_relaxed);
    bool cont = g_hasContinuous.load(std::memory_order_relaxed);
    if (pending == 0 && !cont) return ret;
    if (!isMainPersist && !isMain) return ret;
    std::atomic_thread_fence(std::memory_order_acquire);

    void* handler = *reinterpret_cast<void**>(reinterpret_cast<char*>(gtaThread) + 0x118);
    if (!handler) return ret;

    int frame = callInt(d4off::GET_FRAME_COUNT);
    if (frame <= 0) return ret;
    if (isMainPersist) {
        g_st.lastMainPersistFrame = frame;
    } else if (g_st.lastMainPersistFrame > 0 && (frame - g_st.lastMainPersistFrame) < 3) {
        return ret;
    }

    if (frame == g_st.lastFrame && pending == 0) return ret;
    bool newFrame = (frame != g_st.lastFrame);
    g_st.lastFrame = frame;

    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    if (!base) return ret;
    ScopedScriptThreadBind mainBind(base, gtaThread);

    if (pending > 0) {
        // Yield between expensive edits. Never wait for the IPC producer on this thread.
        const bool legacyQueue = isBuild161() && pending > 1;
        const int64_t started = legacyQueue ? gpNowMs() : 0;
        int budget = legacyQueue ? 3 : 8;
        while (budget-- > 0) {
            if (legacyQueue && budget < 2 && gpNowMs()-started >= 2) break;
            std::shared_ptr<CmdItem> item;
            {
                std::lock_guard<std::mutex> lk(g_qMu);
                if (g_queue.empty()) break;
                item = g_queue.front();
                g_queue.pop_front();
                g_qCount.store(static_cast<int>(g_queue.size()), std::memory_order_release);
            }
            if (item) {
                // Do not run timed-out edits on a later character or game state.
                if (item->expired.load(std::memory_order_acquire)) continue;
                std::string rep = handleCommand(item->cmd);
                if (rep == "__DEFER_WEAPON__") {
                    g_pendingWeaponCmd = item;
                } else if (item->sync) {
                    std::lock_guard<std::mutex> lk(item->mu);
                    item->reply = std::move(rep);
                    item->done = true;
                    item->cv.notify_one();
                }
            }
        }
    }

    if (newFrame && g_hasContinuous.load(std::memory_order_acquire)) {
        if (g_lowMem.hasPendingWork()) {
            g_lowMem.tick(frame);
        }
        if (g_hasTrainerContinuous.load(std::memory_order_acquire)) {
            tickContinuous(frame);
        }
    }

    return ret;
}

struct FoundEngineMod {
    uintptr_t base = 0;
    bool      is161Name = false;
};

static int findGtavCb(struct dl_phdr_info* info, size_t, void* data) {
    if (!info || !info->dlpi_name) return 0;
    const char* slash = std::strrchr(info->dlpi_name, '/');
    const char* bang  = std::strrchr(info->dlpi_name, '!');
    const char* sep   = (bang && (!slash || bang > slash)) ? bang : slash;
    const char* base  = sep ? (sep + 1) : info->dlpi_name;
    auto* out = reinterpret_cast<FoundEngineMod*>(data);
    if (std::strcmp(base, "libgt61.so") == 0) {
        out->base = static_cast<uintptr_t>(info->dlpi_addr);
        out->is161Name = true;
        return 1;
    }
    if (std::strcmp(base, "libgtav.so") == 0) {
        out->base = static_cast<uintptr_t>(info->dlpi_addr);
        out->is161Name = false;
        return 1;
    }
    return 0;
}

static uintptr_t ensureGtavBaseLocked() {
    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    if (base) return base;
    FoundEngineMod found{};
    dl_iterate_phdr(findGtavCb, &found);
    if (!found.base) return 0;
    base = found.base;

    // Signal 3 (Native Runtime Signature): verify ELF signature words and resolve active profile ONCE
    const RuntimeProfile* matched = nullptr;
    auto checkProf = [&](const RuntimeProfile& prof) -> bool {
        uint32_t s0 = *reinterpret_cast<const uint32_t*>(base + prof.f_OFF_SIG_INSN0);
        uint32_t s1 = *reinterpret_cast<const uint32_t*>(base + prof.f_OFF_SIG_INSN1);
        return (s0 == SIG_VAL0 && s1 == SIG_VAL1);
    };
    if (found.is161Name && checkProf(kProfile161)) {
        matched = &kProfile161;
    } else if (!found.is161Name && checkProf(kProfile173)) {
        matched = &kProfile173;
    } else if (checkProf(kProfile161)) {
        matched = &kProfile161;
    } else if (checkProf(kProfile173)) {
        matched = &kProfile173;
    }
    if (!matched) {
        LOGE("Engine signature mismatch on %s (base=0x%lx)",
             found.is161Name ? "libgt61.so" : "libgtav.so", static_cast<unsigned long>(base));
        return 0;
    }
    g_activeProfile.store(matched, std::memory_order_release);
    g_detectedDataVersion = matched->version;
    for (uint16_t i = 0; i < d4off::NAT_COUNT; ++i) {
        uintptr_t off = matched->natOffsets[i];
        g_natAddr[i] = off ? (base + off) : 0ULL;
    }
    g_gtavBase.store(base, std::memory_order_release);
    LOGI("D4Ext v2.6 dual-profile bound: data=%s mod=%s base=0x%lx",
         matched->tag, found.is161Name ? "libgt61.so" : "libgtav.so", static_cast<unsigned long>(base));
    return base;
}

static std::mutex g_relroMu;

static bool patchRelroSlot(uintptr_t slotAddr, uintptr_t newFn, uintptr_t* outOrig) {
    std::lock_guard<std::mutex> lk(g_relroMu);
    auto* slot = reinterpret_cast<std::atomic<uintptr_t>*>(slotAddr);
    uintptr_t cur = slot->load(std::memory_order_acquire);
    if (cur == newFn) return true;
    long ps = sysconf(_SC_PAGESIZE);
    if (ps <= 0) ps = 4096;
    uintptr_t page = slotAddr & ~static_cast<uintptr_t>(ps - 1);
    if (mprotect(reinterpret_cast<void*>(page), static_cast<size_t>(ps), PROT_READ | PROT_WRITE) != 0) {
        return false;
    }
    if (outOrig) *outOrig = cur;
    slot->store(newFn, std::memory_order_release);
    mprotect(reinterpret_cast<void*>(page), static_cast<size_t>(ps), PROT_READ);
    return true;
}

static uintptr_t resolveOrigLibcSym(uintptr_t gotVal, const void* ourFn, const char* symName) {
    bool needLibc = (gotVal == 0 || gotVal == reinterpret_cast<uintptr_t>(ourFn));
    if (!needLibc) {
        Dl_info info {};
        if (dladdr(reinterpret_cast<const void*>(gotVal), &info) != 0 && info.dli_fname) {
            if (std::strstr(info.dli_fname, "libopeniv") != nullptr ||
                std::strstr(info.dli_fname, "libd4ext") != nullptr) {
                needLibc = true;
            }
        }
    }
    if (!needLibc) return gotVal;
    void* libc = dlopen("libc.so", RTLD_NOLOAD);
    if (libc) {
        void* sym = dlsym(libc, symName);
        if (sym) return reinterpret_cast<uintptr_t>(sym);
    }
    void* sym = dlsym(RTLD_NEXT, symName);
    return sym ? reinterpret_cast<uintptr_t>(sym) : gotVal;
}

static int patchModsGotHooksLocked(uintptr_t base) {
    if (!base) return 0;
    uintptr_t cOpen    = resolveOrigLibcSym(*reinterpret_cast<const uintptr_t*>(base + OFF_GOT_OPEN),    reinterpret_cast<const void*>(&hookedOpen),    "open");
    uintptr_t cOpen2   = resolveOrigLibcSym(*reinterpret_cast<const uintptr_t*>(base + OFF_GOT_OPEN_2),  reinterpret_cast<const void*>(&hookedOpen2),   "__open_2");
    uintptr_t cFopen   = resolveOrigLibcSym(*reinterpret_cast<const uintptr_t*>(base + OFF_GOT_FOPEN),   reinterpret_cast<const void*>(&hookedFopen),   "fopen");
    uintptr_t cFreopen = resolveOrigLibcSym(*reinterpret_cast<const uintptr_t*>(base + OFF_GOT_FREOPEN), reinterpret_cast<const void*>(&hookedFreopen), "freopen");
    uintptr_t cStat    = resolveOrigLibcSym(*reinterpret_cast<const uintptr_t*>(base + OFF_GOT_STAT),    reinterpret_cast<const void*>(&hookedStat),    "stat");
    uintptr_t cLstat   = resolveOrigLibcSym(*reinterpret_cast<const uintptr_t*>(base + OFF_GOT_LSTAT),   reinterpret_cast<const void*>(&hookedLstat),   "lstat");
    uintptr_t cAccess  = resolveOrigLibcSym(*reinterpret_cast<const uintptr_t*>(base + OFF_GOT_ACCESS),  reinterpret_cast<const void*>(&hookedAccess),  "access");
    uintptr_t cOpendir = resolveOrigLibcSym(*reinterpret_cast<const uintptr_t*>(base + OFF_GOT_OPENDIR), reinterpret_cast<const void*>(&hookedOpendir), "opendir");

    if (!g_origOpen    && cOpen)    g_origOpen    = reinterpret_cast<OpenFn>(cOpen);
    if (!g_origOpen2   && cOpen2)   g_origOpen2   = reinterpret_cast<Open2Fn>(cOpen2);
    if (!g_origFopen   && cFopen)   g_origFopen   = reinterpret_cast<FopenFn>(cFopen);
    if (!g_origFreopen && cFreopen) g_origFreopen = reinterpret_cast<FreopenFn>(cFreopen);
    if (!g_origStat    && cStat)    g_origStat    = reinterpret_cast<StatFn>(cStat);
    if (!g_origLstat   && cLstat)   g_origLstat   = reinterpret_cast<StatFn>(cLstat);
    if (!g_origAccess  && cAccess)  g_origAccess  = reinterpret_cast<AccessFn>(cAccess);
    if (!g_origOpendir && cOpendir) g_origOpendir = reinterpret_cast<OpendirFn>(cOpendir);
    std::atomic_thread_fence(std::memory_order_release);

    int okCount = 0;
    if (g_origOpen    && patchRelroSlot(base + OFF_GOT_OPEN,    reinterpret_cast<uintptr_t>(&hookedOpen),    nullptr)) ++okCount;
    if (g_origOpen2   && patchRelroSlot(base + OFF_GOT_OPEN_2,  reinterpret_cast<uintptr_t>(&hookedOpen2),   nullptr)) ++okCount;
    if (g_origFopen   && patchRelroSlot(base + OFF_GOT_FOPEN,   reinterpret_cast<uintptr_t>(&hookedFopen),   nullptr)) ++okCount;
    if (g_origFreopen && patchRelroSlot(base + OFF_GOT_FREOPEN, reinterpret_cast<uintptr_t>(&hookedFreopen), nullptr)) ++okCount;
    if (g_origStat    && patchRelroSlot(base + OFF_GOT_STAT,    reinterpret_cast<uintptr_t>(&hookedStat),    nullptr)) ++okCount;
    if (g_origLstat   && patchRelroSlot(base + OFF_GOT_LSTAT,   reinterpret_cast<uintptr_t>(&hookedLstat),   nullptr)) ++okCount;
    if (g_origAccess  && patchRelroSlot(base + OFF_GOT_ACCESS,  reinterpret_cast<uintptr_t>(&hookedAccess),  nullptr)) ++okCount;
    if (g_origOpendir && patchRelroSlot(base + OFF_GOT_OPENDIR, reinterpret_cast<uintptr_t>(&hookedOpendir), nullptr)) ++okCount;
    return okCount;
}

static bool installModsRedirectLocked(uintptr_t base,
                                      const char* gameDir,
                                      const std::vector<std::string>& modsDirs,
                                      const char* internalFilesDir,
                                      const char* extFilesDir) {
    if (!base || !gameDir || !gameDir[0]) return false;
    if (g_modsHooked.load(std::memory_order_acquire)) return true;
    if (isOpenIvDisabled(internalFilesDir, extFilesDir)) {
        LOGI("OpenIV mods disabled via openiv.disabled");
        return false;
    }

    // Store REAL gameDir (+ /sdcard <-> /storage/emulated/0 alias + realpath) without overwriting it
    size_t len = std::strlen(gameDir);
    while (len > 1 && gameDir[len - 1] == '/') --len;
    if (len >= sizeof(g_gameDir) - 16) return false;
    std::memcpy(g_gameDir, gameDir, len);
    g_gameDir[len] = '\0';
    g_gameDirLen = len;

    g_gameDirAlt[0] = '\0';
    g_gameDirAltLen = 0;
    if (std::strncmp(g_gameDir, "/storage/emulated/0", 19) == 0) {
        int an = std::snprintf(g_gameDirAlt, sizeof(g_gameDirAlt), "/sdcard%s", g_gameDir + 19);
        if (an > 0 && static_cast<size_t>(an) < sizeof(g_gameDirAlt)) g_gameDirAltLen = static_cast<size_t>(an);
    } else if (std::strncmp(g_gameDir, "/sdcard", 7) == 0) {
        int an = std::snprintf(g_gameDirAlt, sizeof(g_gameDirAlt), "/storage/emulated/0%s", g_gameDir + 7);
        if (an > 0 && static_cast<size_t>(an) < sizeof(g_gameDirAlt)) g_gameDirAltLen = static_cast<size_t>(an);
    }

    g_gameDirReal[0] = '\0';
    g_gameDirRealLen = 0;
    char rpBuf[PATH_MAX];
    if (realpath(g_gameDir, rpBuf) != nullptr) {
        size_t rplen = std::strlen(rpBuf);
        while (rplen > 1 && rpBuf[rplen - 1] == '/') --rplen;
        rpBuf[rplen] = '\0';
        if (rplen > 0 && rplen < sizeof(g_gameDirReal) &&
            std::strcmp(rpBuf, g_gameDir) != 0 && std::strcmp(rpBuf, g_gameDirAlt) != 0) {
            std::memcpy(g_gameDirReal, rpBuf, rplen + 1);
            g_gameDirRealLen = rplen;
        }
    }

    // Store & pre-index all active mods/ directories once before hooking (0 syscalls during gameplay!)
    g_modsDirCount = 0;
    g_modIndexComplete = true;
    for (size_t i = 0; i < MAX_MODS_DIRS; ++i) g_modsDirComplete[i] = true;
    resetSlowRpfCache();
    size_t indexedFileCount = 0;
    size_t unreadableCount = 0;
    std::string unreadableSample;
    size_t corruptCount = 0;
    std::string corruptSample;
    std::unordered_map<std::string, ModBuildVal> fileMap;
    std::unordered_map<std::string, ModBuildVal> dirMap;
    for (const std::string& rawMd : modsDirs) {
        if (g_modsDirCount >= MAX_MODS_DIRS) break;
        std::string md = rawMd;
        while (md.size() > 1 && md.back() == '/') md.pop_back();
        if (md.empty() || md.size() >= sizeof(g_modsDirs[0])) continue;
        if (!rawDirOrDirectModProbeExists(md)) continue;
        const size_t dirIdx = g_modsDirCount;
        std::memcpy(g_modsDirs[dirIdx], md.data(), md.size() + 1);
        ++g_modsDirCount;
        scanModsDirRecursive(md, "", 0, dirIdx, indexedFileCount, unreadableCount, unreadableSample, corruptCount, corruptSample, fileMap, dirMap);
    }

    // Resolve internal & external mods.log paths and enforce 64 KB next-launch reset before writing
    const char* pkg = getAppPackageName();
    if (internalFilesDir && internalFilesDir[0]) {
        std::snprintf(g_modsLogPrimary, sizeof(g_modsLogPrimary), "%s/mods.log", internalFilesDir);
    } else {
        std::snprintf(g_modsLogPrimary, sizeof(g_modsLogPrimary), "/data/user/0/%s/files/mods.log", pkg);
    }
    if (extFilesDir && extFilesDir[0]) {
        std::snprintf(g_modsLogSecondary, sizeof(g_modsLogSecondary), "%s/mods.log", extFilesDir);
    } else {
        std::snprintf(g_modsLogSecondary, sizeof(g_modsLogSecondary), "/storage/emulated/0/Android/data/%s/files/mods.log", pkg);
    }
    resetModsLogIfOverLimit(g_modsLogPrimary, true);
    resetModsLogIfOverLimit(g_modsLogSecondary, false);

    if (corruptCount > 0) {
        char cmsg[1024];
        int cn = std::snprintf(cmsg, sizeof(cmsg),
            "[D4Ext-OpenIV] SKIPPED %zu corrupt/truncated/wrong-version mod file(s) e.g. %s (prevented short-read loading crash)\n",
            corruptCount, corruptSample.c_str());
        if (cn > 0) {
            if (cn >= static_cast<int>(sizeof(cmsg))) cn = sizeof(cmsg) - 1;
            writeLineToLogPath(g_modsLogPrimary, cmsg, static_cast<size_t>(cn), true);
            writeLineToLogPath(g_modsLogSecondary, cmsg, static_cast<size_t>(cn), false);
        }
    }

    if (unreadableCount > 0) {
        char umsg[1024];
        int un = std::snprintf(umsg, sizeof(umsg),
            "[D4Ext-OpenIV] SKIPPED %zu unreadable (EACCES) mod file(s) e.g. %s — "
            "Fix permissions or put mods/ in %s/mods\n",
            unreadableCount, unreadableSample.c_str(), g_gameDir);
        if (un > 0) {
            if (un >= static_cast<int>(sizeof(umsg))) un = sizeof(umsg) - 1;
            writeLineToLogPath(g_modsLogPrimary, umsg, static_cast<size_t>(un), true);
            writeLineToLogPath(g_modsLogSecondary, umsg, static_cast<size_t>(un), false);
        }
    }

    // Check once whether <gameDir>/update/x64/dlcpacks exists (case-insensitive, manual PC add-on DLC installs)
    g_hasBaseX64Dlc = false;
    g_baseX64DlcDir[0] = '\0';
    g_baseX64DlcDirLen = 0;
    if (g_gameDirLen > 0) {
        char step1[640], step2[640], step3[640];
        if (resolveChildDirCaseInsensitive(g_gameDir, "update", step1, sizeof(step1)) &&
            resolveChildDirCaseInsensitive(step1, "x64", step2, sizeof(step2)) &&
            resolveChildDirCaseInsensitive(step2, "dlcpacks", step3, sizeof(step3))) {
            size_t len = std::strlen(step3);
            if (len > 0 && len < sizeof(g_baseX64DlcDir)) {
                std::memcpy(g_baseX64DlcDir, step3, len + 1);
                g_baseX64DlcDirLen = len;
                g_hasBaseX64Dlc = true;
            }
        }
    }

    if (indexedFileCount == 0 && dirMap.empty() && g_modIndexComplete && !g_hasBaseX64Dlc) {
        g_modsDirCount = 0;
        LOGI("No mod files found inside configured mods/ directories");
        char msg[512];
        int mn = std::snprintf(msg, sizeof(msg),
            "[D4Ext-OpenIV] Scanned %zu mods dir(s) -> 0 mod files found | gameDir=%s\n",
            modsDirs.size(), g_gameDir);
        if (mn > 0) {
            if (mn >= static_cast<int>(sizeof(msg))) mn = sizeof(msg) - 1;
            writeLineToLogPath(g_modsLogPrimary, msg, static_cast<size_t>(mn), true);
            writeLineToLogPath(g_modsLogSecondary, msg, static_cast<size_t>(mn), false);
        }
        return false;
    }
    if (g_modsDirCount == 0 && !g_hasBaseX64Dlc) {
        return false;
    }

    g_modArena.clear();
    g_modArena.reserve((fileMap.size() + dirMap.size()) * 48u);
    {
        std::unordered_map<std::string, ArenaSpan> absPool;
        absPool.reserve(indexedFileCount + dirMap.size() + 16u);
        finalizeModIndexVec(fileMap, g_modFiles, absPool);
        finalizeModIndexVec(dirMap, g_modDirs, absPool);
    }
    g_modArena.shrink_to_fit();

    // Layer 1: Hook rage::fiDeviceLocal vtable (immune to libopeniv.so GOT overwrite)
    uintptr_t cFiOpen = *reinterpret_cast<const uintptr_t*>(base + OFF_FIDEVLOCAL_OPEN);
    uintptr_t cFiSize = *reinterpret_cast<const uintptr_t*>(base + OFF_FIDEVLOCAL_GETFILESIZE);
    uintptr_t cFiTime = *reinterpret_cast<const uintptr_t*>(base + OFF_FIDEVLOCAL_GETFILETIME);
    uintptr_t cFiFind = *reinterpret_cast<const uintptr_t*>(base + OFF_FIDEVLOCAL_FINDFILEBEGIN);
    uintptr_t cFiAttr = *reinterpret_cast<const uintptr_t*>(base + OFF_FIDEVLOCAL_GETATTRIBUTES);

    if (cFiOpen && cFiOpen != reinterpret_cast<uintptr_t>(&hookedFiDevOpen))          g_origFiDevOpen      = reinterpret_cast<FiDevOpenFn>(cFiOpen);
    if (cFiSize && cFiSize != reinterpret_cast<uintptr_t>(&hookedFiDevGetFileSize))   g_origFiDevFileSize  = reinterpret_cast<FiDevGetFileSizeFn>(cFiSize);
    if (cFiTime && cFiTime != reinterpret_cast<uintptr_t>(&hookedFiDevGetFileTime))   g_origFiDevFileTime  = reinterpret_cast<FiDevGetFileTimeFn>(cFiTime);
    if (cFiFind && cFiFind != reinterpret_cast<uintptr_t>(&hookedFiDevFindFileBegin)) g_origFiDevFindBegin = reinterpret_cast<FiDevFindBeginFn>(cFiFind);
    if (cFiAttr && cFiAttr != reinterpret_cast<uintptr_t>(&hookedFiDevGetAttributes)) g_origFiDevGetAttr   = reinterpret_cast<FiDevGetAttrFn>(cFiAttr);
    std::atomic_thread_fence(std::memory_order_release);

    int vtOk = 0;
    if (g_origFiDevOpen      && patchRelroSlot(base + OFF_FIDEVLOCAL_OPEN,          reinterpret_cast<uintptr_t>(&hookedFiDevOpen),          nullptr)) ++vtOk;
    if (g_origFiDevFileSize  && patchRelroSlot(base + OFF_FIDEVLOCAL_GETFILESIZE,   reinterpret_cast<uintptr_t>(&hookedFiDevGetFileSize),   nullptr)) ++vtOk;
    if (g_origFiDevFileTime  && patchRelroSlot(base + OFF_FIDEVLOCAL_GETFILETIME,   reinterpret_cast<uintptr_t>(&hookedFiDevGetFileTime),   nullptr)) ++vtOk;
    if (g_origFiDevFindBegin && patchRelroSlot(base + OFF_FIDEVLOCAL_FINDFILEBEGIN, reinterpret_cast<uintptr_t>(&hookedFiDevFindFileBegin), nullptr)) ++vtOk;
    if (g_origFiDevGetAttr   && patchRelroSlot(base + OFF_FIDEVLOCAL_GETATTRIBUTES, reinterpret_cast<uintptr_t>(&hookedFiDevGetAttributes), nullptr)) ++vtOk;

    // Layer 2: Hook libgtav.so libc GOT slots
    int gotOk = patchModsGotHooksLocked(base);

    if (vtOk > 0 || gotOk > 0) {
        g_modsHooked.store(true, std::memory_order_release);
        const char* mods0Label = (g_modsDirCount > 0) ? g_modsDirs[0] : "(base-x64-dlc)";
        LOGI("OpenIV mods redirector active (vtable=%d/5 got=%d/8 files=%zu dirs=%zu x64dlc=%d) gameDir=%s mods0=%s",
             vtOk, gotOk, indexedFileCount, g_modsDirCount, g_hasBaseX64Dlc ? 1 : 0, g_gameDir, mods0Label);

        char hdr[1024];
        int hn = std::snprintf(hdr, sizeof(hdr),
            "[D4Ext-OpenIV] Active (vtable=%d/5 got=%d/8 files=%zu x64dlc=%d) | gameDir=%s | mods0=%s%s%s\n",
            vtOk, gotOk, indexedFileCount, g_hasBaseX64Dlc ? 1 : 0, g_gameDir, mods0Label,
            g_modsDirCount > 1 ? " | mods1=" : "",
            g_modsDirCount > 1 ? g_modsDirs[1] : "");
        if (hn > 0) {
            if (hn >= static_cast<int>(sizeof(hdr))) hn = sizeof(hdr) - 1;
            writeLineToLogPath(g_modsLogPrimary, hdr, static_cast<size_t>(hn), true);
            writeLineToLogPath(g_modsLogSecondary, hdr, static_cast<size_t>(hn), false);
        }
        return true;
    }
    return false;
}

// ============================================================================
// Boot-Time Asset Store Pool Limit Guard (Zero Runtime / Per-Frame Cost)
// Hooks CGameConfig::D0 (.data.rel.ro) once during fwConfigManager::Load()
// cleanup right after gameconfig.xml populates m_PoolSizes & CGameConfig,
// raises safe minimum floors for mod-critical asset stores (MetaDataStore,
// ClothStore, DwdStore, FragmentStore, ArchiveCount, MaxExtra*ModelInfos, etc.)
// without ever lowering user gameconfig values or touching PedPool/VehiclePool,
// then immediately restores the original vtable slot.
// ============================================================================

struct FwPoolSizeMapEntry {
    uint32_t key;
    int32_t  value;
    FwPoolSizeMapEntry* next;
};

struct FwConfigManagerLayout {
    void* vptr;                    // +0x00
    FwPoolSizeMapEntry** buckets;  // +0x08 (atMap<uint32_t, int32_t>::m_Hash)
    uint16_t numBuckets;           // +0x10 (m_Slots)
    uint16_t numEntries;           // +0x12 (m_Used)
    uint32_t _pad;                 // +0x14
    uint8_t* configData;           // +0x18 (CGameConfig*)
};

struct PoolTierRule {
    uint32_t hash;        // atStringHash(PoolName, 0)
    int32_t  floor[3];    // [Standard, High, Extreme]; 0 = leave stock untouched
    int32_t  headroom[3]; // Extra slots above vanilla if below softCap
    int32_t  softCap[3];  // Do not add headroom above this
    int32_t  hardMax;     // 0 = no upper clamp; >0 = binary-verified engine ceiling clamp
};

// Mod Pool Limit tiers: 0 = Standard (6GB+ safe), 1 = High (8GB+), 2 = Extreme (12GB+ / max safe engine limits).
// All allocations happen once during boot (0% per-frame overhead).
// Hard upper-bound clamps (FragmentStore <= 65000, AnimStore <= 64512) are ALWAYS enforced to protect
// against 16-bit index wraparound & RAM waste from extreme PC gameconfig.xml files.
static constexpr PoolTierRule kModPoolRules[] = {
    // Asset stores (verified active in gameconfig.xml m_PoolSizes on both 1.61.1 & 1.73.0)
    { 0x983a6ef3U, { 16384,  32768,  49152 }, { 6144,  8192, 12288 }, {  24576,  40960,  65536 },     0 }, // MetaDataStore   (DLC/mod .ymt/.meta)
    { 0x86ca0ee2U, {  3072,   6144,  10240 }, { 1024,  2048,  2048 }, {   4096,   8192,  12288 },     0 }, // ClothStore      (ped/skin .yld cloth)
    { 0x68065b7aU, { 16384,  32768,  49152 }, { 4096,  8192, 12288 }, {  24576,  40960,  65536 },     0 }, // DwdStore        (ped/skin/veh .ydd, 32-bit)
    // Binary-audited on both 1.61.1 (0x287c51c) & 1.73.0 (0x28994a8): fwArchetype::SetDrawableOrFragmentFile
    // masks `and w12, w11, #0xffff` (unsigned 16-bit hard ceiling 65534, 0xffff = INVALID_FRAG_INDEX).
    { 0x3066500cU, { 61440,  63488,  65000 }, { 4096,  1512,     0 }, {  64000,  65000,  65000 }, 65000 }, // FragmentStore   (veh/modkit/prop/ped .yft, 16-bit)
    { 0xb4419501U, { 12288,  16384,  24576 }, { 4096,  4096,  4096 }, {  16384,  20480,  28672 },     0 }, // MapTypesStore   (DLC/MLO .ytyp archetypes)
    { 0x9b36d076U, { 16384,  32768,  49152 }, { 4096,  8192, 12288 }, {  24576,  40960,  65536 },     0 }, // MapDataStore    (DLC/MLO .ymap placements)
    { 0x0f61fc4dU, { 24576,  40960,  57344 }, { 4096,  8192,  8192 }, {  30720,  49152,  65536 },     0 }, // BoundsStore     (DLC/map .ybn collisions)
    { 0x2cdfe406U, {     0,   8192,  16384 }, {    0,  4096,  4096 }, {      0,  12288,  20480 },     0 }, // StaticBounds    (MLO/map static collision bounds)
    { 0x999869f1U, {  1536,   3072,   4096 }, {  512,  1024,  2048 }, {   2048,   4096,   6144 },     0 }, // PtFxAssetStore  (particle FX .ypt packs)
    { 0xd9a77dffU, {  2048,   3072,   4096 }, {  512,  1024,  2048 }, {   3072,   4096,   6144 },     0 }, // ScaleformStore  (HUD/UI .gfx packs)
    { 0x460590a4U, {  2560,   4096,   6144 }, {  512,  2048,  2048 }, {   4096,   6144,   8192 },     0 }, // TextStore       (DLC .gxt2 text tables)
    // ScriptStore (g_StreamedScripts): guards 1.73.0 against older 1.61.1/PC gameconfig.xml shrinking ScriptStore to 1031
    // (which triggers "Fatal Error: Name registrar is full" during CFileLoader::AddAllRpfFiles). ~32 KB RAM on Standard.
    { 0x80cdd964U, {  2048,   3072,   4096 }, {  512,  1024,  1024 }, {   3072,   4096,   6144 },     0 }, // ScriptStore     (g_StreamedScripts .ysc scripts)
    { 0xee08d040U, {  1024,   2048,   3072 }, {  256,   512,   512 }, {   1536,   2560,   4096 },     0 }, // CutSceneStore   (DLC cutscenes)
    { 0x0995e411U, {   256,    512,    768 }, {  128,   256,   256 }, {    512,    768,   1024 },     0 }, // ExprDictStore   (ped/anim expressions)
    { 0x4cf1d097U, {   256,    512,    768 }, {  128,   256,   256 }, {    512,    768,   1024 },     0 }, // FrameFilterStore(anim frame filters)
    { 0x0cf40089U, {   128,    256,    512 }, {   64,   128,   128 }, {    256,    512,    768 },     0 }, // PoseMatcherStore(anim pose matchers)
    { 0x0aa57fdeU, {   256,    512,    768 }, {  128,   256,   256 }, {    512,    768,   1024 },     0 }, // NetworkDefStore (MoVE anim networks)
    // Binary-audited: fwDynamicArchetypeComponent::SetClipDictionaryIndex stores uint16_t (`strh`, < 65535).
    { 0x938c2ea1U, { 40960,  53248,  64000 }, { 6144,  6144,   512 }, {  49152,  59392,  64512 }, 64512 }, // AnimStore       (animation .ycd dicts, 16-bit)
    { 0x528acb56U, { 57344,  98304, 131072 }, { 8192, 16384, 32768 }, {  73728, 114688, 163840 },     0 }, // TxdStore        (texture .ytd dicts, 32-bit)
    { 0x941f03c9U, { 81920, 147456, 221184 }, { 8192, 16384, 24576 }, {  98304, 163840, 245760 },     0 }, // DrawableStore   (drawable .ydr models, 32-bit)
    // MLO / Map / Prop / VehicleStruct pools (Standard=0 untouched for low RAM; High/Extreme expanded for heavy map/MLO/car packs)
    { 0x529485a1U, {     0,   1024,   2048 }, {    0,   512,  1024 }, {      0,   1536,   3072 },     0 }, // InteriorProxy   (MLO interior proxies)
    { 0x24852309U, {     0,   1024,   2048 }, {    0,   512,  1024 }, {      0,   1536,   3072 },     0 }, // InteriorInst    (MLO interior instances)
    { 0x272e7f43U, {     0,   1024,   2048 }, {    0,   512,  1024 }, {      0,   1536,   3072 },     0 }, // PortalInst      (MLO portals)
    { 0x5411e15cU, {     0,  49152,  61440 }, {    0,  8192,  2560 }, {      0,  57344,  64000 },     0 }, // Building        (map/MLO static buildings)
    { 0x2e968919U, {     0,   3072,   4096 }, {    0,  1024,  2048 }, {      0,   4096,   6144 },     0 }, // AnimatedBuilding
    { 0x39958261U, {     0,   4096,   6144 }, {    0,  1024,  2048 }, {      0,   5120,   8192 },     0 }, // Object          (dynamic props/objects)
    { 0xf17288d6U, {     0,  32768,  49152 }, {    0,  8192, 12288 }, {      0,  40960,  61440 },     0 }, // Dummy Object    (static world props)
    { 0x0fd310bfU, {     0,    512,   1024 }, {    0,   256,   512 }, {      0,    768,   1536 },     0 }, // VehicleStruct   (vehicle structural defs)
    // Ped streaming pools (untouched on Standard; modest safe headroom on High/Extreme for heavy MP clothing/hair packs)
    { 0x2d370c34U, {     0,    140,    200 }, {    0,    40,    80 }, {      0,    160,    240 },     0 }, // CPedStreamRenderGfx
    { 0x0ab968f6U, {     0,     64,     96 }, {    0,    20,    40 }, {      0,     80,    128 },     0 }, // CPedStreamRequestGfx
    { 0x539c8eb8U, {     0,    160,    220 }, {    0,    40,    80 }, {      0,    180,    256 },     0 }, // CPedPropRenderGfx
    { 0x85fb462dU, {     0,     72,    100 }, {    0,    24,    40 }, {      0,     88,    128 },     0 }, // CPedPropRequestGfx
};

using CGameConfigD0Fn = void (*)(void*);
static CGameConfigD0Fn   g_origCGameConfigD0 = nullptr;
static std::atomic<bool> g_poolGuardHooked{false};
static std::atomic<bool> g_poolGuardApplied{false};
static std::atomic<int>  g_modPoolTier{0}; // -2=player replacement only, -1=vanilla, 0..2=user tiers

// Preserve the normal Standard limits for all formats in androidv.rpf.
// Do not reserve extra unrelated map, animation, effects or UI slots.
static bool playerPool(uint32_t hash) noexcept {
    switch (hash) {
        case 0x983a6ef3U: case 0x86ca0ee2U: case 0x68065b7aU: // metadata, cloth, drawable dictionaries
        case 0x3066500cU: case 0x528acb56U: case 0x941f03c9U: // fragments, textures, drawables
        case 0x80cdd964U: return true; // script registrar safety floor
        default: return false;
    }
}

static const char* modPoolTierName(int tier) noexcept {
    if (tier == -2) return "Standard-Player";
    if (tier < 0) return "Standard-Vanilla";
    if (tier >= 2) return "Extreme";
    if (tier == 1) return "High";
    return "Standard";
}

// Expands rage::fiDevice::sm_MaxExtraMounts (default=256 -> 2048 in Standard/High, 4096 in Extreme).
// s_ExtraMounts is dynamically allocated via `new[]` on the first `dlc*:/` mount using sm_MaxExtraMounts
// (40 bytes/entry = 80 KB for 2048 or 160 KB for 4096, uint16_t capacity <= 65535).
static int32_t applyExtraMountsExpansion(uintptr_t base, int tier) {
    if (!base || tier == -1) return -1;
    uintptr_t offMax = OFF_FIDEVICE_MAX_EXTRA_MOUNTS;
    uintptr_t offCap = OFF_FIDEVICE_EXTRA_MOUNTS_CAP;
    if (!offMax || !offCap) return -1;
    int32_t target = (tier >= 2) ? 4096 : 2048;
    auto* maxPtr = reinterpret_cast<int32_t*>(base + offMax);
    auto* capPtr = reinterpret_cast<const uint16_t*>(base + offCap);
    int32_t cur = *maxPtr;
    uint16_t cap = *capPtr;
    if (cap == 0 && cur >= 64 && cur < target) {
        *maxPtr = target;
        return target;
    }
    return cur;
}

static FwPoolSizeMapEntry* findPoolSizeEntry(FwConfigManagerLayout* mgr, uint32_t hash) {
    if (!mgr || !mgr->buckets || mgr->numBuckets == 0) return nullptr;
    uint32_t bucket = hash % static_cast<uint32_t>(mgr->numBuckets);
    FwPoolSizeMapEntry* e = mgr->buckets[bucket];
    for (int guard = 0; e && guard < 64; ++guard) {
        if (e->key == hash) return e;
        e = e->next;
    }
    return nullptr;
}

static void applyModPoolLimits(FwConfigManagerLayout* mgr) {
    if (!mgr || !mgr->buckets || mgr->numBuckets == 0) return;

    int rawTier = g_modPoolTier.load(std::memory_order_acquire);
    const bool playerOnly = rawTier == -2;
    bool vanillaMode = rawTier == -1;
    int tier = rawTier < 0 ? 0 : ((rawTier > 2) ? 2 : rawTier);

    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    int32_t dlcMounts = applyExtraMountsExpansion(base, tier);

    int expandedPools = 0;
    int clampedPools = 0;
    int32_t metaOld = -1, metaNew = -1;
    int32_t fragOld = -1, fragNew = -1;
    int32_t scrOld  = -1, scrNew  = -1;

    for (const auto& rule : kModPoolRules) {
        FwPoolSizeMapEntry* entry = findPoolSizeEntry(mgr, rule.hash);
        if (!entry) continue;
        int32_t cur = entry->value;
        if (cur <= 0) continue; // Respect sentinel (-1 / 0)
        int32_t target = cur;
        if (vanillaMode || (playerOnly && !playerPool(rule.hash))) {
            // Pure vanilla (no mods/, no x64/dlcpacks, no custom android/dlcpacks):
            // save tens of MB boot RAM on 6-8GB devices while still enforcing ScriptStore floor & 16-bit safety clamps!
            if (rule.hash == 0x80cdd964U && rule.floor[0] > 0 && target < rule.floor[0]) {
                target = rule.floor[0];
            }
        } else {
            int32_t fl = rule.floor[tier];
            int32_t hr = rule.headroom[tier];
            int32_t sc = rule.softCap[tier];
            if (fl > 0 && target < fl) target = fl;
            if (hr > 0 && cur < sc) {
                int32_t withHeadroom = cur + hr;
                if (withHeadroom > sc) withHeadroom = sc;
                if (withHeadroom > target) target = withHeadroom;
            }
        }
        if (rule.hardMax > 0 && target > rule.hardMax) {
            target = rule.hardMax;
            ++clampedPools;
        }
        if (target != cur) {
            entry->value = target;
            if (target > cur) ++expandedPools;
        }
        if (rule.hash == 0x983a6ef3U) {
            metaOld = cur;
            metaNew = entry->value;
        } else if (rule.hash == 0x3066500cU) {
            fragOld = cur;
            fragNew = entry->value;
        } else if (rule.hash == 0x80cdd964U) {
            scrOld = cur;
            scrNew = entry->value;
        }
    }

    int expandedCfg = 0;
    int clampedCfg = 0;
    int32_t pedOld = -1, pedNew = -1;
    int32_t vehOld = -1, vehNew = -1;
    int32_t wepOld = -1, wepNew = -1;
    int32_t archOld = -1, archNew = -1;
    uint8_t* cfg = mgr->configData;
    if (cfg) {
        auto adjustCfgI32 = [&](size_t off, int32_t floorVal, int32_t hardMax, int32_t* outOld, int32_t* outNew) {
            int32_t* ptr = reinterpret_cast<int32_t*>(cfg + off);
            int32_t cur = *ptr;
            if (outOld) *outOld = cur;
            int32_t target = cur;
            if (cur > 0) {
                if (!vanillaMode && floorVal > 0 && target < floorVal) target = floorVal;
                if (hardMax > 0 && target > hardMax) {
                    target = hardMax;
                    ++clampedCfg;
                }
                if (target != cur) {
                    *ptr = target;
                    if (target > cur) ++expandedCfg;
                }
            }
            if (outNew) *outNew = target;
        };
        // Verified identical on both 1.61.1 (libgt61.so) & 1.73.0 (libgtav.so):
        // CModelInfoConfig (CGameConfig+0x2e8) block 0xf000 capacities + CConfigStreamingEngine (+0x33c).
        static constexpr int32_t kPedFloors[3] = {  640, 2048, 4096 };
        static constexpr int32_t kVehFloors[3] = { 2048, 4096, 8192 };
        static constexpr int32_t kWepFloors[3] = {  768, 2048, 4096 };
        adjustCfgI32(0x318, kPedFloors[tier],  8192, &pedOld, &pedNew); // MaxExtraPedModelInfos     (sizeof=656B)
        adjustCfgI32(0x31c, playerOnly ? 0 : kVehFloors[tier], 12288, &vehOld, &vehNew);
        adjustCfgI32(0x320, playerOnly ? 0 : kWepFloors[tier],  6144, &wepOld, &wepNew);
        // ArchiveCount safely bounded inside static fiCollection::sm_Collections (3672 on 1.61.1, 5720 on 1.73.0)
        static constexpr int32_t kArch161[3] = { 3584, 3616, 3648 };
        static constexpr int32_t kArch173[3] = { 5120, 5440, 5664 };
        int32_t archFloor = isBuild161() ? kArch161[tier] : kArch173[tier];
        // Keep the shipped 1.61.1 count (sm_Collections = 0x72c0 / 8 slots).
        // The expansion floor is not the maximum for an already valid config.
        int32_t archMax   = isBuild161() ? 3672 : 5664;
        adjustCfgI32(0x33c, archFloor, archMax, &archOld, &archNew);    // ArchiveCount
    }

    LOGI("PoolLimitGuard applied: tier=%s pools=+%d/c%d cfg=+%d/c%d dlcMounts=%d entries=%u MetaDataStore=%d->%d FragmentStore=%d->%d ScriptStore=%d->%d ExtraPed=%d->%d ExtraVeh=%d->%d ExtraWep=%d->%d ArchiveCount=%d->%d",
         modPoolTierName(rawTier), expandedPools, clampedPools, expandedCfg, clampedCfg, dlcMounts,
         static_cast<unsigned>(mgr->numEntries),
         metaOld, metaNew, fragOld, fragNew, scrOld, scrNew, pedOld, pedNew, vehOld, vehNew, wepOld, wepNew, archOld, archNew);

    // One-shot boot diagnostic persisted to mods.log (when active) so ColorOS/MTK BLASTBufferQueue
    // logcat spam cannot evict PoolLimitGuard status from troubleshooting reports.
    if (g_modsLogPrimary[0] || g_modsLogSecondary[0]) {
        char pline[448];
        int pn = std::snprintf(pline, sizeof(pline),
            "[D4Ext-PoolGuard] data=%s tier=%s pools=+%d/c%d cfg=+%d/c%d dlcMounts=%d entries=%u Meta=%d->%d Frag=%d->%d Scr=%d->%d ExtraPed=%d->%d ExtraVeh=%d->%d ExtraWep=%d->%d Arch=%d->%d\n",
            isBuild161() ? "1.61.1" : "1.73.0", modPoolTierName(rawTier),
            expandedPools, clampedPools, expandedCfg, clampedCfg, dlcMounts,
            static_cast<unsigned>(mgr->numEntries),
            metaOld, metaNew, fragOld, fragNew, scrOld, scrNew, pedOld, pedNew, vehOld, vehNew, wepOld, wepNew, archOld, archNew);
        if (pn > 0) {
            if (pn >= static_cast<int>(sizeof(pline))) pn = sizeof(pline) - 1;
            std::lock_guard<std::mutex> lk(g_modsLogMu);
            writeLineToLogPath(g_modsLogPrimary, pline, static_cast<size_t>(pn), false);
            writeLineToLogPath(g_modsLogSecondary, pline, static_cast<size_t>(pn), false);
        }
    }
}

static void hookedCGameConfigD0(void* self) {
    CGameConfigD0Fn origFn = g_origCGameConfigD0;
    if (!g_poolGuardApplied.load(std::memory_order_acquire)) {
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        if (base) {
            auto* mgr = *reinterpret_cast<FwConfigManagerLayout* const*>(base + OFF_FWCONFIGMANAGER_INSTANCE);
            if (mgr && mgr->buckets &&
                mgr->numBuckets > 0 && mgr->numBuckets <= 16384 &&
                mgr->numEntries >= 16 &&
                mgr->configData && self != mgr->configData) {
                if (!g_poolGuardApplied.exchange(true, std::memory_order_acq_rel)) {
                    applyModPoolLimits(mgr);
                    if (origFn) {
                        patchRelroSlot(base + OFF_VTABLE_CGAMECONFIG_D0,
                                       reinterpret_cast<uintptr_t>(origFn), nullptr);
                    }
                }
            }
        }
    }
    if (origFn) {
        origFn(self);
    }
}

static bool installPoolLimitGuardLocked(uintptr_t base) {
    if (!base) return false;
    int tier = g_modPoolTier.load(std::memory_order_acquire);
    int32_t mountsNow = applyExtraMountsExpansion(base, tier);
    if (g_poolGuardHooked.load(std::memory_order_acquire)) return true;

    uintptr_t cur = *reinterpret_cast<const uintptr_t*>(base + OFF_VTABLE_CGAMECONFIG_D0);
    if (!cur || cur == reinterpret_cast<uintptr_t>(&hookedCGameConfigD0)) {
        return g_poolGuardHooked.load(std::memory_order_acquire);
    }
    if (cur != (base + OFF_ORIG_CGAMECONFIG_D0)) {
        LOGE("PoolLimitGuard skipped: CGameConfig::D0 mismatch (cur=0x%lx expected=0x%lx)",
             static_cast<unsigned long>(cur),
             static_cast<unsigned long>(base + OFF_ORIG_CGAMECONFIG_D0));
        return false;
    }
    g_origCGameConfigD0 = reinterpret_cast<CGameConfigD0Fn>(cur);
    std::atomic_thread_fence(std::memory_order_release);
    if (patchRelroSlot(base + OFF_VTABLE_CGAMECONFIG_D0,
                       reinterpret_cast<uintptr_t>(&hookedCGameConfigD0), nullptr)) {
        g_poolGuardHooked.store(true, std::memory_order_release);
        LOGI("PoolLimitGuard armed on CGameConfig::D0 (base=0x%lx tier=%s dlcMounts=%d)",
             static_cast<unsigned long>(base), modPoolTierName(tier), mountsNow);
        return true;
    }
    return false;
}

// ============================================================================
// ShaderSpuGuard — prevents 1x-allocated PC mod shaders (m_Flags & 0x80) from
// overflowing Android Vulkan's 5x m_SpuSize ring buffer into adjacent resource
// objects (e.g. crSkeletonData -> pgBase::pgBase 'PageMap overflow' crash).
// Zero per-frame overhead (runs only on streaming placement), zero extra RAM on
// authentic Rockstar 5x resources (slots 1..4 all-zero inside chunk bounds).
// ============================================================================
struct RscSortedChunk {
    uint64_t addr;
    uint64_t sizeAndIdx;
};

struct RscMapChunk {
    uint64_t srcAddr;
    uint64_t destAddr;
    uint64_t size;
};

using PlaceShaderFn = void (*)(void*, void*, void**, int);
static PlaceShaderFn         g_origPlaceShader = nullptr;
static std::atomic<bool>     g_shaderSpuGuardHooked{false};
static std::atomic<uint32_t> g_shaderSpuFixedCount{0};

static inline const RscSortedChunk* findRscSortedChunk(const RscSortedChunk* chunks, uint32_t count, uint64_t ptr) {
    uint32_t lo = 0;
    uint32_t hi = count;
    while (lo < hi) {
        uint32_t mid = lo + ((hi - lo) >> 1);
        uint64_t end = chunks[mid].addr + (chunks[mid].sizeAndIdx & 0x00FFFFFFFFFFFFFFULL);
        if (end > ptr) {
            hi = mid;
        } else {
            lo = mid + 1;
        }
    }
    if (lo >= count) return nullptr;
    uint64_t start = chunks[lo].addr;
    uint64_t sz = chunks[lo].sizeAndIdx & 0x00FFFFFFFFFFFFFFULL;
    if (ptr >= start && ptr < start + sz) return &chunks[lo];
    return nullptr;
}

static uintptr_t resolveRscPtrToDest(const uint8_t* rsc, uint64_t rawPtr, uintptr_t* outChunkEnd) {
    if (!rawPtr) return 0;
    uint32_t numChunks = rsc[0x1020];
    if (numChunks == 0 || numChunks > 128) return 0;

    const auto* destChunks = reinterpret_cast<const RscSortedChunk*>(rsc + 0x820);
    if (const RscSortedChunk* dc = findRscSortedChunk(destChunks, numChunks, rawPtr)) {
        uint64_t sz = dc->sizeAndIdx & 0x00FFFFFFFFFFFFFFULL;
        *outChunkEnd = static_cast<uintptr_t>(dc->addr + sz);
        return static_cast<uintptr_t>(rawPtr);
    }

    const auto* srcChunks = reinterpret_cast<const RscSortedChunk*>(rsc + 0x20);
    const RscSortedChunk* sc = findRscSortedChunk(srcChunks, numChunks, rawPtr);
    if (!sc) return 0;

    uint32_t mapIdx = static_cast<uint32_t>(sc->sizeAndIdx >> 56);
    if (mapIdx >= 128) return 0;

    const uint8_t* mapPtr = *reinterpret_cast<const uint8_t* const*>(rsc + 0x00);
    if (!mapPtr) return 0;
    const auto* mapChunks = reinterpret_cast<const RscMapChunk*>(mapPtr + 0x10);
    const RscMapChunk& mc = mapChunks[mapIdx];
    if (!mc.destAddr || rawPtr < mc.srcAddr) return 0;
    uint64_t rel = rawPtr - mc.srcAddr;
    if (rel >= mc.size || mc.size > UINTPTR_MAX - mc.destAddr) return 0;
    *outChunkEnd = static_cast<uintptr_t>(mc.destAddr + mc.size);
    return static_cast<uintptr_t>(mc.destAddr + rel);
}

static inline bool hasNonZeroBytes(const uint8_t* ptr, size_t len) {
    size_t i = 0;
    for (; i + 8 <= len; i += 8) {
        uint64_t w;
        std::memcpy(&w, ptr + i, sizeof(w));
        if (w != 0) return true;
    }
    for (; i < len; ++i) {
        if (ptr[i] != 0) return true;
    }
    return false;
}

static void hookedPlaceShader(void* factory, void* rscVoid, void** shaders, int count) {
    PlaceShaderFn origFn = g_origPlaceShader;
    if (rscVoid && shaders && count > 0) {
        const auto* rsc = reinterpret_cast<const uint8_t*>(rscVoid);
        uint32_t numChunks = rsc[0x1020];
        if (numChunks > 0 && numChunks <= 128) {
            // Zero padding cannot prove that all five slots belong to this shader.
            // A short slot in the same resource identifies mixed/PC layout.
            bool mixedGroup=false;
            for (int pass=0;pass<2;++pass) {
            if (pass && !mixedGroup) break;
            for (int i = 0; i < count; ++i) {
                uint64_t rawSh = reinterpret_cast<uintptr_t>(shaders[i]);
                if (!rawSh) continue;
                uintptr_t shChunkEnd = 0;
                uintptr_t shDest = resolveRscPtrToDest(rsc, rawSh, &shChunkEnd);
                if (!shDest || (shChunkEnd - shDest) < 0x28U) continue;

                auto* shBytes = reinterpret_cast<uint8_t*>(shDest);
                uint8_t flags = shBytes[0x13];
                if ((flags & 0x80U) == 0) continue; // Already non-multibuffered -> RAGE allocates 5x on heap

                uint16_t spuSize = 0;
                std::memcpy(&spuSize, shBytes + 0x16, sizeof(spuSize));
                if (spuSize == 0) continue;

                uint64_t basis = 0;
                std::memcpy(&basis, shBytes + 0x08, sizeof(basis));
                if (basis > 0xFFFFFFFFULL) continue; // Already placed (64-bit grcEffect*), never touch

                uint64_t rawEnt = 0;
                std::memcpy(&rawEnt, shBytes + 0x00, sizeof(rawEnt));
                if (!rawEnt) continue;

                uintptr_t entChunkEnd = 0;
                uintptr_t entDest = resolveRscPtrToDest(rsc, rawEnt, &entChunkEnd);
                if (!entDest) continue;

                const uintptr_t avail = entChunkEnd - entDest;
                const uint64_t needed5x = static_cast<uint64_t>(spuSize) * 5ULL;
                if (spuSize > avail) continue;
                bool unsafeInPlace = mixedGroup;
                if (needed5x > avail) {
                    unsafeInPlace = true;
                } else if (hasNonZeroBytes(reinterpret_cast<const uint8_t*>(entDest + spuSize),
                                           static_cast<size_t>(needed5x - spuSize))) {
                    unsafeInPlace = true;
                }

                if (unsafeInPlace) {
                    if (isBuild161()) mixedGroup=true;
                    // Clear FLAG_MULTIBUFFERED_IN_PLACE (bit 7) so grcInstanceData::grcInstanceData
                    // allocates a safe 5*m_SpuSize ring buffer on the game heap (freed in ~grcInstanceData)
                    // without overflowing into adjacent shader/bound/geometry/skeleton structs.
                    shBytes[0x13] = static_cast<uint8_t>(flags & ~0x80U);
                    uint32_t n = g_shaderSpuFixedCount.fetch_add(1, std::memory_order_relaxed) + 1;
                    if (n <= 12) {
                        LOGI("ShaderSpuGuard #%u: protected shader (spu=0x%x avail=0x%lx)",
                             n, static_cast<unsigned>(spuSize), static_cast<unsigned long>(avail));
                    }
                    }
                }
            }
        }
    }
    if (origFn) {
        origFn(factory, rscVoid, shaders, count);
    }
}

static bool installShaderSpuGuardLocked(uintptr_t base) {
    if (!base) return false;
    if (g_shaderSpuGuardHooked.load(std::memory_order_acquire)) return true;

    uintptr_t cur = *reinterpret_cast<const uintptr_t*>(base + OFF_VTABLE_SHADERFACTORY_PLACE);
    if (!cur || cur == reinterpret_cast<uintptr_t>(&hookedPlaceShader)) {
        return g_shaderSpuGuardHooked.load(std::memory_order_acquire);
    }
    if (cur != (base + OFF_ORIG_SHADERFACTORY_PLACE)) {
        LOGE("ShaderSpuGuard skipped: PlaceShader mismatch (cur=0x%lx expected=0x%lx)",
             static_cast<unsigned long>(cur),
             static_cast<unsigned long>(base + OFF_ORIG_SHADERFACTORY_PLACE));
        return false;
    }
    g_origPlaceShader = reinterpret_cast<PlaceShaderFn>(cur);
    std::atomic_thread_fence(std::memory_order_release);
    if (patchRelroSlot(base + OFF_VTABLE_SHADERFACTORY_PLACE,
                       reinterpret_cast<uintptr_t>(&hookedPlaceShader), nullptr)) {
        g_shaderSpuGuardHooked.store(true, std::memory_order_release);
        LOGI("ShaderSpuGuard armed on grmShaderFactoryStandard::PlaceShader (base=0x%lx)",
             static_cast<unsigned long>(base));
        return true;
    }
    return false;
}

// ============================================================================
// Vulkan 1.1 / 1.2 Compatibility Layer (Zero Overhead on Vulkan 1.3+, Zero
// Per-Frame Overhead on Vulkan 1.1/1.2)
//
// Both libgtav.so (1.73.0) and libgt61.so (1.61.1) already run exclusively on
// their built-in Vulkan 1.0/1.1 VkRenderPass + VkFramebuffer backend
// (s_UseRenderPasses = 1) and import only 103 pure Vulkan 1.0/1.1 functions,
// with a built-in vkCmdResetQueryPool fallback when vkResetQueryPool == NULL.
// Only grcDevice::InitClass hard-gates apiVersion >= 1.3 and unconditionally
// chains 1.2/1.3 feature structs into vkGetPhysicalDeviceFeatures2/vkCreateDevice.
//
// This GOT shim intercepts those boot-time calls on Vulkan 1.1/1.2 GPUs:
//   1. Clamps VkApplicationInfo.apiVersion to the loader's instance version
//      (with automatic retry on VK_ERROR_INCOMPATIBLE_DRIVER).
//   2. Passes grcDevice::InitClass's legacy 1.3 check when real GPU >= 1.1.
//   3. Probes real device extensions and promotes supported 1.2/1.3 features
//      to their Vulkan 1.1 KHR/EXT equivalents (VK_EXT_scalar_block_layout,
//      VK_EXT_host_query_reset, VK_KHR_maintenance4, VK_EXT_image_robustness,
//      VK_KHR_spirv_1_4, VK_EXT_shader_demote_to_helper_invocation,
//      VK_KHR_vulkan_memory_model) while stripping unsupported pNext structs
//      and providing a 3-tier vkCreateDevice fallback for strict OEM drivers.
//   4. Resolves vkResetQueryPool -> vkResetQueryPoolEXT when enabled on 1.1.
//   5. On-the-fly downgrades SPIR-V 1.4/1.5/1.6 modules in vkCreateShaderModule
//      to the device's max supported SPIR-V version (zero-copy fast path when
//      shaders are already <= max supported SPIR-V version).
//   6. Automatically unhooks all boot-only GOT slots right after vkCreateDevice
//      succeeds (and ALL 8 slots on Vulkan 1.3+ GPUs) -> 0.00% frame overhead.
// ============================================================================

struct Vk11ExtCaps {
    bool probed            = false;
    bool extHostQueryReset = false;
    bool extScalarBlock    = false;
    bool extMaintenance4   = false;
    bool extImageRobust    = false;
    bool extSpirv14        = false;
    bool extFloatControls  = false;
    bool extDemote         = false;
    bool extDriverProps    = false;
    bool extVulkanMemMod   = false;
    bool extRobustness2    = false;
    bool queriedDemote     = false;
    bool queriedVmm        = false;
};

static std::mutex g_vk11Mu;
static Vk11ExtCaps g_vk11Caps{};
static char g_vk11GpuName[VK_MAX_PHYSICAL_DEVICE_NAME_SIZE] = {};
static uint32_t g_vk11VendorId = 0;

static PFN_vkCreateInstance                     g_origVkCreateInstance         = nullptr;
static PFN_vkGetPhysicalDeviceProperties        g_origVkGetPhysProps           = nullptr;
static PFN_vkGetPhysicalDeviceProperties2       g_origVkGetPhysProps2          = nullptr;
static PFN_vkGetPhysicalDeviceFeatures2         g_origVkGetPhysFeats2          = nullptr;
static PFN_vkEnumerateDeviceExtensionProperties g_origVkEnumDevExts            = nullptr;
static PFN_vkCreateDevice                       g_origVkCreateDevice           = nullptr;
static PFN_vkGetDeviceProcAddr                  g_origVkGetDevProcAddr         = nullptr;
static PFN_vkCreateShaderModule                 g_origVkCreateShaderModule     = nullptr;
static PFN_vkCreateSwapchainKHR                 g_origVkCreateSwapchainKHR     = nullptr;
static PFN_vkGetPhysicalDeviceSurfacePresentModesKHR g_origVkGetPhysSurfPresentModesKHR = nullptr;

// Thread-safe fixed-size VkDevice -> VkPhysicalDevice map (zero heap allocations)
struct VkDevicePhysEntry {
    VkDevice         device;
    VkPhysicalDevice physDev;
};
static constexpr size_t kMaxTrackedVkDevices = 16;
static std::mutex        g_vkDevPhysMu;
static VkDevicePhysEntry g_vkDevPhysMap[kMaxTrackedVkDevices] = {};
static size_t            g_vkDevPhysCount = 0;
static size_t            g_vkDevPhysNext  = 0;
static VkPhysicalDevice  g_vkLastPhysDev  = VK_NULL_HANDLE;

static void vkRecordDevicePhysDev(VkDevice device, VkPhysicalDevice physDev) {
    if (device == VK_NULL_HANDLE || physDev == VK_NULL_HANDLE) return;
    std::lock_guard<std::mutex> lk(g_vkDevPhysMu);
    g_vkLastPhysDev = physDev;
    for (size_t i = 0; i < g_vkDevPhysCount; ++i) {
        if (g_vkDevPhysMap[i].device == device) {
            g_vkDevPhysMap[i].physDev = physDev;
            return;
        }
    }
    if (g_vkDevPhysCount < kMaxTrackedVkDevices) {
        g_vkDevPhysMap[g_vkDevPhysCount++] = {device, physDev};
    } else {
        g_vkDevPhysMap[g_vkDevPhysNext % kMaxTrackedVkDevices] = {device, physDev};
        ++g_vkDevPhysNext;
    }
}

static VkPhysicalDevice vkLookupDevicePhysDev(VkDevice device) {
    if (device == VK_NULL_HANDLE) return VK_NULL_HANDLE;
    std::lock_guard<std::mutex> lk(g_vkDevPhysMu);
    for (size_t i = 0; i < g_vkDevPhysCount; ++i) {
        if (g_vkDevPhysMap[i].device == device) {
            return g_vkDevPhysMap[i].physDev;
        }
    }
    return g_vkLastPhysDev;
}

static std::atomic<bool>     g_vk11Hooked{false};
static std::atomic<bool>     g_vk11BootUnhooked{false};
static std::atomic<bool>     g_vk11CompatActive{false};
static std::atomic<uint32_t> g_vk11RealPhysVer{0};
static std::atomic<uint32_t> g_vk11MaxSpvVer{d4vk11::kSpvVer16};
static std::atomic<bool>     g_vk11FeatDemote{false};
static std::atomic<bool>     g_vk11AllowVmm{true};
static std::atomic<bool>     g_vk11AllowHqr{false};
static std::atomic<bool>     g_vk11UseExtHqr{false};
static std::atomic<bool>     g_vk11HasDriverProps{true};
static std::atomic<bool>     g_vk11ExtsProbed{false};
static std::atomic<bool>     g_vk11FirstShaderLogged{false};
static std::atomic<uint32_t> g_vk11ShadersRewritten{0};
static std::atomic<uint32_t> g_vk11ShadersPassed{0};

static void vk11AppendDiagLog(const char* line) {
    if (!line || !line[0]) return;
    LOGI("%s", line);
    if (g_modsLogPrimary[0] || g_modsLogSecondary[0]) {
        char buf[512];
        int n = std::snprintf(buf, sizeof(buf), "%s\n", line);
        if (n > 0) {
            if (n >= static_cast<int>(sizeof(buf))) n = static_cast<int>(sizeof(buf)) - 1;
            std::lock_guard<std::mutex> lk(g_modsLogMu);
            writeLineToLogPath(g_modsLogPrimary, buf, static_cast<size_t>(n), false);
            writeLineToLogPath(g_modsLogSecondary, buf, static_cast<size_t>(n), false);
        }
    }
}

static void vk11ProbeExtensionsLocked(VkPhysicalDevice physDev) {
    if (g_vk11Caps.probed || !physDev || !g_origVkEnumDevExts) return;
    g_vk11Caps.probed = true;
    uint32_t count = 0;
    if (g_origVkEnumDevExts(physDev, nullptr, &count, nullptr) != VK_SUCCESS || count == 0) {
        return;
    }
    if (count > 2048U) count = 2048U;
    std::vector<VkExtensionProperties> exts(count);
    VkResult er = g_origVkEnumDevExts(physDev, nullptr, &count, exts.data());
    if (er != VK_SUCCESS && er != VK_INCOMPLETE) return;
    for (uint32_t i = 0; i < count; ++i) {
        const char* name = exts[i].extensionName;
        if (std::strcmp(name, "VK_EXT_host_query_reset") == 0)                     g_vk11Caps.extHostQueryReset = true;
        else if (std::strcmp(name, "VK_EXT_scalar_block_layout") == 0)             g_vk11Caps.extScalarBlock    = true;
        else if (std::strcmp(name, "VK_KHR_maintenance4") == 0)                    g_vk11Caps.extMaintenance4   = true;
        else if (std::strcmp(name, "VK_EXT_image_robustness") == 0)                g_vk11Caps.extImageRobust    = true;
        else if (std::strcmp(name, "VK_KHR_spirv_1_4") == 0)                       g_vk11Caps.extSpirv14        = true;
        else if (std::strcmp(name, "VK_KHR_shader_float_controls") == 0)           g_vk11Caps.extFloatControls  = true;
        else if (std::strcmp(name, "VK_EXT_shader_demote_to_helper_invocation") == 0) g_vk11Caps.extDemote      = true;
        else if (std::strcmp(name, "VK_KHR_driver_properties") == 0)               g_vk11Caps.extDriverProps    = true;
        else if (std::strcmp(name, "VK_KHR_vulkan_memory_model") == 0)             g_vk11Caps.extVulkanMemMod   = true;
        else if (std::strcmp(name, "VK_EXT_robustness2") == 0)                     g_vk11Caps.extRobustness2    = true;
    }
    uint32_t realVer = g_vk11RealPhysVer.load(std::memory_order_acquire);
    g_vk11HasDriverProps.store((realVer >= VK_API_VERSION_1_2) || g_vk11Caps.extDriverProps, std::memory_order_release);
    g_vk11ExtsProbed.store(true, std::memory_order_release);
}

static void vk11UnhookSlots(bool unhookAll) {
    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    if (!base) return;
    if (g_origVkCreateInstance) {
        patchRelroSlot(base + OFF_GOT_VK_CREATE_INSTANCE, reinterpret_cast<uintptr_t>(g_origVkCreateInstance), nullptr);
    }
    if (g_origVkGetPhysProps) {
        patchRelroSlot(base + OFF_GOT_VK_GET_PHYS_PROPS, reinterpret_cast<uintptr_t>(g_origVkGetPhysProps), nullptr);
    }
    if (g_origVkGetPhysFeats2) {
        patchRelroSlot(base + OFF_GOT_VK_GET_PHYS_FEATS2, reinterpret_cast<uintptr_t>(g_origVkGetPhysFeats2), nullptr);
    }
    // Keep vkCreateDevice (tracks VkDevice -> VkPhysicalDevice; 0 per-frame calls)
    // and vkCreateSwapchainKHR (IMMEDIATE V-Sync OFF + extent log; 0 per-frame calls) hooked.
    if (unhookAll) {
        if (g_origVkGetPhysProps2) {
            patchRelroSlot(base + OFF_GOT_VK_GET_PHYS_PROPS2, reinterpret_cast<uintptr_t>(g_origVkGetPhysProps2), nullptr);
        }
        if (g_origVkGetDevProcAddr) {
            patchRelroSlot(base + OFF_GOT_VK_GET_DEV_PROC_ADDR, reinterpret_cast<uintptr_t>(g_origVkGetDevProcAddr), nullptr);
        }
        if (g_origVkCreateShaderModule) {
            patchRelroSlot(base + OFF_GOT_VK_CREATE_SHADER_MODULE, reinterpret_cast<uintptr_t>(g_origVkCreateShaderModule), nullptr);
        }
    } else if (g_vk11HasDriverProps.load(std::memory_order_acquire) && g_origVkGetPhysProps2) {
        patchRelroSlot(base + OFF_GOT_VK_GET_PHYS_PROPS2, reinterpret_cast<uintptr_t>(g_origVkGetPhysProps2), nullptr);
    }
}

static uint32_t vk11QueryLoaderInstanceVersion() {
    void* fz = dlopen("libfzvulkan.so", RTLD_NOLOAD);
    if (!fz) fz = dlopen("libfzvulkan.so", RTLD_LAZY);
    if (!fz) return VK_API_VERSION_1_3;
    // Per Vulkan 1.1 spec, vkGetInstanceProcAddr(NULL, "vkEnumerateInstanceVersion") safely
    // returns NULL on Vulkan 1.0 loaders without triggering libfzvulkan's missing-symbol abort.
    auto pGetInstProc = reinterpret_cast<PFN_vkGetInstanceProcAddr>(dlsym(fz, "vkGetInstanceProcAddr"));
    if (!pGetInstProc) return VK_API_VERSION_1_1;
    auto pEnumVer = reinterpret_cast<PFN_vkEnumerateInstanceVersion>(
        pGetInstProc(VK_NULL_HANDLE, "vkEnumerateInstanceVersion"));
    if (!pEnumVer) return VK_API_VERSION_1_0;
    uint32_t ver = VK_API_VERSION_1_0;
    if (pEnumVer(&ver) == VK_SUCCESS && ver >= VK_API_VERSION_1_0) {
        return ver;
    }
    return VK_API_VERSION_1_1;
}

static VKAPI_ATTR VkResult VKAPI_CALL hookedVkCreateInstance(
        const VkInstanceCreateInfo* pCreateInfo,
        const VkAllocationCallbacks* pAllocator,
        VkInstance* pInstance) {
    if (!g_origVkCreateInstance) return VK_ERROR_INITIALIZATION_FAILED;
    if (!pCreateInfo || !pCreateInfo->pApplicationInfo) {
        return g_origVkCreateInstance(pCreateInfo, pAllocator, pInstance);
    }

    const uint32_t reqVer = pCreateInfo->pApplicationInfo->apiVersion;
    const uint32_t loaderVer = vk11QueryLoaderInstanceVersion();

    uint32_t tryVer = reqVer;
    VkResult res = VK_ERROR_INITIALIZATION_FAILED;

    if (reqVer > loaderVer && loaderVer >= VK_API_VERSION_1_0) {
        VkInstanceCreateInfo modCI = *pCreateInfo;
        VkApplicationInfo modAI = *pCreateInfo->pApplicationInfo;
        modAI.apiVersion = loaderVer;
        modCI.pApplicationInfo = &modAI;
        tryVer = loaderVer;
        res = g_origVkCreateInstance(&modCI, pAllocator, pInstance);
        LOGI("[D4Ext-Vk11] vkCreateInstance clamped apiVersion %u.%u -> %u.%u (res=%d)",
             VK_API_VERSION_MAJOR(reqVer), VK_API_VERSION_MINOR(reqVer),
             VK_API_VERSION_MAJOR(loaderVer), VK_API_VERSION_MINOR(loaderVer),
             static_cast<int>(res));
    } else {
        res = g_origVkCreateInstance(pCreateInfo, pAllocator, pInstance);
    }

    // Defensive fallback if an Android 12+ loader reports 1.3 but the OEM ICD rejects 1.3
    if (res == VK_ERROR_INCOMPATIBLE_DRIVER) {
        static constexpr uint32_t kFallbacks[] = {
            VK_API_VERSION_1_2,
            VK_API_VERSION_1_1,
            VK_API_VERSION_1_0,
        };
        for (uint32_t fbVer : kFallbacks) {
            if (fbVer >= tryVer) continue;
            VkInstanceCreateInfo modCI = *pCreateInfo;
            VkApplicationInfo modAI = *pCreateInfo->pApplicationInfo;
            modAI.apiVersion = fbVer;
            modCI.pApplicationInfo = &modAI;
            res = g_origVkCreateInstance(&modCI, pAllocator, pInstance);
            LOGI("[D4Ext-Vk11] vkCreateInstance fallback apiVersion=%u.%u -> res=%d",
                 VK_API_VERSION_MAJOR(fbVer), VK_API_VERSION_MINOR(fbVer), static_cast<int>(res));
            if (res == VK_SUCCESS) break;
            if (res != VK_ERROR_INCOMPATIBLE_DRIVER) break;
        }
    }
    return res;
}

static VKAPI_ATTR void VKAPI_CALL hookedVkGetPhysicalDeviceProperties(
        VkPhysicalDevice physicalDevice,
        VkPhysicalDeviceProperties* pProperties) {
    if (!g_origVkGetPhysProps) return;
    g_origVkGetPhysProps(physicalDevice, pProperties);
    if (!pProperties) return;

    const uint32_t realVer = pProperties->apiVersion;
    g_vk11RealPhysVer.store(realVer, std::memory_order_release);

    if (realVer >= VK_API_VERSION_1_1 && realVer < VK_API_VERSION_1_3) {
        {
            std::lock_guard<std::mutex> lk(g_vk11Mu);
            if (!g_vk11GpuName[0]) {
                std::memcpy(g_vk11GpuName, pProperties->deviceName, sizeof(g_vk11GpuName) - 1);
                g_vk11GpuName[sizeof(g_vk11GpuName) - 1] = '\0';
                g_vk11VendorId = pProperties->vendorID;
            }
        }
        g_vk11CompatActive.store(true, std::memory_order_release);
        // Satisfy grcDevice::InitClass's legacy `apiVersion >= 1.3` check;
        // engine renders natively via VkRenderPass + VkFramebuffer (s_UseRenderPasses=1).
        pProperties->apiVersion = VK_API_VERSION_1_3;
    } else if (realVer >= VK_API_VERSION_1_3) {
        g_vk11CompatActive.store(false, std::memory_order_release);
    }
}

static VKAPI_ATTR void VKAPI_CALL hookedVkGetPhysicalDeviceProperties2(
        VkPhysicalDevice physicalDevice,
        VkPhysicalDeviceProperties2* pProperties) {
    if (!g_origVkGetPhysProps2) return;
    if (g_vk11CompatActive.load(std::memory_order_acquire) &&
        pProperties && pProperties->pNext) {
        if (!g_vk11ExtsProbed.load(std::memory_order_acquire)) {
            std::lock_guard<std::mutex> lk(g_vk11Mu);
            vk11ProbeExtensionsLocked(physicalDevice);
        }
        if (!g_vk11HasDriverProps.load(std::memory_order_acquire)) {
            // Avoid passing VkPhysicalDeviceDriverProperties to Vulkan 1.1 drivers that lack VK_KHR_driver_properties
            void* savedNext = pProperties->pNext;
            pProperties->pNext = nullptr;
            g_origVkGetPhysProps2(physicalDevice, pProperties);
            pProperties->pNext = savedNext;
            return;
        }
    }
    g_origVkGetPhysProps2(physicalDevice, pProperties);
}

static VKAPI_ATTR void VKAPI_CALL hookedVkGetPhysicalDeviceFeatures2(
        VkPhysicalDevice physicalDevice,
        VkPhysicalDeviceFeatures2* pFeatures) {
    if (!g_origVkGetPhysFeats2) return;
    if (!g_vk11CompatActive.load(std::memory_order_acquire) || !pFeatures) {
        g_origVkGetPhysFeats2(physicalDevice, pFeatures);
        return;
    }

    std::lock_guard<std::mutex> lk(g_vk11Mu);
    vk11ProbeExtensionsLocked(physicalDevice);
    const uint32_t realVer = g_vk11RealPhysVer.load(std::memory_order_acquire);

    // Save original pNext chain pointers so we restore caller's stack chain intact after querying
    struct SavedLink {
        VkBaseOutStructure* node;
        VkBaseOutStructure* origNext;
    };
    std::vector<SavedLink> saved;
    saved.reserve(8);

    void* origRootNext = pFeatures->pNext;
    VkBaseOutStructure* filteredHead = nullptr;
    VkBaseOutStructure* filteredTail = nullptr;

    auto appendFiltered = [&](VkBaseOutStructure* n) {
        n->pNext = nullptr;
        if (!filteredHead) filteredHead = n;
        else filteredTail->pNext = n;
        filteredTail = n;
    };

    for (auto* cur = reinterpret_cast<VkBaseOutStructure*>(origRootNext); cur != nullptr; ) {
        VkBaseOutStructure* next = cur->pNext;
        saved.push_back({cur, next});
        bool keep = true;
        switch (cur->sType) {
            case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_DYNAMIC_RENDERING_FEATURES:
                // Never needed (s_UseRenderPasses = 1) -> strip & force VK_FALSE on < 1.3
                reinterpret_cast<VkPhysicalDeviceDynamicRenderingFeatures*>(cur)->dynamicRendering = VK_FALSE;
                keep = false;
                break;
            case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_HOST_QUERY_RESET_FEATURES:
                if (realVer < VK_API_VERSION_1_2 && !g_vk11Caps.extHostQueryReset) {
                    reinterpret_cast<VkPhysicalDeviceHostQueryResetFeatures*>(cur)->hostQueryReset = VK_FALSE;
                    keep = false;
                }
                break;
            case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SCALAR_BLOCK_LAYOUT_FEATURES:
                if (realVer < VK_API_VERSION_1_2 && !g_vk11Caps.extScalarBlock) {
                    reinterpret_cast<VkPhysicalDeviceScalarBlockLayoutFeatures*>(cur)->scalarBlockLayout = VK_FALSE;
                    keep = false;
                }
                break;
            case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_4_FEATURES:
                if (!g_vk11Caps.extMaintenance4) {
                    reinterpret_cast<VkPhysicalDeviceMaintenance4Features*>(cur)->maintenance4 = VK_FALSE;
                    keep = false;
                }
                break;
            case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_ROBUSTNESS_FEATURES:
                if (!g_vk11Caps.extImageRobust) {
                    reinterpret_cast<VkPhysicalDeviceImageRobustnessFeatures*>(cur)->robustImageAccess = VK_FALSE;
                    keep = false;
                }
                break;
            case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_ROBUSTNESS_2_FEATURES_EXT:
                if (!g_vk11Caps.extRobustness2) {
                    auto* r2 = reinterpret_cast<VkPhysicalDeviceRobustness2FeaturesEXT*>(cur);
                    r2->robustBufferAccess2 = VK_FALSE;
                    r2->robustImageAccess2  = VK_FALSE;
                    r2->nullDescriptor      = VK_FALSE;
                    keep = false;
                }
                break;
            default:
                break;
        }
        if (keep) appendFiltered(cur);
        cur = next;
    }

    // Piggyback queries for optional shader-compat extensions if advertised by the GPU
    VkPhysicalDeviceShaderDemoteToHelperInvocationFeatures demoteFeat{};
    demoteFeat.sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_DEMOTE_TO_HELPER_INVOCATION_FEATURES;
    if (g_vk11Caps.extDemote) {
        appendFiltered(reinterpret_cast<VkBaseOutStructure*>(&demoteFeat));
    }

    VkPhysicalDeviceVulkanMemoryModelFeatures vmmFeat{};
    vmmFeat.sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_MEMORY_MODEL_FEATURES;
    if (realVer >= VK_API_VERSION_1_2 || g_vk11Caps.extVulkanMemMod) {
        appendFiltered(reinterpret_cast<VkBaseOutStructure*>(&vmmFeat));
    }

    pFeatures->pNext = filteredHead;
    g_origVkGetPhysFeats2(physicalDevice, pFeatures);

    // Restore caller's original pNext chain pointers untouched
    pFeatures->pNext = origRootNext;
    for (const auto& s : saved) {
        s.node->pNext = s.origNext;
    }

    g_vk11Caps.queriedDemote = (demoteFeat.shaderDemoteToHelperInvocation != VK_FALSE);
    g_vk11Caps.queriedVmm    = (vmmFeat.vulkanMemoryModel != VK_FALSE &&
                                vmmFeat.vulkanMemoryModelDeviceScope != VK_FALSE);
}

static VKAPI_ATTR VkResult VKAPI_CALL hookedVkCreateDevice(
        VkPhysicalDevice physicalDevice,
        const VkDeviceCreateInfo* pCreateInfo,
        const VkAllocationCallbacks* pAllocator,
        VkDevice* pDevice) {
    if (!g_origVkCreateDevice) return VK_ERROR_INITIALIZATION_FAILED;

    // Fast path for native Vulkan 1.3+ GPUs: pass through untouched, record device->physDev,
    // and unhook all Vk11 boot/shader slots (leaving only 0-per-frame device/swapchain hooks).
    if (!g_vk11CompatActive.load(std::memory_order_acquire) || !pCreateInfo) {
        VkResult res = g_origVkCreateDevice(physicalDevice, pCreateInfo, pAllocator, pDevice);
        if (res == VK_SUCCESS) {
            if (pDevice && *pDevice) {
                vkRecordDevicePhysDev(*pDevice, physicalDevice);
            }
            if (!g_vk11BootUnhooked.exchange(true, std::memory_order_acq_rel)) {
                vk11UnhookSlots(true);
            }
        }
        return res;
    }

    std::lock_guard<std::mutex> lk(g_vk11Mu);
    vk11ProbeExtensionsLocked(physicalDevice);
    const uint32_t realVer = g_vk11RealPhysVer.load(std::memory_order_acquire);

    std::vector<const char*> exts;
    exts.reserve(16);
    auto addExtUnique = [&](const char* name) {
        if (!name || !name[0]) return;
        for (const char* existing : exts) {
            if (std::strcmp(existing, name) == 0) return;
        }
        exts.push_back(name);
    };

    if (pCreateInfo->ppEnabledExtensionNames) {
        for (uint32_t i = 0; i < pCreateInfo->enabledExtensionCount; ++i) {
            addExtUnique(pCreateInfo->ppEnabledExtensionNames[i]);
        }
    }

    // Local copies of supported feature structs so we never mutate caller's stack pNext chain
    VkPhysicalDeviceHostQueryResetFeatures                 hqrFeat{};
    VkPhysicalDeviceScalarBlockLayoutFeatures              sblFeat{};
    VkPhysicalDeviceMaintenance4Features                   m4Feat{};
    VkPhysicalDeviceImageRobustnessFeatures                irFeat{};
    VkPhysicalDeviceRobustness2FeaturesEXT                 r2Feat{};
    VkPhysicalDeviceShaderDemoteToHelperInvocationFeatures demoteFeat{};
    VkPhysicalDeviceVulkanMemoryModelFeatures              vmmFeat{};

    bool hasHqr    = false;
    bool hasSbl    = false;
    bool hasM4     = false;
    bool hasIr     = false;
    bool hasR2     = false;
    bool wantExtHqr = false;
    bool wantSpv14  = false;
    bool wantDemote = false;
    bool wantVmm    = false;

    VkPhysicalDeviceHostQueryResetFeatures* callerHqrNode = nullptr;

    VkBaseOutStructure* newHead = nullptr;
    VkBaseOutStructure* newTail = nullptr;
    auto chainStruct = [&](void* s) {
        auto* n = reinterpret_cast<VkBaseOutStructure*>(s);
        n->pNext = nullptr;
        if (!newHead) newHead = n;
        else newTail->pNext = n;
        newTail = n;
    };

    for (auto* cur = reinterpret_cast<const VkBaseInStructure*>(pCreateInfo->pNext); cur != nullptr; cur = cur->pNext) {
        switch (cur->sType) {
            case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_DYNAMIC_RENDERING_FEATURES:
                // Dead code (s_UseRenderPasses = 1) -> never pass on < 1.3
                break;
            case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_HOST_QUERY_RESET_FEATURES: {
                auto* src = reinterpret_cast<const VkPhysicalDeviceHostQueryResetFeatures*>(cur);
                callerHqrNode = const_cast<VkPhysicalDeviceHostQueryResetFeatures*>(src);
                if (src->hostQueryReset && (realVer >= VK_API_VERSION_1_2 || g_vk11Caps.extHostQueryReset)) {
                    hqrFeat = *src;
                    hqrFeat.pNext = nullptr;
                    chainStruct(&hqrFeat);
                    hasHqr = true;
                    if (realVer < VK_API_VERSION_1_2) {
                        addExtUnique("VK_EXT_host_query_reset");
                        wantExtHqr = true;
                    }
                }
                break;
            }
            case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SCALAR_BLOCK_LAYOUT_FEATURES: {
                auto* src = reinterpret_cast<const VkPhysicalDeviceScalarBlockLayoutFeatures*>(cur);
                if (src->scalarBlockLayout && (realVer >= VK_API_VERSION_1_2 || g_vk11Caps.extScalarBlock)) {
                    sblFeat = *src;
                    sblFeat.pNext = nullptr;
                    chainStruct(&sblFeat);
                    hasSbl = true;
                    if (realVer < VK_API_VERSION_1_2) {
                        addExtUnique("VK_EXT_scalar_block_layout");
                    }
                }
                break;
            }
            case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_4_FEATURES: {
                auto* src = reinterpret_cast<const VkPhysicalDeviceMaintenance4Features*>(cur);
                if (src->maintenance4 && g_vk11Caps.extMaintenance4) {
                    m4Feat = *src;
                    m4Feat.pNext = nullptr;
                    chainStruct(&m4Feat);
                    hasM4 = true;
                    addExtUnique("VK_KHR_maintenance4");
                }
                break;
            }
            case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_ROBUSTNESS_FEATURES: {
                auto* src = reinterpret_cast<const VkPhysicalDeviceImageRobustnessFeatures*>(cur);
                if (src->robustImageAccess && g_vk11Caps.extImageRobust) {
                    irFeat = *src;
                    irFeat.pNext = nullptr;
                    chainStruct(&irFeat);
                    hasIr = true;
                    addExtUnique("VK_EXT_image_robustness");
                }
                break;
            }
            case VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_ROBUSTNESS_2_FEATURES_EXT: {
                auto* src = reinterpret_cast<const VkPhysicalDeviceRobustness2FeaturesEXT*>(cur);
                if (g_vk11Caps.extRobustness2 && (src->robustBufferAccess2 || src->robustImageAccess2)) {
                    r2Feat = *src;
                    r2Feat.pNext = nullptr;
                    chainStruct(&r2Feat);
                    hasR2 = true;
                    addExtUnique("VK_EXT_robustness2");
                }
                break;
            }
            default:
                break;
        }
    }

    // Enable optional shader-compatibility extensions if advertised by the Vulkan 1.1/1.2 GPU
    if (realVer < VK_API_VERSION_1_2 && g_vk11Caps.extSpirv14 && g_vk11Caps.extFloatControls) {
        addExtUnique("VK_KHR_shader_float_controls");
        addExtUnique("VK_KHR_spirv_1_4");
        wantSpv14 = true;
    }
    if (g_vk11Caps.extDemote && g_vk11Caps.queriedDemote) {
        demoteFeat.sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_DEMOTE_TO_HELPER_INVOCATION_FEATURES;
        demoteFeat.pNext = nullptr;
        demoteFeat.shaderDemoteToHelperInvocation = VK_TRUE;
        chainStruct(&demoteFeat);
        addExtUnique("VK_EXT_shader_demote_to_helper_invocation");
        wantDemote = true;
    }
    if ((realVer >= VK_API_VERSION_1_2 || g_vk11Caps.extVulkanMemMod) && g_vk11Caps.queriedVmm) {
        vmmFeat.sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_MEMORY_MODEL_FEATURES;
        vmmFeat.pNext = nullptr;
        vmmFeat.vulkanMemoryModel = VK_TRUE;
        vmmFeat.vulkanMemoryModelDeviceScope = VK_TRUE;
        chainStruct(&vmmFeat);
        if (realVer < VK_API_VERSION_1_2) {
            addExtUnique("VK_KHR_vulkan_memory_model");
        }
        wantVmm = true;
    }

    // Tier 1: Full supported feature/extension set
    VkDeviceCreateInfo modCI = *pCreateInfo;
    modCI.pNext = newHead;
    modCI.enabledExtensionCount = static_cast<uint32_t>(exts.size());
    modCI.ppEnabledExtensionNames = exts.empty() ? nullptr : exts.data();

    int tierUsed = 1;
    VkResult res = g_origVkCreateDevice(physicalDevice, &modCI, pAllocator, pDevice);

    // Tier 2: Minimal safe fallback (VK_KHR_swapchain + VK_EXT_scalar_block_layout if supported)
    if (res != VK_SUCCESS) {
        LOGI("[D4Ext-Vk11] vkCreateDevice Tier 1 failed (res=%d), retrying Tier 2...", static_cast<int>(res));
        tierUsed = 2;
        exts.clear();
        addExtUnique("VK_KHR_swapchain");
        wantExtHqr = false;
        wantSpv14  = false;
        wantDemote = false;
        wantVmm    = false;
        hasHqr = hasM4 = hasIr = hasR2 = false;
        if (callerHqrNode) callerHqrNode->hostQueryReset = VK_FALSE;

        modCI.pNext = nullptr;
        if (hasSbl) {
            sblFeat.pNext = nullptr;
            modCI.pNext = &sblFeat;
            if (realVer < VK_API_VERSION_1_2) addExtUnique("VK_EXT_scalar_block_layout");
        }
        modCI.enabledExtensionCount = static_cast<uint32_t>(exts.size());
        modCI.ppEnabledExtensionNames = exts.data();
        res = g_origVkCreateDevice(physicalDevice, &modCI, pAllocator, pDevice);
    }

    // Tier 3: Bare-minimum Vulkan 1.1 fallback (VK_KHR_swapchain only, pNext = NULL)
    if (res != VK_SUCCESS) {
        LOGI("[D4Ext-Vk11] vkCreateDevice Tier 2 failed (res=%d), retrying Tier 3 (bare Vk 1.1)...", static_cast<int>(res));
        tierUsed = 3;
        hasSbl = false;
        const char* swapExt = "VK_KHR_swapchain";
        modCI.pNext = nullptr;
        modCI.enabledExtensionCount = 1U;
        modCI.ppEnabledExtensionNames = &swapExt;
        res = g_origVkCreateDevice(physicalDevice, &modCI, pAllocator, pDevice);
    }

    if (res == VK_SUCCESS) {
        if (pDevice && *pDevice) {
            vkRecordDevicePhysDev(*pDevice, physicalDevice);
        }
        const uint32_t maxSpv = (realVer >= VK_API_VERSION_1_2)
                                    ? d4vk11::kSpvVer15
                                    : (wantSpv14 ? d4vk11::kSpvVer14 : d4vk11::kSpvVer13);
        g_vk11MaxSpvVer.store(maxSpv, std::memory_order_release);
        g_vk11FeatDemote.store(wantDemote, std::memory_order_release);
        g_vk11AllowVmm.store(wantVmm, std::memory_order_release);
        g_vk11AllowHqr.store(hasHqr, std::memory_order_release);
        g_vk11UseExtHqr.store(wantExtHqr, std::memory_order_release);

        char msg[448];
        std::snprintf(msg, sizeof(msg),
            "[D4Ext-Vk11] Active (tier=%d) GPU='%s' (0x%04x) realVk=%u.%u.%u | "
            "scalar=%d hqr=%d m4=%d imgRob=%d rob2=%d spv14=%d demote=%d vmm=%d drvProps=%d | maxSpv=1.%u",
            tierUsed,
            g_vk11GpuName[0] ? g_vk11GpuName : "?",
            g_vk11VendorId,
            VK_API_VERSION_MAJOR(realVer), VK_API_VERSION_MINOR(realVer), VK_API_VERSION_PATCH(realVer),
            hasSbl ? 1 : 0, hasHqr ? 1 : 0, hasM4 ? 1 : 0, hasIr ? 1 : 0, hasR2 ? 1 : 0,
            wantSpv14 ? 1 : 0, wantDemote ? 1 : 0, wantVmm ? 1 : 0,
            g_vk11HasDriverProps.load(std::memory_order_relaxed) ? 1 : 0,
            (maxSpv >> 8) & 0xFFU);
        vk11AppendDiagLog(msg);

        // Unhook boot-only GOT slots immediately -> 0.00% per-frame overhead during gameplay!
        // Keeps vkCreateDevice & vkCreateSwapchainKHR (0 per-frame calls), vkGetDeviceProcAddr,
        // vkCreateShaderModule (shader load), and vkGetPhysicalDeviceProperties2 only if
        // VK_KHR_driver_properties is missing.
        if (!g_vk11BootUnhooked.exchange(true, std::memory_order_acq_rel)) {
            vk11UnhookSlots(false);
        }
    }
    return res;
}

static inline bool isCliWhitespace(char c) noexcept {
    return c == ' ' || c == '\t' || c == '\r' || c == '\n';
}

// Case-insensitive exact CLI token scan for "-androidNoVSync" (zero heap allocations).
static bool hasAndroidNoVSyncToken(const char* args) noexcept {
    if (!args || !args[0]) return false;
    static constexpr char kFlag[] = "-androidnovsync";
    static constexpr size_t kFlagLen = sizeof(kFlag) - 1; // 15
    bool enabled = false;
    const char* p = args;
    while (*p) {
        while (*p && isCliWhitespace(*p)) ++p;
        if (!*p) break;
        const char* tokStart = p;
        while (*p && !isCliWhitespace(*p)) ++p;
        const size_t tokLen = static_cast<size_t>(p - tokStart);
        if (tokLen >= kFlagLen && (tokLen == kFlagLen || tokStart[kFlagLen] == '=')) {
            bool match = true;
            for (size_t i = 0; i < kFlagLen; ++i) {
                unsigned char c = static_cast<unsigned char>(tokStart[i]);
                if (c >= 'A' && c <= 'Z') c = static_cast<unsigned char>(c + ('a' - 'A'));
                if (c != static_cast<unsigned char>(kFlag[i])) {
                    match = false;
                    break;
                }
            }
            if (match) {
                if (tokLen == kFlagLen) {
                    enabled = true;
                } else {
                    const char* val = tokStart + kFlagLen + 1;
                    const size_t valLen = tokLen - (kFlagLen + 1);
                    if ((valLen == 1 && val[0] == '0') ||
                        (valLen == 5 && ::strncasecmp(val, "false", 5) == 0)) {
                        enabled = false;
                    } else {
                        enabled = true;
                    }
                }
            }
        }
    }
    return enabled;
}

static bool isAndroidNoVSyncRequested() noexcept {
    if (hasAndroidNoVSyncToken(std::getenv("GTAV_EXTRA_ARGS"))) {
        return true;
    }
    // Also honor -androidNoVSync supplied solely via commandline.txt (when Launcher
    // suppresses duplicating it into GTAV_EXTRA_ARGS).
    uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    uintptr_t paramOff = OFF_PARAM_ANDROID_NOVSYNC_VAL;
    if (base && paramOff) {
        const char* val = *reinterpret_cast<const char* const*>(base + paramOff);
        if (val != nullptr) {
            if ((val[0] == '0' && val[1] == '\0') || ::strcasecmp(val, "false") == 0) {
                return false;
            }
            return true;
        }
    }
    return false;
}

static const char* vkPresentModeName(VkPresentModeKHR mode) noexcept {
    switch (mode) {
        case VK_PRESENT_MODE_IMMEDIATE_KHR:                 return "IMMEDIATE";
        case VK_PRESENT_MODE_MAILBOX_KHR:                   return "MAILBOX";
        case VK_PRESENT_MODE_FIFO_KHR:                      return "FIFO";
        case VK_PRESENT_MODE_FIFO_RELAXED_KHR:              return "FIFO_RELAXED";
        case VK_PRESENT_MODE_SHARED_DEMAND_REFRESH_KHR:     return "SHARED_DEMAND";
        case VK_PRESENT_MODE_SHARED_CONTINUOUS_REFRESH_KHR: return "SHARED_CONTINUOUS";
        default:                                            return "OTHER";
    }
}

// Swapchain creation hook (0 per-frame overhead — runs ONLY when a swapchain is created).
// Note on custom resolution & Vulkan spec safety:
//   We intentionally NEVER spoof vkGetPhysicalDeviceSurfaceCapabilitiesKHR min/maxImageExtent
//   (violating Vulkan WSI spec crashes OEM drivers). Java (GTAVNativeActivity.surfaceCreated)
//   calls SurfaceHolder.setFixedSize(w, h) so ANativeWindow natively reports the custom extent.
//   Logging imageExtent once per swapchain creation lets logcat verify custom resolution cleanly.
static VKAPI_ATTR VkResult VKAPI_CALL hookedVkCreateSwapchainKHR(
        VkDevice device,
        const VkSwapchainCreateInfoKHR* pCreateInfo,
        const VkAllocationCallbacks* pAllocator,
        VkSwapchainKHR* pSwapchain) {
    if (!g_origVkCreateSwapchainKHR) return VK_ERROR_INITIALIZATION_FAILED;
    if (!pCreateInfo) {
        return g_origVkCreateSwapchainKHR(device, pCreateInfo, pAllocator, pSwapchain);
    }

    const uint32_t extW = pCreateInfo->imageExtent.width;
    const uint32_t extH = pCreateInfo->imageExtent.height;
    const uint32_t minImg = pCreateInfo->minImageCount;
    const VkPresentModeKHR reqMode = pCreateInfo->presentMode;
    const bool noVSync = isAndroidNoVSyncRequested();

    bool queriedModes = false;
    bool hasMailbox   = false;
    bool hasImmediate = false;
    uint32_t fetchedModes = 0;

    if (noVSync &&
        reqMode == VK_PRESENT_MODE_FIFO_KHR &&
        pCreateInfo->surface != VK_NULL_HANDLE) {
        VkPhysicalDevice physDev = vkLookupDevicePhysDev(device);
        PFN_vkGetPhysicalDeviceSurfacePresentModesKHR fnGetModes = g_origVkGetPhysSurfPresentModesKHR;
        if (!fnGetModes) {
            void* fz = dlopen("libfzvulkan.so", RTLD_NOLOAD);
            if (fz) {
                fnGetModes = reinterpret_cast<PFN_vkGetPhysicalDeviceSurfacePresentModesKHR>(
                    dlsym(fz, "vkGetPhysicalDeviceSurfacePresentModesKHR"));
            }
        }
        if (physDev != VK_NULL_HANDLE && fnGetModes != nullptr) {
            uint32_t modeCount = 0;
            VkResult pmRes = fnGetModes(physDev, pCreateInfo->surface, &modeCount, nullptr);
            if (pmRes == VK_SUCCESS && modeCount > 0) {
                static constexpr uint32_t kMaxPresentModes = 16U;
                VkPresentModeKHR modes[kMaxPresentModes];
                uint32_t fetchCount = (modeCount > kMaxPresentModes) ? kMaxPresentModes : modeCount;
                pmRes = fnGetModes(physDev, pCreateInfo->surface, &fetchCount, modes);
                if (pmRes == VK_SUCCESS || pmRes == VK_INCOMPLETE) {
                    queriedModes = true;
                    fetchedModes = fetchCount;
                    for (uint32_t i = 0; i < fetchCount; ++i) {
                        if (modes[i] == VK_PRESENT_MODE_MAILBOX_KHR)   hasMailbox   = true;
                        if (modes[i] == VK_PRESENT_MODE_IMMEDIATE_KHR) hasImmediate = true;
                    }
                    if (!hasMailbox && hasImmediate) {
                        VkSwapchainCreateInfoKHR modCI = *pCreateInfo;
                        modCI.presentMode = VK_PRESENT_MODE_IMMEDIATE_KHR;
                        VkResult res = g_origVkCreateSwapchainKHR(device, &modCI, pAllocator, pSwapchain);
                        if (res == VK_SUCCESS) {
                            LOGI("[D4Ext-Vk] vkCreateSwapchainKHR: presentMode FIFO(2)->IMMEDIATE(0) "
                                 "| extent=%ux%u minImages=%u noVSync=1 (modes=%u mailbox=0 immediate=1)",
                                 extW, extH, minImg, fetchedModes);
                            return res;
                        }
                        VkResult fbRes = g_origVkCreateSwapchainKHR(device, pCreateInfo, pAllocator, pSwapchain);
                        LOGI("[D4Ext-Vk] vkCreateSwapchainKHR: IMMEDIATE failed (res=%d), fallback FIFO(2) "
                             "| extent=%ux%u minImages=%u res=%d",
                             static_cast<int>(res), extW, extH, minImg, static_cast<int>(fbRes));
                        return fbRes;
                    }
                }
            }
        }
    }

    VkResult res = g_origVkCreateSwapchainKHR(device, pCreateInfo, pAllocator, pSwapchain);
    if (queriedModes) {
        LOGI("[D4Ext-Vk] vkCreateSwapchainKHR: presentMode=%s(%d) | extent=%ux%u minImages=%u "
             "noVSync=%d (modes=%u mailbox=%d immediate=%d) res=%d",
             vkPresentModeName(reqMode), static_cast<int>(reqMode),
             extW, extH, minImg, noVSync ? 1 : 0,
             fetchedModes, hasMailbox ? 1 : 0, hasImmediate ? 1 : 0,
             static_cast<int>(res));
    } else {
        LOGI("[D4Ext-Vk] vkCreateSwapchainKHR: presentMode=%s(%d) | extent=%ux%u minImages=%u "
             "noVSync=%d res=%d",
             vkPresentModeName(reqMode), static_cast<int>(reqMode),
             extW, extH, minImg, noVSync ? 1 : 0,
             static_cast<int>(res));
    }
    return res;
}

static VKAPI_ATTR PFN_vkVoidFunction VKAPI_CALL hookedVkGetDeviceProcAddr(
        VkDevice device,
        const char* pName) {
    if (!g_origVkGetDevProcAddr) return nullptr;
    if (pName) {
        if (g_origVkCreateSwapchainKHR && std::strcmp(pName, "vkCreateSwapchainKHR") == 0) {
            if (g_origVkGetDevProcAddr(device, pName) != nullptr) {
                return reinterpret_cast<PFN_vkVoidFunction>(&hookedVkCreateSwapchainKHR);
            }
        }
        if (g_vk11CompatActive.load(std::memory_order_acquire) &&
            std::strcmp(pName, "vkResetQueryPool") == 0) {
            if (!g_vk11AllowHqr.load(std::memory_order_acquire)) {
                return nullptr;
            }
            if (g_vk11UseExtHqr.load(std::memory_order_acquire)) {
                PFN_vkVoidFunction extFn = g_origVkGetDevProcAddr(device, "vkResetQueryPoolEXT");
                if (extFn) return extFn;
            }
        }
    }
    return g_origVkGetDevProcAddr(device, pName);
}

static VKAPI_ATTR VkResult VKAPI_CALL hookedVkCreateShaderModule(
        VkDevice device,
        const VkShaderModuleCreateInfo* pCreateInfo,
        const VkAllocationCallbacks* pAllocator,
        VkShaderModule* pShaderModule) {
    if (!g_origVkCreateShaderModule) return VK_ERROR_INITIALIZATION_FAILED;

    if (!g_vk11CompatActive.load(std::memory_order_acquire) ||
        !pCreateInfo || !pCreateInfo->pCode || pCreateInfo->codeSize < 20U) {
        return g_origVkCreateShaderModule(device, pCreateInfo, pAllocator, pShaderModule);
    }

    d4vk11::SpirvDowngradeOptions opts{};
    opts.maxSpvVersion     = g_vk11MaxSpvVer.load(std::memory_order_acquire);
    opts.allowDemoteExt    = g_vk11FeatDemote.load(std::memory_order_acquire);
    opts.allowVulkanMemMod = g_vk11AllowVmm.load(std::memory_order_acquire);

    d4vk11::SpirvDowngradeResult dr{};
    const size_t wordCount = pCreateInfo->codeSize / 4U;

    // Fast-path zero-alloc / zero-lock / zero-hash bypass for clean SPIR-V shaders (90%+ on Mali/Adreno Vk1.1):
    // skips full-bytecode double hashing, mutex lock, and cache eviction when no downgrade trigger exists!
    if (!d4vk11::probeSpirvMayNeedDowngrade(pCreateInfo->pCode, wordCount, opts, &dr)) {
        VkResult res = g_origVkCreateShaderModule(device, pCreateInfo, pAllocator, pShaderModule);
        g_vk11ShadersPassed.fetch_add(1, std::memory_order_relaxed);
        if (!g_vk11FirstShaderLogged.exchange(true, std::memory_order_acq_rel)) {
            char smsg[320];
            std::snprintf(smsg, sizeof(smsg),
                "[D4Ext-Vk11] First shader: spv 1.%u -> 1.%u (mod=0 res=%d entryStrip=0 term=0 demote=0 vmm=0 deco=0)",
                (dr.origVersion >> 8) & 0xFFU,
                (dr.finalVersion >> 8) & 0xFFU,
                static_cast<int>(res));
            vk11AppendDiagLog(smsg);
        } else if (res != VK_SUCCESS) {
            LOGE("[D4Ext-Vk11] vkCreateShaderModule failed (res=%d spv=1.%u->1.%u mod=0 words=%zu)",
                 static_cast<int>(res),
                 (dr.origVersion >> 8) & 0xFFU, (dr.finalVersion >> 8) & 0xFFU, wordCount);
        }
        return res;
    }

    // 128-slot (64 buckets x 2-way) O(1) cache storing intrusive refcounted blobs -> ZERO memcpy on hit,
    // ZERO virtual vtable / libc++ __shared_ptr_emplace dynamic export!
    struct ShaderBlob {
        std::atomic<uint32_t> refs{1U};
        std::vector<uint32_t> words;
        explicit ShaderBlob(std::vector<uint32_t>&& w) noexcept : words(std::move(w)) {}
    };
    struct ShaderBlobRef {
        ShaderBlob* ptr = nullptr;
        ShaderBlobRef() noexcept = default;
        explicit ShaderBlobRef(ShaderBlob* p) noexcept : ptr(p) {}
        ShaderBlobRef(const ShaderBlobRef& o) noexcept : ptr(o.ptr) {
            if (ptr) ptr->refs.fetch_add(1U, std::memory_order_relaxed);
        }
        ShaderBlobRef(ShaderBlobRef&& o) noexcept : ptr(o.ptr) { o.ptr = nullptr; }
        ShaderBlobRef& operator=(const ShaderBlobRef& o) noexcept {
            if (this != &o) {
                if (o.ptr) o.ptr->refs.fetch_add(1U, std::memory_order_relaxed);
                reset();
                ptr = o.ptr;
            }
            return *this;
        }
        ShaderBlobRef& operator=(ShaderBlobRef&& o) noexcept {
            if (this != &o) {
                reset();
                ptr = o.ptr;
                o.ptr = nullptr;
            }
            return *this;
        }
        ~ShaderBlobRef() { reset(); }
        void reset() noexcept {
            if (ptr && ptr->refs.fetch_sub(1U, std::memory_order_acq_rel) == 1U) {
                delete ptr;
            }
            ptr = nullptr;
        }
        explicit operator bool() const noexcept { return ptr != nullptr; }
    };
    struct ShaderPatchCacheEntry {
        uint64_t h1 = 0, h2 = 0;
        size_t words = 0;
        uint32_t optKey = 0;
        bool valid = false;
        bool modified = false;
        d4vk11::SpirvDowngradeResult dr{};
        ShaderBlobRef patched;
    };
    static constexpr size_t kShaderBuckets = 64;
    static constexpr size_t kShaderWays    = 2;
    static constexpr size_t kShaderCacheMaxWords = 64U * 1024U; // cache <= 256 KB rewritten modules
    static std::mutex s_shaderCacheMu;
    static ShaderPatchCacheEntry s_shaderCache[kShaderBuckets][kShaderWays];
    static uint8_t s_shaderBucketFlip[kShaderBuckets] = {};

    uint64_t h1 = 1469598103934665603ULL, h2 = 0x9E3779B97F4A7C15ULL;
    {
        const uint32_t* w = pCreateInfo->pCode;
        for (size_t i = 0; i < wordCount; ++i) {
            h1 = (h1 ^ w[i]) * 1099511628211ULL;
            h2 = (h2 + w[i]) * 0xFF51AFD7ED558CCDULL;
            h2 ^= h2 >> 29;
        }
    }
    const uint32_t optKey = opts.maxSpvVersion ^ (opts.allowDemoteExt ? 0x80000001U : 0U) ^
                            (opts.allowVulkanMemMod ? 0x40000002U : 0U);
    const size_t bucket = static_cast<size_t>((h1 ^ (h2 >> 17)) & (kShaderBuckets - 1U));

    bool modified = false;
    bool cacheHit = false;
    ShaderBlobRef cachedPatched;
    {
        std::lock_guard<std::mutex> lk(s_shaderCacheMu);
        for (size_t w = 0; w < kShaderWays; ++w) {
            const ShaderPatchCacheEntry& e = s_shaderCache[bucket][w];
            if (e.valid && e.h1 == h1 && e.h2 == h2 && e.words == wordCount && e.optKey == optKey) {
                modified = e.modified;
                dr = e.dr;
                if (modified) cachedPatched = e.patched; // O(1) atomic refcount bump, 0 vector copy!
                cacheHit = true;
                break;
            }
        }
    }
    if (!cacheHit) {
        std::vector<uint32_t> tmpPatched;
        modified = d4vk11::downgradeSpirvForVulkan11(pCreateInfo->pCode, wordCount, opts, tmpPatched, &dr);
        if (modified && !tmpPatched.empty()) {
            cachedPatched = ShaderBlobRef(new ShaderBlob(std::move(tmpPatched)));
        }
        if (!modified || (cachedPatched && cachedPatched.ptr->words.size() <= kShaderCacheMaxWords)) {
            ShaderBlobRef evicted;
            {
                std::lock_guard<std::mutex> lk(s_shaderCacheMu);
                size_t way = s_shaderBucketFlip[bucket] & 1U;
                s_shaderBucketFlip[bucket] ^= 1U;
                ShaderPatchCacheEntry& e = s_shaderCache[bucket][way];
                evicted = std::move(e.patched); // destroy evicted blob outside lock
                e.h1 = h1; e.h2 = h2; e.words = wordCount; e.optKey = optKey;
                e.valid = true; e.modified = modified; e.dr = dr;
                e.patched = modified ? cachedPatched : ShaderBlobRef();
            }
        }
    }

    VkResult res = VK_SUCCESS;
    if (modified && cachedPatched && !cachedPatched.ptr->words.empty()) {
        VkShaderModuleCreateInfo modCI = *pCreateInfo;
        modCI.codeSize = cachedPatched.ptr->words.size() * sizeof(uint32_t);
        modCI.pCode    = cachedPatched.ptr->words.data();
        res = g_origVkCreateShaderModule(device, &modCI, pAllocator, pShaderModule);
        g_vk11ShadersRewritten.fetch_add(1, std::memory_order_relaxed);
    } else {
        res = g_origVkCreateShaderModule(device, pCreateInfo, pAllocator, pShaderModule);
        g_vk11ShadersPassed.fetch_add(1, std::memory_order_relaxed);
    }

    if (!g_vk11FirstShaderLogged.exchange(true, std::memory_order_acq_rel)) {
        char smsg[320];
        std::snprintf(smsg, sizeof(smsg),
            "[D4Ext-Vk11] First shader: spv 1.%u -> 1.%u (mod=%d res=%d entryStrip=%u term=%u demote=%u vmm=%u deco=%u)",
            (dr.origVersion >> 8) & 0xFFU,
            (dr.finalVersion >> 8) & 0xFFU,
            modified ? 1 : 0, static_cast<int>(res),
            dr.strippedEntryVars, dr.rewrittenTerminates, dr.rewrittenDemotes,
            dr.downgradedMemMod, dr.strippedDecos);
        vk11AppendDiagLog(smsg);
    } else if (res != VK_SUCCESS) {
        LOGE("[D4Ext-Vk11] vkCreateShaderModule failed (res=%d spv=1.%u->1.%u mod=%d words=%zu)",
             static_cast<int>(res),
             (dr.origVersion >> 8) & 0xFFU, (dr.finalVersion >> 8) & 0xFFU,
             modified ? 1 : 0, wordCount);
    }
    return res;
}

static bool installVulkan11CompatLocked(uintptr_t base) {
    if (!base) return false;
    if (g_vk11Hooked.load(std::memory_order_acquire)) return true;

    auto readOrig = [](uintptr_t slotAddr, const void* ourFn) -> uintptr_t {
        uintptr_t cur = *reinterpret_cast<const uintptr_t*>(slotAddr);
        if (!cur || cur == reinterpret_cast<uintptr_t>(ourFn)) return 0;
        return cur;
    };

    uintptr_t cInst   = readOrig(base + OFF_GOT_VK_CREATE_INSTANCE,      reinterpret_cast<const void*>(&hookedVkCreateInstance));
    uintptr_t cProps  = readOrig(base + OFF_GOT_VK_GET_PHYS_PROPS,       reinterpret_cast<const void*>(&hookedVkGetPhysicalDeviceProperties));
    uintptr_t cProps2 = readOrig(base + OFF_GOT_VK_GET_PHYS_PROPS2,      reinterpret_cast<const void*>(&hookedVkGetPhysicalDeviceProperties2));
    uintptr_t cFeats2 = readOrig(base + OFF_GOT_VK_GET_PHYS_FEATS2,      reinterpret_cast<const void*>(&hookedVkGetPhysicalDeviceFeatures2));
    uintptr_t cEnumEx = *reinterpret_cast<const uintptr_t*>(base + OFF_GOT_VK_ENUM_DEV_EXTS);
    uintptr_t cDev    = readOrig(base + OFF_GOT_VK_CREATE_DEVICE,        reinterpret_cast<const void*>(&hookedVkCreateDevice));
    uintptr_t cProc   = readOrig(base + OFF_GOT_VK_GET_DEV_PROC_ADDR,    reinterpret_cast<const void*>(&hookedVkGetDeviceProcAddr));
    uintptr_t cShader = readOrig(base + OFF_GOT_VK_CREATE_SHADER_MODULE, reinterpret_cast<const void*>(&hookedVkCreateShaderModule));
    uintptr_t cSwap   = readOrig(base + OFF_GOT_VK_CREATE_SWAPCHAIN,     reinterpret_cast<const void*>(&hookedVkCreateSwapchainKHR));
    uintptr_t cPModes = *reinterpret_cast<const uintptr_t*>(base + OFF_GOT_VK_GET_PHYS_SURF_PRESENT_MODES);

    if (!cInst || !cProps || !cFeats2 || !cEnumEx || !cDev) {
        LOGE("[D4Ext-Vk11] Missing Vulkan GOT slot(s), skipping compat hook");
        return false;
    }

    if (!g_origVkCreateInstance)     g_origVkCreateInstance     = reinterpret_cast<PFN_vkCreateInstance>(cInst);
    if (!g_origVkGetPhysProps)       g_origVkGetPhysProps       = reinterpret_cast<PFN_vkGetPhysicalDeviceProperties>(cProps);
    if (!g_origVkGetPhysProps2 && cProps2) g_origVkGetPhysProps2 = reinterpret_cast<PFN_vkGetPhysicalDeviceProperties2>(cProps2);
    if (!g_origVkGetPhysFeats2)      g_origVkGetPhysFeats2      = reinterpret_cast<PFN_vkGetPhysicalDeviceFeatures2>(cFeats2);
    if (!g_origVkEnumDevExts)        g_origVkEnumDevExts        = reinterpret_cast<PFN_vkEnumerateDeviceExtensionProperties>(cEnumEx);
    if (!g_origVkCreateDevice)       g_origVkCreateDevice       = reinterpret_cast<PFN_vkCreateDevice>(cDev);
    if (!g_origVkGetDevProcAddr && cProc) g_origVkGetDevProcAddr = reinterpret_cast<PFN_vkGetDeviceProcAddr>(cProc);
    if (!g_origVkCreateShaderModule && cShader) g_origVkCreateShaderModule = reinterpret_cast<PFN_vkCreateShaderModule>(cShader);
    if (!g_origVkCreateSwapchainKHR && cSwap) g_origVkCreateSwapchainKHR = reinterpret_cast<PFN_vkCreateSwapchainKHR>(cSwap);
    if (!g_origVkGetPhysSurfPresentModesKHR && cPModes) {
        g_origVkGetPhysSurfPresentModesKHR = reinterpret_cast<PFN_vkGetPhysicalDeviceSurfacePresentModesKHR>(cPModes);
    }
    std::atomic_thread_fence(std::memory_order_release);

    int ok = 0;
    if (patchRelroSlot(base + OFF_GOT_VK_CREATE_INSTANCE,      reinterpret_cast<uintptr_t>(&hookedVkCreateInstance), nullptr)) ++ok;
    if (patchRelroSlot(base + OFF_GOT_VK_GET_PHYS_PROPS,       reinterpret_cast<uintptr_t>(&hookedVkGetPhysicalDeviceProperties), nullptr)) ++ok;
    if (g_origVkGetPhysProps2 &&
        patchRelroSlot(base + OFF_GOT_VK_GET_PHYS_PROPS2,      reinterpret_cast<uintptr_t>(&hookedVkGetPhysicalDeviceProperties2), nullptr)) ++ok;
    if (patchRelroSlot(base + OFF_GOT_VK_GET_PHYS_FEATS2,      reinterpret_cast<uintptr_t>(&hookedVkGetPhysicalDeviceFeatures2), nullptr)) ++ok;
    if (patchRelroSlot(base + OFF_GOT_VK_CREATE_DEVICE,        reinterpret_cast<uintptr_t>(&hookedVkCreateDevice), nullptr)) ++ok;
    if (g_origVkGetDevProcAddr &&
        patchRelroSlot(base + OFF_GOT_VK_GET_DEV_PROC_ADDR,    reinterpret_cast<uintptr_t>(&hookedVkGetDeviceProcAddr), nullptr)) ++ok;
    if (g_origVkCreateShaderModule &&
        patchRelroSlot(base + OFF_GOT_VK_CREATE_SHADER_MODULE, reinterpret_cast<uintptr_t>(&hookedVkCreateShaderModule), nullptr)) ++ok;
    if (g_origVkCreateSwapchainKHR &&
        patchRelroSlot(base + OFF_GOT_VK_CREATE_SWAPCHAIN,     reinterpret_cast<uintptr_t>(&hookedVkCreateSwapchainKHR), nullptr)) ++ok;

    if (ok >= 5) {
        g_vk11Hooked.store(true, std::memory_order_release);
        LOGI("[D4Ext-Vk11] Vulkan compat & swapchain hooks armed (%d/8 slots, base=0x%lx)",
             ok, static_cast<unsigned long>(base));
        return true;
    }
    return false;
}

static bool installNitroPtfxColourHookLocked(uintptr_t base) {
    if (!base) return false;
    if (g_nitroPtfxHooked.load(std::memory_order_acquire)) return true;
    uintptr_t cur = *reinterpret_cast<const uintptr_t*>(base + OFF_VTABLE_PTXU_COLOUR_UPDATE);
    if (!cur || cur == reinterpret_cast<uintptr_t>(&hookedPtxuColourUpdatePoint)) {
        return g_nitroPtfxHooked.load(std::memory_order_acquire);
    }
    if (cur != (base + OFF_ORIG_PTXU_COLOUR_UPDATE)) {
        LOGE("NitroPtfxHook skipped: ptxu_Colour mismatch (cur=0x%lx expected=0x%lx)",
             static_cast<unsigned long>(cur),
             static_cast<unsigned long>(base + OFF_ORIG_PTXU_COLOUR_UPDATE));
        return false;
    }
    g_origPtxuColourUpdate = reinterpret_cast<PtxuColourUpdateFn>(cur);
    std::atomic_thread_fence(std::memory_order_release);
    if (patchRelroSlot(base + OFF_VTABLE_PTXU_COLOUR_UPDATE,
                       reinterpret_cast<uintptr_t>(&hookedPtxuColourUpdatePoint), nullptr)) {
        g_nitroPtfxHooked.store(true, std::memory_order_release);
        return true;
    }
    return false;
}

static bool installNitroPtfxLightHookLocked(uintptr_t base) {
    if (!base) return false;
    if (g_nitroLightHooked.load(std::memory_order_acquire)) return true;
    if (OFF_VTABLE_PTFX_REGISTER_LIGHT == 0 || OFF_ORIG_PTFX_REGISTER_LIGHT == 0) return false;
    uintptr_t cur = *reinterpret_cast<const uintptr_t*>(base + OFF_VTABLE_PTFX_REGISTER_LIGHT);
    if (!cur || cur == reinterpret_cast<uintptr_t>(&hookedPtfxRegisterLight)) {
        return g_nitroLightHooked.load(std::memory_order_acquire);
    }
    if (cur != (base + OFF_ORIG_PTFX_REGISTER_LIGHT)) {
        LOGE("NitroLightHook skipped: RegisterLight mismatch (cur=0x%lx expected=0x%lx)",
             static_cast<unsigned long>(cur),
             static_cast<unsigned long>(base + OFF_ORIG_PTFX_REGISTER_LIGHT));
        return false;
    }
    g_origPtfxRegisterLight = reinterpret_cast<PtfxRegisterLightFn>(cur);
    std::atomic_thread_fence(std::memory_order_release);
    if (patchRelroSlot(base + OFF_VTABLE_PTFX_REGISTER_LIGHT,
                       reinterpret_cast<uintptr_t>(&hookedPtfxRegisterLight), nullptr)) {
        g_nitroLightHooked.store(true, std::memory_order_release);
        return true;
    }
    return false;
}

static void installTouchHooksLocked(uintptr_t base) {
    if (!base || g_touchHooked.load(std::memory_order_acquire)) return;
    if (!g_fnInputGetSource) {
        g_fnInputGetSource = reinterpret_cast<InputGetSourceFn>(dlsym(RTLD_DEFAULT, "AInputEvent_getSource"));
    }
    uintptr_t curX  = *reinterpret_cast<const uintptr_t*>(base + OFF_GOT_MOTION_GET_X);
    uintptr_t curY  = *reinterpret_cast<const uintptr_t*>(base + OFF_GOT_MOTION_GET_Y);
    uintptr_t curHX = *reinterpret_cast<const uintptr_t*>(base + OFF_GOT_MOTION_HIST_X);
    uintptr_t curHY = *reinterpret_cast<const uintptr_t*>(base + OFF_GOT_MOTION_HIST_Y);
    if (curX  && curX  != reinterpret_cast<uintptr_t>(&hookedMotionGetX))  g_origMotionGetX  = reinterpret_cast<MotionGetXYFn>(curX);
    if (curY  && curY  != reinterpret_cast<uintptr_t>(&hookedMotionGetY))  g_origMotionGetY  = reinterpret_cast<MotionGetXYFn>(curY);
    if (curHX && curHX != reinterpret_cast<uintptr_t>(&hookedMotionHistX)) g_origMotionHistX = reinterpret_cast<MotionGetHistXYFn>(curHX);
    if (curHY && curHY != reinterpret_cast<uintptr_t>(&hookedMotionHistY)) g_origMotionHistY = reinterpret_cast<MotionGetHistXYFn>(curHY);
    std::atomic_thread_fence(std::memory_order_release);

    bool ok = true;
    ok &= patchRelroSlot(base + OFF_GOT_MOTION_GET_X,  reinterpret_cast<uintptr_t>(&hookedMotionGetX),  nullptr);
    ok &= patchRelroSlot(base + OFF_GOT_MOTION_GET_Y,  reinterpret_cast<uintptr_t>(&hookedMotionGetY),  nullptr);
    ok &= patchRelroSlot(base + OFF_GOT_MOTION_HIST_X, reinterpret_cast<uintptr_t>(&hookedMotionHistX), nullptr);
    ok &= patchRelroSlot(base + OFF_GOT_MOTION_HIST_Y, reinterpret_cast<uintptr_t>(&hookedMotionHistY), nullptr);
    if (ok) {
        g_touchHooked.store(true, std::memory_order_release);
    }
}

static void installTouchWinHooksLocked(uintptr_t base) {
    if (!base || g_touchWinHooked.load(std::memory_order_acquire)) return;
    if (OFF_GOT_WIN_GET_WIDTH == 0 || OFF_GOT_WIN_GET_HEIGHT == 0) return;
    uintptr_t curW = *reinterpret_cast<const uintptr_t*>(base + OFF_GOT_WIN_GET_WIDTH);
    uintptr_t curH = *reinterpret_cast<const uintptr_t*>(base + OFF_GOT_WIN_GET_HEIGHT);
    if (curW && curW != reinterpret_cast<uintptr_t>(&hookedWinGetWidth))  g_origWinGetWidth  = reinterpret_cast<WinGetDimFn>(curW);
    if (curH && curH != reinterpret_cast<uintptr_t>(&hookedWinGetHeight)) g_origWinGetHeight = reinterpret_cast<WinGetDimFn>(curH);
    std::atomic_thread_fence(std::memory_order_release);

    bool ok = true;
    ok &= patchRelroSlot(base + OFF_GOT_WIN_GET_WIDTH,  reinterpret_cast<uintptr_t>(&hookedWinGetWidth),  nullptr);
    ok &= patchRelroSlot(base + OFF_GOT_WIN_GET_HEIGHT, reinterpret_cast<uintptr_t>(&hookedWinGetHeight), nullptr);
    if (ok) {
        g_touchWinHooked.store(true, std::memory_order_release);
    }
}

static void applyTouchWinSizeLocked(uintptr_t base, int32_t w, int32_t h) {
    if (!base || w < 320 || h < 180 || w > 8192 || h > 8192) return;
    if (OFF_TOUCH_WIN_W == 0 || OFF_TOUCH_WIN_H == 0) return;
    auto* pw = reinterpret_cast<int32_t*>(base + OFF_TOUCH_WIN_W);
    auto* ph = reinterpret_cast<int32_t*>(base + OFF_TOUCH_WIN_H);
    int32_t curW = __atomic_load_n(pw, __ATOMIC_RELAXED);
    int32_t curH = __atomic_load_n(ph, __ATOMIC_RELAXED);
    if (curW > 0 && curH > 0 && (curW != w || curH != h)) {
        __atomic_store_n(pw, w, __ATOMIC_RELAXED);
        __atomic_store_n(ph, h, __ATOMIC_RELAXED);
    }
}

static void installGamepadHooksLocked(uintptr_t base) {
    if (!base || g_gamepadHooked.load(std::memory_order_acquire)) return;
    if (!g_fnInputGetSource)  g_fnInputGetSource  = reinterpret_cast<InputGetSourceFn>(dlsym(RTLD_DEFAULT, "AInputEvent_getSource"));
    if (!g_fnInputGetType)    g_fnInputGetType    = reinterpret_cast<InputGetTypeFn>(dlsym(RTLD_DEFAULT, "AInputEvent_getType"));
    if (!g_fnFinishEvent)     g_fnFinishEvent     = reinterpret_cast<InputFinishEventFn>(dlsym(RTLD_DEFAULT, "AInputQueue_finishEvent"));
    if (!g_fnKeyGetAction)    g_fnKeyGetAction    = reinterpret_cast<KeyGetIntFn>(dlsym(RTLD_DEFAULT, "AKeyEvent_getAction"));
    if (!g_fnKeyGetKeyCode)   g_fnKeyGetKeyCode   = reinterpret_cast<KeyGetIntFn>(dlsym(RTLD_DEFAULT, "AKeyEvent_getKeyCode"));
    if (!g_fnKeyGetRepeat)    g_fnKeyGetRepeat    = reinterpret_cast<KeyGetIntFn>(dlsym(RTLD_DEFAULT, "AKeyEvent_getRepeatCount"));
    if (!g_fnMotionGetAction) g_fnMotionGetAction = reinterpret_cast<MotionGetActionFn>(dlsym(RTLD_DEFAULT, "AMotionEvent_getAction"));

    uintptr_t curGetEv = *reinterpret_cast<const uintptr_t*>(base + OFF_GOT_INPUT_GET_EVENT);
    uintptr_t curAxis  = *reinterpret_cast<const uintptr_t*>(base + OFF_GOT_MOTION_GET_AXIS);
    if (curGetEv && curGetEv != reinterpret_cast<uintptr_t>(&hookedInputGetEvent)) {
        g_origInputGetEvent = reinterpret_cast<InputGetEventFn>(curGetEv);
    }
    if (curAxis && curAxis != reinterpret_cast<uintptr_t>(&hookedMotionGetAxis)) {
        g_origMotionGetAxis = reinterpret_cast<MotionGetAxisFn>(curAxis);
    }
    std::atomic_thread_fence(std::memory_order_release);

    bool ok = true;
    ok &= patchRelroSlot(base + OFF_GOT_INPUT_GET_EVENT, reinterpret_cast<uintptr_t>(&hookedInputGetEvent), nullptr);
    ok &= patchRelroSlot(base + OFF_GOT_MOTION_GET_AXIS, reinterpret_cast<uintptr_t>(&hookedMotionGetAxis), nullptr);
    if (ok) {
        g_gamepadHooked.store(true, std::memory_order_release);
        ensureGamepadThreadLocked();
    }
}

static void loadInitialCustomRatio() {
    char p[256];
    std::snprintf(p, sizeof(p), "/data/user/0/%s/files/d4t_custom_ratio.txt", getAppPackageName());
    int fd = static_cast<int>(syscall(SYS_openat, AT_FDCWD, p, O_RDONLY, 0));
    if (fd < 0) return;
    char buf[64] = {0};
    ssize_t n = read(fd, buf, sizeof(buf) - 1);
    close(fd);
    if (n <= 0) return;
    float r = std::strtof(buf, nullptr);
    if (r >= 0.5f && r <= 4.5f) {
        g_st.aspectRatio.store(r, std::memory_order_release);
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        if (base) applyAspectRatioFast(base, r);
    }
}

static void loadInitialLowMemoryMode() {
    char p[256];
    std::snprintf(p, sizeof(p), "/data/user/0/%s/files/d4t_low_mem.txt", getAppPackageName());
    int fd = static_cast<int>(syscall(SYS_openat, AT_FDCWD, p, O_RDONLY, 0));
    if (fd < 0) return;
    char buf[16] = {0};
    ssize_t n = read(fd, buf, sizeof(buf) - 1);
    close(fd);
    if (n > 0) {
        int modeVal = 0;
        if (buf[0] == '2') modeVal = LowMemoryEngine::MODE_AGGRESSIVE;
        else if (buf[0] == '1') modeVal = LowMemoryEngine::MODE_BALANCED;
        if (modeVal > 0) {
            g_lowMem.setMode(modeVal);
            refreshContinuousFlag();
            LOGI("Low Memory Mode active in native engine (mode=%d)", modeVal);
        }
    }
}

static int initEngine() {
    pthread_mutex_lock(&g_initMutex);
    if (g_hooked.load(std::memory_order_acquire)) {
        uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
        if (base && (g_touchOffX.load(std::memory_order_relaxed) != 0.0f ||
                     g_touchOffY.load(std::memory_order_relaxed) != 0.0f)) {
            installTouchHooksLocked(base);
        }
        int32_t tw = g_touchWinW.load(std::memory_order_acquire);
        int32_t th = g_touchWinH.load(std::memory_order_acquire);
        if (base && tw >= 320 && th >= 180) {
            installTouchWinHooksLocked(base);
            applyTouchWinSizeLocked(base, tw, th);
        }
        pthread_mutex_unlock(&g_initMutex);
        return 0;
    }
    uintptr_t base = ensureGtavBaseLocked();
    if (!base) {
        pthread_mutex_unlock(&g_initMutex);
        return 1;
    }

    uintptr_t curUpd = *reinterpret_cast<const uintptr_t*>(base + OFF_GTATHREAD_VTABLE4);
    if (curUpd && curUpd != reinterpret_cast<uintptr_t>(&hookedGtaThreadUpdate)) {
        g_origUpdate = reinterpret_cast<GtaThreadUpdateFn>(curUpd);
        std::atomic_thread_fence(std::memory_order_release);
    }
    // Initialise shared HUD/ratio/low-mem state BEFORE the game thread can enter hookedGtaThreadUpdate
    loadInitialCustomRatio();
    loadInitialLowMemoryMode();
    if (D4NitroHudShm* shm = ensureNitroHudShm()) {
        g_st.nitroLastToggleSeq = shm->nitroToggleSeq + g_gpCfg.nitroToggleSeq.load(std::memory_order_acquire);
        g_st.nitroToggleLatched = false;
        uint32_t wt = shm->wantTelemetry;
        if (wt != 0) {
            g_st.speedoHudOn = ((wt & 1U) != 0);
            g_st.nitroOn = ((wt & 2U) != 0);
            uint32_t cfg = shm->nitroConfig;
            g_st.nitroLevel = std::min(4, static_cast<int>(cfg & 7U));
            g_st.nitroColorIdx = std::min(8, static_cast<int>((cfg >> 3) & 0xFU));
            g_st.nitroCtrlMode = ((cfg >> 8) & 1U) ? 1 : 0;
            g_nitroFxColorRgb.store(kNitroColorsRgb[g_st.nitroColorIdx], std::memory_order_release);
            g_gpCfg.nitroMask.store(shm->nitroGpMask, std::memory_order_relaxed);
            refreshContinuousFlag();
        }
    }
    if (!patchRelroSlot(base + OFF_GTATHREAD_VTABLE4, reinterpret_cast<uintptr_t>(&hookedGtaThreadUpdate), nullptr)) {
        LOGE("mprotect RW failed for vtable[4]");
        pthread_mutex_unlock(&g_initMutex);
        return -5;
    }

    if (g_touchOffX.load(std::memory_order_relaxed) != 0.0f ||
        g_touchOffY.load(std::memory_order_relaxed) != 0.0f) {
        installTouchHooksLocked(base);
    }
    {
        int32_t tw = g_touchWinW.load(std::memory_order_acquire);
        int32_t th = g_touchWinH.load(std::memory_order_acquire);
        if (tw >= 320 && th >= 180) {
            installTouchWinHooksLocked(base);
            applyTouchWinSizeLocked(base, tw, th);
        }
    }
    if (g_modsHooked.load(std::memory_order_acquire)) {
        // Re-assert libc GOT slots once in case libopeniv.so overwrote them during startup
        patchModsGotHooksLocked(base);
    }
    installShaderSpuGuardLocked(base);
    installNitroPtfxColourHookLocked(base);
    installNitroPtfxLightHookLocked(base);
    installGamepadHooksLocked(base);
    if (OFF_VTABLE_LIGHTS_BUILD_DRAW != 0 && !g_snowHooked.load(std::memory_order_acquire)) {
        uintptr_t curBdl = *reinterpret_cast<const uintptr_t*>(base + OFF_VTABLE_LIGHTS_BUILD_DRAW);
        if (curBdl && curBdl != reinterpret_cast<uintptr_t>(&hookedLightsBuildDrawList)) {
            g_origLightsBuildDrawList = reinterpret_cast<LightsBuildDrawListFn>(curBdl);
            std::atomic_thread_fence(std::memory_order_release);
        }
        if (g_origLightsBuildDrawList &&
            patchRelroSlot(base + OFF_VTABLE_LIGHTS_BUILD_DRAW,
                           reinterpret_cast<uintptr_t>(&hookedLightsBuildDrawList), nullptr)) {
            g_snowHooked.store(true, std::memory_order_release);
        }
    }
    g_hooked.store(true, std::memory_order_release);
    LOGI("D4Ext v2.6 dual-profile native engine initialized (base=0x%lx)", static_cast<unsigned long>(base));
    pthread_mutex_unlock(&g_initMutex);
    return 0;
}

} // namespace

extern "C" {

JNIEXPORT jint JNICALL JNI_OnLoad(JavaVM* vm, void*) {
    g_jvm = vm;
    JNIEnv* env = nullptr;
    if (vm && vm->GetEnv(reinterpret_cast<void**>(&env), JNI_VERSION_1_6) == JNI_OK && env) {
        jclass cls = env->FindClass("com/d4trainer/plus/D4ExtBridge");
        if (cls) {
            g_bridgeClass = reinterpret_cast<jclass>(env->NewGlobalRef(cls));
            g_midOnGamepadEvent = env->GetStaticMethodID(cls, "onNativeGamepadEvent", "(II)V");
            env->DeleteLocalRef(cls);
        }
        if (env->ExceptionCheck()) env->ExceptionClear();
    }
    return JNI_VERSION_1_6;
}

JNIEXPORT jboolean JNICALL
Java_com_d4trainer_plus_D4ExtBridge_nativeInstallModsRedirect(JNIEnv* env, jclass,
        jstring jGameDir, jobjectArray jModsDirs, jstring jInternalFilesDir, jstring jExtFilesDir) {
    if (!env || !jGameDir || !jModsDirs) return JNI_FALSE;
    const char* gd = env->GetStringUTFChars(jGameDir, nullptr);
    const char* inf = jInternalFilesDir ? env->GetStringUTFChars(jInternalFilesDir, nullptr) : nullptr;
    const char* ef = jExtFilesDir ? env->GetStringUTFChars(jExtFilesDir, nullptr) : nullptr;
    std::vector<std::string> modsVec;
    jsize count = env->GetArrayLength(jModsDirs);
    for (jsize i = 0; i < count && modsVec.size() < MAX_MODS_DIRS; ++i) {
        auto jstr = reinterpret_cast<jstring>(env->GetObjectArrayElement(jModsDirs, i));
        if (!jstr) continue;
        const char* s = env->GetStringUTFChars(jstr, nullptr);
        if (s) {
            if (s[0]) modsVec.emplace_back(s);
            env->ReleaseStringUTFChars(jstr, s);
        }
        env->DeleteLocalRef(jstr);
    }
    bool ok = false;
    if (gd && gd[0]) {
        pthread_mutex_lock(&g_initMutex);
        uintptr_t base = ensureGtavBaseLocked();
        if (base) {
            installVulkan11CompatLocked(base);
            installPoolLimitGuardLocked(base);
            installShaderSpuGuardLocked(base);
            ok = installModsRedirectLocked(base, gd, modsVec, inf, ef);
        }
        pthread_mutex_unlock(&g_initMutex);
    }
    if (gd) env->ReleaseStringUTFChars(jGameDir, gd);
    if (inf && jInternalFilesDir) env->ReleaseStringUTFChars(jInternalFilesDir, inf);
    if (ef && jExtFilesDir) env->ReleaseStringUTFChars(jExtFilesDir, ef);
    return ok ? JNI_TRUE : JNI_FALSE;
}

JNIEXPORT void JNICALL
Java_com_d4trainer_plus_D4ExtBridge_nativeSetModPoolTier(JNIEnv*, jclass, jint tier, jboolean heavy) {
    int clamped = (tier < -2) ? -1 : ((tier >= 2) ? 2 : tier);
    g_modPoolTier.store(clamped, std::memory_order_release);
    g_lowMem.heavyPlayer.store(heavy == JNI_TRUE, std::memory_order_release);
    const bool releaseSlabs = (clamped != -1 || heavy == JNI_TRUE);
    g_lowMem.releaseEmptyVkSlabs.store(releaseSlabs, std::memory_order_release);
    if (releaseSlabs) {
        g_lowMem.pendingFlags.fetch_or(LowMemoryEngine::FLAG_SYNC_ENGINE, std::memory_order_release);
        g_hasContinuous.store(true, std::memory_order_release);
    }
}

// Invoked on the Java memory worker only. No engine methods, game locks,
// object eviction, or texture changes are allowed on this thread.
JNIEXPORT jboolean JNICALL
Java_com_d4trainer_plus_D4ExtBridge_nativePurgeIdleHeap(JNIEnv*, jclass) {
    if (!g_lowMem.claimPurge(LowMemoryEngine::nowMs(), 12000)) return JNI_FALSE;
    return mallopt(M_PURGE, 0) ? JNI_TRUE : JNI_FALSE;
}

JNIEXPORT jboolean JNICALL
Java_com_d4trainer_plus_D4ExtBridge_nativeInstallEarlyBootHooks(JNIEnv*, jclass) {
    bool ok = false;
    pthread_mutex_lock(&g_initMutex);
    uintptr_t base = ensureGtavBaseLocked();
    if (base) {
        bool vkOk = installVulkan11CompatLocked(base);
        bool poolOk = installPoolLimitGuardLocked(base);
        bool spuOk = installShaderSpuGuardLocked(base);
        ok = vkOk || poolOk || spuOk;
    }
    pthread_mutex_unlock(&g_initMutex);
    return ok ? JNI_TRUE : JNI_FALSE;
}

JNIEXPORT jint JNICALL
Java_com_d4trainer_plus_D4ExtBridge_nativeInit(JNIEnv* env, jclass cls) {
    if (!g_bridgeClass && env && cls) {
        g_bridgeClass = reinterpret_cast<jclass>(env->NewGlobalRef(cls));
        g_midOnGamepadEvent = env->GetStaticMethodID(cls, "onNativeGamepadEvent", "(II)V");
        if (env->ExceptionCheck()) env->ExceptionClear();
    }
    return static_cast<jint>(initEngine());
}

JNIEXPORT jboolean JNICALL
Java_com_d4trainer_plus_D4ExtBridge_nativeIsReady(JNIEnv*, jclass) {
    return g_hooked.load(std::memory_order_acquire) ? JNI_TRUE : JNI_FALSE;
}

JNIEXPORT jstring JNICALL
Java_com_d4trainer_plus_D4ExtBridge_nativeExecute(JNIEnv* env, jclass, jstring jcmd, jboolean waitReply) {
    if (!g_hooked.load(std::memory_order_acquire)) {
        if (initEngine() != 0) {
            return env->NewStringUTF("ERR:NOT_READY");
        }
    }
    if (!jcmd) return env->NewStringUTF("ERR:NULL");
    const char* cstr = env->GetStringUTFChars(jcmd, nullptr);
    if (!cstr) return env->NewStringUTF("ERR:NULL");
    std::string cmd(cstr);
    env->ReleaseStringUTFChars(jcmd, cstr);

    auto item = std::make_shared<CmdItem>();
    item->cmd = std::move(cmd);
    item->sync = (waitReply == JNI_TRUE);
    std::shared_ptr<CmdItem> dropped;
    {
        std::lock_guard<std::mutex> lk(g_qMu);
        if (g_queue.size() >= 64) {
            // Preserve pending camera cleanup when the queue is saturated.
            auto victim = g_queue.begin();
            while (victim != g_queue.end() && (*victim)->cmd == "ext_topdown:0") ++victim;
            if (victim == g_queue.end()) victim = g_queue.begin(); // redundant OFF
            dropped = std::move(*victim);
            g_queue.erase(victim);
        }
        g_queue.push_back(item);
        g_qCount.store(static_cast<int>(g_queue.size()), std::memory_order_release);
    }
    if (dropped) {
        std::lock_guard<std::mutex> dlk(dropped->mu);
        dropped->reply = "DROPPED";
        dropped->done = true;
        dropped->cv.notify_one();
    }

    if (!item->sync) {
        return env->NewStringUTF("QUEUED");
    }

    std::unique_lock<std::mutex> lk(item->mu);
    const int waitMs = (item->cmd.rfind("ext_wp_give:", 0) == 0) ? 2500
                     : (item->cmd.rfind("ext_pv_", 0) == 0
                        || item->cmd.rfind("ext_veh_filter_models:", 0) == 0
                        || item->cmd.rfind("ext_veh_is_valid:", 0) == 0) ? 1200 : 300;
    if (item->cv.wait_for(lk, std::chrono::milliseconds(waitMs), [&]() { return item->done; })) {
        return env->NewStringUTF(item->reply.c_str());
    }
    if (item->cmd.rfind("ext_wardrobe_", 0) == 0 || item->cmd.rfind("ext_veh_spawn_hash:", 0) == 0 ||
        item->cmd == "ext_topdown:1")
        item->expired.store(true, std::memory_order_release);
    return env->NewStringUTF("TIMEOUT");
}

JNIEXPORT void JNICALL
Java_com_d4trainer_plus_D4ExtBridge_nativeSetTouchInput(JNIEnv*, jclass,
        jint mode, jfloat mx, jfloat my, jfloat mz, jfloat lx, jfloat ly, jfloat speed, jint actions) {
    if ((actions & TOUCH_ACT_LOOK_DELTA) != 0) {
        if (std::isfinite(lx)) atomicAddFloat(g_touch.lookDeltaX, lx);
        if (std::isfinite(ly)) atomicAddFloat(g_touch.lookDeltaY, ly);
        return;
    }
    g_touch.mode.store(mode, std::memory_order_relaxed);
    g_touch.mx.store(mx, std::memory_order_relaxed);
    g_touch.my.store(my, std::memory_order_relaxed);
    g_touch.mz.store(mz, std::memory_order_relaxed);
    g_touch.lx.store(lx, std::memory_order_relaxed);
    g_touch.ly.store(ly, std::memory_order_relaxed);
    if (mode == 0) {
        g_touch.lookDeltaX.store(0.0f, std::memory_order_relaxed);
        g_touch.lookDeltaY.store(0.0f, std::memory_order_relaxed);
    }
    float prevTouchSpd = g_touch.speed.exchange(speed, std::memory_order_relaxed);
    if (std::fabs(prevTouchSpd - speed) > 0.02f) {
        g_gpAnalog.speedModified.store(false, std::memory_order_relaxed);
    }
    if (actions != 0) {
        g_touch.actions.fetch_or(actions, std::memory_order_acq_rel);
    }
}

JNIEXPORT void JNICALL
Java_com_d4trainer_plus_D4ExtBridge_nativeSetAspectRatio(JNIEnv*, jclass, jfloat ratio) {
    if (ratio < 0.0f || ratio > 5.0f) ratio = 0.0f;
    g_st.aspectRatio.store(ratio, std::memory_order_release);
    pthread_mutex_lock(&g_initMutex);
    uintptr_t base = ensureGtavBaseLocked();
    if (base) applyAspectRatioFast(base, ratio);
    pthread_mutex_unlock(&g_initMutex);
}

JNIEXPORT void JNICALL
Java_com_d4trainer_plus_D4ExtBridge_nativeSetTouchOffset(JNIEnv*, jclass, jfloat offX, jfloat offY) {
    if (offX < 0.0f || offX > 8192.0f) offX = 0.0f;
    if (offY < 0.0f || offY > 8192.0f) offY = 0.0f;
    g_touchOffX.store(offX, std::memory_order_release);
    g_touchOffY.store(offY, std::memory_order_release);
    if (offX != 0.0f || offY != 0.0f) {
        pthread_mutex_lock(&g_initMutex);
        uintptr_t base = ensureGtavBaseLocked();
        if (base) installTouchHooksLocked(base);
        pthread_mutex_unlock(&g_initMutex);
    }
}

JNIEXPORT void JNICALL
Java_com_d4trainer_plus_D4ExtBridge_nativeSetTouchViewport(JNIEnv*, jclass, jfloat offX, jfloat offY, jint winW, jint winH) {
    if (offX < 0.0f || offX > 8192.0f) offX = 0.0f;
    if (offY < 0.0f || offY > 8192.0f) offY = 0.0f;
    int32_t w = (winW >= 320 && winW <= 8192) ? static_cast<int32_t>(winW) : 0;
    int32_t h = (winH >= 180 && winH <= 8192) ? static_cast<int32_t>(winH) : 0;
    g_touchOffX.store(offX, std::memory_order_release);
    g_touchOffY.store(offY, std::memory_order_release);
    g_touchWinW.store(w, std::memory_order_release);
    g_touchWinH.store(h, std::memory_order_release);
    if (offX != 0.0f || offY != 0.0f || (w > 0 && h > 0)) {
        pthread_mutex_lock(&g_initMutex);
        uintptr_t base = ensureGtavBaseLocked();
        if (base) {
            if (offX != 0.0f || offY != 0.0f) {
                installTouchHooksLocked(base);
            }
            if (w > 0 && h > 0) {
                installTouchWinHooksLocked(base);
                applyTouchWinSizeLocked(base, w, h);
            }
        }
        pthread_mutex_unlock(&g_initMutex);
    }
}

JNIEXPORT void JNICALL
Java_com_d4trainer_plus_D4ExtBridge_nativeSetGamepadConfig(JNIEnv* env, jclass cls, jintArray jcfg) {
    if (!g_bridgeClass && env && cls) {
        g_bridgeClass = reinterpret_cast<jclass>(env->NewGlobalRef(cls));
        g_midOnGamepadEvent = env->GetStaticMethodID(cls, "onNativeGamepadEvent", "(II)V");
        if (env->ExceptionCheck()) env->ExceptionClear();
    }
    if (!env || !jcfg) return;
    jsize len = env->GetArrayLength(jcfg);
    if (len < 5) return;
    jint buf[16] = {0};
    jsize copyLen = len > 16 ? 16 : len;
    env->GetIntArrayRegion(jcfg, 0, copyLen, buf);
    bool isEnabled = (buf[0] != 0);
    bool wasEnabled = g_gpCfg.enabled.exchange(isEnabled, std::memory_order_acq_rel);
    g_gpCfg.openComboMask.store(static_cast<uint32_t>(buf[1]), std::memory_order_release);
    g_gpCfg.blockInMenu.store(buf[2] != 0, std::memory_order_release);
    g_gpCfg.stickNav.store(buf[3] != 0, std::memory_order_release);
    g_gpCfg.analogModes.store(buf[4] != 0, std::memory_order_release);
    uint32_t combinedSlots = 0;
    for (int i = 0; i < GP_MAX_SLOTS && (5 + i) < copyLen; ++i) {
        uint32_t m = static_cast<uint32_t>(buf[5 + i]);
        g_gpCfg.slotMasks[i].store(m, std::memory_order_release);
        combinedSlots |= m;
    }
    g_gpCfg.activeSlotsMask.store(combinedSlots, std::memory_order_release);
    if (!isEnabled || !wasEnabled) {
        g_gpResetPending.store(true, std::memory_order_release);
    }
    pthread_mutex_lock(&g_initMutex);
    uintptr_t base = ensureGtavBaseLocked();
    if (base) installGamepadHooksLocked(base);
    ensureGamepadThreadLocked();
    pthread_mutex_unlock(&g_initMutex);
}

JNIEXPORT void JNICALL
Java_com_d4trainer_plus_D4ExtBridge_nativeSetMenuState(JNIEnv*, jclass, jboolean open) {
    bool isOpen = (open == JNI_TRUE);
    bool prev = g_gpCfg.menuOpen.exchange(isOpen, std::memory_order_acq_rel);
    if (!isOpen && prev) {
        gpSetNavHeld(0);
    }
    if (isOpen && !prev) {
        g_gpSuppressNavUntilMs.store(gpNowMs() + 120, std::memory_order_relaxed);
    }
}

JNIEXPORT void JNICALL
Java_com_d4trainer_plus_D4ExtBridge_nativeOnTrimMemory(JNIEnv*, jclass, jint level) {
    g_lowMem.onTrimMemory(static_cast<int>(level));
}

} // extern "C"
