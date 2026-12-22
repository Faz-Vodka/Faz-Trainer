#pragma once

#include <cmath>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <string>

#ifndef _WIN32
#include <cerrno>
#include <fcntl.h>
#include <unistd.h>
#endif

namespace d4persist {

static constexpr uint32_t WEAPON_UNARMED_HASH = 0xA2719263U;
static constexpr int MAX_SAVED_WEAPONS = 96;
static constexpr int MAX_SAVED_COMPS   = 12;

struct SavedWeaponEntry {
    uint32_t hash = 0;
    int32_t  ammo = 0;
    int32_t  clipAmmo = -1;
    int32_t  tint = -1;
    uint8_t  compCount = 0;
    uint32_t comps[MAX_SAVED_COMPS] = {};
};

struct WeaponLoadoutSnapshot {
    bool     valid = false;
    uint32_t selectedWeapon = WEAPON_UNARMED_HASH;
    int32_t  count = 0;
    SavedWeaponEntry items[MAX_SAVED_WEAPONS] = {};

    void clear() {
        valid = false;
        selectedWeapon = WEAPON_UNARMED_HASH;
        count = 0;
        std::memset(items, 0, sizeof(items));
    }

    bool isNonEmpty() const {
        return valid && count > 0;
    }

    int findIndex(uint32_t hash) const {
        if (hash == 0 || hash == WEAPON_UNARMED_HASH) return -1;
        for (int i = 0; i < count; ++i) {
            if (items[i].hash == hash) return i;
        }
        return -1;
    }

    bool hasWeapon(uint32_t hash) const {
        return findIndex(hash) >= 0;
    }

    bool addOrUpdate(uint32_t hash, int32_t ammo, int32_t clipAmmo, int32_t tint,
                     const uint32_t* comps, int compCount) {
        if (hash == 0 || hash == WEAPON_UNARMED_HASH) return false;
        int idx = findIndex(hash);
        if (idx < 0) {
            if (count >= MAX_SAVED_WEAPONS) return false;
            idx = count++;
        }
        SavedWeaponEntry& e = items[idx];
        e.hash = hash;
        e.ammo = ammo < 0 ? 0 : ammo;
        e.clipAmmo = clipAmmo;
        e.tint = tint;
        e.compCount = 0;
        if (comps && compCount > 0) {
            int lim = compCount > MAX_SAVED_COMPS ? MAX_SAVED_COMPS : compCount;
            for (int c = 0; c < lim; ++c) {
                if (comps[c] == 0) continue;
                bool dup = false;
                for (uint8_t k = 0; k < e.compCount; ++k) {
                    if (e.comps[k] == comps[c]) { dup = true; break; }
                }
                if (!dup && e.compCount < MAX_SAVED_COMPS) {
                    e.comps[e.compCount++] = comps[c];
                }
            }
        }
        valid = true;
        return true;
    }

    // Commits a freshly captured snapshot only if it contains at least one weapon;
    // prevents non-human/animal swaps or transient ped-reset frames from wiping a valid loadout.
    bool commitIfNonEmpty(const WeaponLoadoutSnapshot& candidate) {
        if (!candidate.isNonEmpty()) return false;
        *this = candidate;
        return true;
    }
};

static constexpr uint32_t PV_MAGIC   = 0x31565034U; // '4PV1'
static constexpr uint32_t PV_VERSION = 1U;
static constexpr int      PV_MOD_SLOTS = 50;

#pragma pack(push, 1)
struct SavedPersonalVehicleV1 {
    uint32_t magic;
    uint32_t version;
    uint32_t payloadSize;
    uint32_t checksum;

    uint32_t modelHash;
    float    posX;
    float    posY;
    float    posZ;
    float    heading;
    uint8_t  hasPos;

    int32_t  primaryColor;
    int32_t  secondaryColor;
    int32_t  pearlColor;
    int32_t  wheelColor;

    uint8_t  hasCustomPrimary;
    uint8_t  customPriR;
    uint8_t  customPriG;
    uint8_t  customPriB;
    uint8_t  hasCustomSecondary;
    uint8_t  customSecR;
    uint8_t  customSecG;
    uint8_t  customSecB;

    uint8_t  hasModColor1;
    int32_t  modColor1PaintType;
    int32_t  modColor1Color;
    int32_t  modColor1Pearl;

    uint8_t  hasModColor2;
    int32_t  modColor2PaintType;
    int32_t  modColor2Color;

    int32_t  interiorColor;
    int32_t  dashboardColor;

    int32_t  wheelType;
    int32_t  windowTint;
    int32_t  livery;
    int32_t  livery2;
    int32_t  plateIndex;
    char     plateText[12];

    uint8_t  neonMask;
    uint8_t  neonR;
    uint8_t  neonG;
    uint8_t  neonB;
    uint8_t  tyreSmokeR;
    uint8_t  tyreSmokeG;
    uint8_t  tyreSmokeB;
    uint8_t  xenonColor;
    uint8_t  tyresCanBurst;
    uint8_t  driftTyres;
    uint8_t  doorLockStatus;
    uint8_t  toggleModMask;

    float    dirtLevel;
    float    envEffScale;

    int16_t  mods[PV_MOD_SLOTS];
    uint8_t  modVars[PV_MOD_SLOTS];

    uint16_t extraPresentMask;
    uint16_t extraOnMask;
};
#pragma pack(pop)

static inline void pvInitDefaults(SavedPersonalVehicleV1& rec) {
    std::memset(&rec, 0, sizeof(rec));
    rec.magic = PV_MAGIC;
    rec.version = PV_VERSION;
    rec.payloadSize = static_cast<uint32_t>(sizeof(SavedPersonalVehicleV1));
    rec.modColor1PaintType = -1;
    rec.modColor1Color = -1;
    rec.modColor1Pearl = -1;
    rec.modColor2PaintType = -1;
    rec.modColor2Color = -1;
    rec.interiorColor = -1;
    rec.dashboardColor = -1;
    rec.windowTint = -1;
    rec.livery = -1;
    rec.livery2 = -1;
    rec.xenonColor = 255;
    rec.tyresCanBurst = 1;
    rec.doorLockStatus = 1;
    for (int i = 0; i < PV_MOD_SLOTS; ++i) {
        rec.mods[i] = -1;
        rec.modVars[i] = 0;
    }
}

static inline uint32_t pvComputeChecksum(const SavedPersonalVehicleV1& rec) {
    const uint8_t* raw = reinterpret_cast<const uint8_t*>(&rec);
    const size_t start = offsetof(SavedPersonalVehicleV1, checksum) + sizeof(rec.checksum);
    const size_t len = sizeof(SavedPersonalVehicleV1) - start;
    uint32_t h = 2166136261U;
    for (size_t i = 0; i < len; ++i) {
        h ^= raw[start + i];
        h *= 16777619U;
    }
    return h;
}

static inline void pvSanitizePlate(char out[12], const char* src) {
    std::memset(out, 0, 12);
    if (!src) return;
    int w = 0;
    for (int i = 0; i < 8 && src[i] != '\0'; ++i) {
        unsigned char ch = static_cast<unsigned char>(src[i]);
        if (ch >= 0x20 && ch <= 0x7E) {
            out[w++] = static_cast<char>(ch);
        }
    }
    out[w] = '\0';
}

static inline void pvFinalize(SavedPersonalVehicleV1& rec) {
    rec.magic = PV_MAGIC;
    rec.version = PV_VERSION;
    rec.payloadSize = static_cast<uint32_t>(sizeof(SavedPersonalVehicleV1));
    if (!std::isfinite(rec.posX) || !std::isfinite(rec.posY) || !std::isfinite(rec.posZ) || !std::isfinite(rec.heading)) {
        rec.posX = rec.posY = rec.posZ = rec.heading = 0.0f;
        rec.hasPos = 0;
    }
    if (!std::isfinite(rec.dirtLevel) || rec.dirtLevel < 0.0f || rec.dirtLevel > 15.0f) {
        rec.dirtLevel = 0.0f;
    }
    if (!std::isfinite(rec.envEffScale) || rec.envEffScale < 0.0f || rec.envEffScale > 1.0f) {
        rec.envEffScale = 0.0f;
    }
    rec.plateText[8] = '\0';
    rec.plateText[9] = '\0';
    rec.plateText[10] = '\0';
    rec.plateText[11] = '\0';
    rec.checksum = pvComputeChecksum(rec);
}

static inline bool pvValidate(const SavedPersonalVehicleV1& rec) {
    if (rec.magic != PV_MAGIC) return false;
    if (rec.version != PV_VERSION) return false;
    if (rec.payloadSize != static_cast<uint32_t>(sizeof(SavedPersonalVehicleV1))) return false;
    if (rec.modelHash == 0U) return false;
    if (rec.checksum != pvComputeChecksum(rec)) return false;
    if (rec.hasPos) {
        if (!std::isfinite(rec.posX) || !std::isfinite(rec.posY) ||
            !std::isfinite(rec.posZ) || !std::isfinite(rec.heading)) {
            return false;
        }
        if (std::fabs(rec.posX) > 20000.0f || std::fabs(rec.posY) > 20000.0f ||
            rec.posZ < -500.0f || rec.posZ > 5000.0f) {
            return false;
        }
    }
    if (!std::isfinite(rec.dirtLevel) || !std::isfinite(rec.envEffScale)) return false;
    return true;
}

static inline bool pvSaveAtomic(const std::string& filePath, const SavedPersonalVehicleV1& inRec) {
    if (filePath.empty() || inRec.modelHash == 0U) return false;
    SavedPersonalVehicleV1 rec = inRec;
    pvFinalize(rec);
    const std::string tmpPath = filePath + ".tmp";
#ifdef _WIN32
    FILE* fp = std::fopen(tmpPath.c_str(), "wb");
    if (!fp) return false;
    bool ok = (std::fwrite(&rec, 1, sizeof(rec), fp) == sizeof(rec));
    if (ok) ok = (std::fflush(fp) == 0);
    std::fclose(fp);
    if (!ok) {
        std::remove(tmpPath.c_str());
        return false;
    }
    std::remove(filePath.c_str());
    if (std::rename(tmpPath.c_str(), filePath.c_str()) != 0) {
        std::remove(tmpPath.c_str());
        return false;
    }
    return true;
#else
    int fd = ::open(tmpPath.c_str(), O_WRONLY | O_CREAT | O_TRUNC, 0600);
    if (fd < 0) return false;
    const uint8_t* ptr = reinterpret_cast<const uint8_t*>(&rec);
    size_t rem = sizeof(rec);
    bool ok = true;
    while (rem > 0) {
        ssize_t n = ::write(fd, ptr, rem);
        if (n < 0) {
            if (errno == EINTR) continue;
            ok = false;
            break;
        }
        if (n == 0) { ok = false; break; }
        ptr += static_cast<size_t>(n);
        rem -= static_cast<size_t>(n);
    }
    if (ok) {
        (void)::fsync(fd);
    }
    ::close(fd);
    if (!ok) {
        ::unlink(tmpPath.c_str());
        return false;
    }
    if (::rename(tmpPath.c_str(), filePath.c_str()) != 0) {
        ::unlink(tmpPath.c_str());
        return false;
    }
    return true;
#endif
}

static inline bool pvLoadValidated(const std::string& filePath, SavedPersonalVehicleV1& out) {
    if (filePath.empty()) return false;
    SavedPersonalVehicleV1 tmp{};
#ifdef _WIN32
    FILE* fp = std::fopen(filePath.c_str(), "rb");
    if (!fp) return false;
    size_t got = std::fread(&tmp, 1, sizeof(tmp), fp);
    int extra = std::fgetc(fp);
    std::fclose(fp);
    if (got != sizeof(tmp) || extra != EOF) return false;
#else
    int fd = ::open(filePath.c_str(), O_RDONLY);
    if (fd < 0) return false;
    uint8_t* ptr = reinterpret_cast<uint8_t*>(&tmp);
    size_t got = 0;
    while (got < sizeof(tmp)) {
        ssize_t n = ::read(fd, ptr + got, sizeof(tmp) - got);
        if (n < 0) {
            if (errno == EINTR) continue;
            ::close(fd);
            return false;
        }
        if (n == 0) break;
        got += static_cast<size_t>(n);
    }
    uint8_t extraByte = 0;
    ssize_t extraRead = ::read(fd, &extraByte, 1);
    ::close(fd);
    if (got != sizeof(tmp) || extraRead != 0) return false;
#endif
    if (!pvValidate(tmp)) return false;
    tmp.plateText[8] = '\0';
    tmp.plateText[9] = '\0';
    tmp.plateText[10] = '\0';
    tmp.plateText[11] = '\0';
    out = tmp;
    return true;
}

} // namespace d4persist
