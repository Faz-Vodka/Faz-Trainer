#pragma once

#include <cstdint>
#include <cstddef>
#include <cstring>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace d4vk11 {

static constexpr uint32_t kSpvMagic = 0x07230203U;
static constexpr uint32_t kSpvVer10 = 0x00010000U;
static constexpr uint32_t kSpvVer13 = 0x00010300U;
static constexpr uint32_t kSpvVer14 = 0x00010400U;
static constexpr uint32_t kSpvVer15 = 0x00010500U;
static constexpr uint32_t kSpvVer16 = 0x00010600U;

struct SpirvDowngradeOptions {
    uint32_t maxSpvVersion     = kSpvVer13; // 0x10300 (Vk 1.1), 0x10400 (Vk 1.1+spv14), 0x10500 (Vk 1.2)
    bool     allowDemoteExt    = false;     // VK_EXT_shader_demote_to_helper_invocation enabled
    bool     allowVulkanMemMod = false;     // Vulkan 1.2+ or VK_KHR_vulkan_memory_model enabled
};

struct SpirvDowngradeResult {
    bool     modified          = false;
    uint32_t origVersion       = 0;
    uint32_t finalVersion      = 0;
    uint32_t strippedEntryVars = 0;
    uint32_t rewrittenTerminates = 0;
    uint32_t rewrittenDemotes  = 0;
    uint32_t addedDemoteExt    = 0;
    uint32_t downgradedMemMod  = 0;
    uint32_t rewrittenLocalSz  = 0;
    uint32_t strippedDecos     = 0;
    uint32_t strippedNonSem    = 0;
    uint32_t rewrittenCopyLog  = 0;
    uint32_t strippedGoogleExts = 0;
};

namespace detail {

static constexpr uint16_t kOpUndef                      = 1;
static constexpr uint16_t kOpExtension                  = 10;
static constexpr uint16_t kOpExtInstImport              = 11;
static constexpr uint16_t kOpExtInst                    = 12;
static constexpr uint16_t kOpMemoryModel                = 14;
static constexpr uint16_t kOpEntryPoint                 = 15;
static constexpr uint16_t kOpExecutionMode              = 16;
static constexpr uint16_t kOpCapability                 = 17;
static constexpr uint16_t kOpTypeVoid                   = 19;
static constexpr uint16_t kOpTypeBool                   = 20;
static constexpr uint16_t kOpTypeVector                 = 23;
static constexpr uint16_t kOpTypeMatrix                 = 24;
static constexpr uint16_t kOpTypeArray                  = 28;
static constexpr uint16_t kOpTypeStruct                 = 30;
static constexpr uint16_t kOpTypeFunction               = 33;
static constexpr uint16_t kOpConstantTrue               = 41;
static constexpr uint16_t kOpConstant                   = 43;
static constexpr uint16_t kOpConstantComposite          = 44;
static constexpr uint16_t kOpConstantNull               = 46;
static constexpr uint16_t kOpSpecConstant               = 50;
static constexpr uint16_t kOpSpecConstantComposite      = 51;
static constexpr uint16_t kOpFunction                   = 54;
static constexpr uint16_t kOpFunctionParameter          = 55;
static constexpr uint16_t kOpFunctionEnd                = 56;
static constexpr uint16_t kOpFunctionCall               = 57;
static constexpr uint16_t kOpVariable                   = 59;
static constexpr uint16_t kOpLoad                       = 61;
static constexpr uint16_t kOpStore                      = 62;
static constexpr uint16_t kOpCopyMemory                 = 63;
static constexpr uint16_t kOpDecorate                   = 71;
static constexpr uint16_t kOpMemberDecorate             = 72;
static constexpr uint16_t kOpVectorShuffle              = 79;
static constexpr uint16_t kOpCompositeConstruct         = 80;
static constexpr uint16_t kOpCompositeExtract           = 81;
static constexpr uint16_t kOpCompositeInsert            = 82;
static constexpr uint16_t kOpCopyObject                 = 83;
static constexpr uint16_t kOpSelect                     = 169;
static constexpr uint16_t kOpControlBarrier             = 224;
static constexpr uint16_t kOpMemoryBarrier              = 225;
static constexpr uint16_t kOpAtomicLoad                 = 227;
static constexpr uint16_t kOpAtomicStore                = 228;
static constexpr uint16_t kOpAtomicExchange             = 229;
static constexpr uint16_t kOpAtomicCompareExchange      = 230;
static constexpr uint16_t kOpAtomicCompareExchangeWeak  = 231;
static constexpr uint16_t kOpAtomicIIncrement           = 232;
static constexpr uint16_t kOpAtomicIDecrement           = 233;
static constexpr uint16_t kOpAtomicIAdd                 = 234;
static constexpr uint16_t kOpAtomicISub                 = 235;
static constexpr uint16_t kOpAtomicSMin                 = 236;
static constexpr uint16_t kOpAtomicUMin                 = 237;
static constexpr uint16_t kOpAtomicSMax                 = 238;
static constexpr uint16_t kOpAtomicUMax                 = 239;
static constexpr uint16_t kOpAtomicAnd                  = 240;
static constexpr uint16_t kOpAtomicOr                   = 241;
static constexpr uint16_t kOpAtomicXor                  = 242;
static constexpr uint16_t kOpPhi                        = 245;
static constexpr uint16_t kOpLoopMerge                  = 246;
static constexpr uint16_t kOpSelectionMerge             = 247;
static constexpr uint16_t kOpLabel                      = 248;
static constexpr uint16_t kOpBranch                     = 249;
static constexpr uint16_t kOpBranchConditional          = 250;
static constexpr uint16_t kOpSwitch                     = 251;
static constexpr uint16_t kOpKill                       = 252;
static constexpr uint16_t kOpReturn                     = 253;
static constexpr uint16_t kOpReturnValue                = 254;
static constexpr uint16_t kOpUnreachable                = 255;
static constexpr uint16_t kOpAtomicFlagTestAndSet       = 318;
static constexpr uint16_t kOpAtomicFlagClear            = 319;
static constexpr uint16_t kOpExecutionModeId            = 331;
static constexpr uint16_t kOpDecorateId                 = 332;
static constexpr uint16_t kOpCopyLogical                = 400;
static constexpr uint16_t kOpTerminateInvocation        = 4416;
static constexpr uint16_t kOpDemoteToHelperInvocation   = 5380;
static constexpr uint16_t kOpAtomicFMinEXT              = 5614;
static constexpr uint16_t kOpAtomicFMaxEXT              = 5615;
static constexpr uint16_t kOpDecorateString             = 5632;
static constexpr uint16_t kOpMemberDecorateString       = 5633;
static constexpr uint16_t kOpAtomicFAddEXT              = 6035;

static constexpr uint32_t kCapVulkanMemoryModel           = 5345;
static constexpr uint32_t kCapVulkanMemoryModelDevScope   = 5346;
static constexpr uint32_t kCapDemoteToHelperInvocation    = 5379;

static constexpr uint32_t kStorageInput         = 1;
static constexpr uint32_t kStorageOutput        = 3;
static constexpr uint32_t kStorageStorageBuffer = 12;

static constexpr uint32_t kDecoNonWritable   = 24;
static constexpr uint32_t kDecoNonReadable   = 25;
static constexpr uint32_t kDecoCounterBuffer = 5634;
static constexpr uint32_t kDecoUserSemantic  = 5635;

static constexpr uint32_t kExecModeLocalSize   = 17;
static constexpr uint32_t kExecModeLocalSizeId = 38;

static constexpr uint32_t kMemModelGLSL450 = 1;
static constexpr uint32_t kMemModelVulkan  = 3;

static constexpr uint32_t kVmmMemAccessBits   = 0x08U | 0x10U | 0x20U;
static constexpr uint32_t kVmmBarrierSemBits  = 0x1000U | 0x2000U | 0x4000U | 0x8000U;

struct ConstIntInfo {
    uint32_t typeId = 0U;
    uint32_t value  = 0U;
};

struct CompositeTypeInfo {
    uint16_t              kind      = 0U; // kOpTypeStruct / kOpTypeArray / kOpTypeVector / kOpTypeMatrix
    uint32_t              elemType  = 0U; // for Array / Vector / Matrix
    uint32_t              countOrId = 0U; // literal count (Vector/Matrix) or lengthId (Array)
    std::vector<uint32_t> members;        // for Struct
};

static inline bool resolveCompositeElementCount(
        const CompositeTypeInfo& info,
        const std::unordered_map<uint32_t, uint32_t>& constU32,
        uint32_t& outCount) noexcept {
    if (info.kind == kOpTypeStruct) {
        outCount = static_cast<uint32_t>(info.members.size());
        return true;
    }
    if (info.kind == kOpTypeVector || info.kind == kOpTypeMatrix) {
        outCount = info.countOrId;
        return outCount > 0U && outCount <= 16U;
    }
    if (info.kind == kOpTypeArray) {
        auto it = constU32.find(info.countOrId);
        if (it == constU32.end() || it->second == 0U || it->second > 4096U) return false;
        outCount = it->second;
        return true;
    }
    return false;
}

static inline bool emitLoweredCopyLogical(
        std::vector<uint32_t>& out,
        uint32_t dstType,
        uint32_t dstId,
        uint32_t srcType,
        uint32_t srcId,
        uint32_t& nextBound,
        const std::unordered_map<uint32_t, CompositeTypeInfo>& compTypes,
        const std::unordered_map<uint32_t, uint32_t>& constU32,
        int depth) {
    if (depth > 16) return false;
    if (srcType == dstType) {
        out.push_back((4U << 16) | kOpCopyObject);
        out.push_back(dstType);
        out.push_back(dstId);
        out.push_back(srcId);
        return true;
    }
    auto itSrc = compTypes.find(srcType);
    auto itDst = compTypes.find(dstType);
    if (itSrc == compTypes.end() || itDst == compTypes.end()) return false;
    if (itSrc->second.kind != itDst->second.kind) return false;

    uint32_t srcCount = 0U, dstCount = 0U;
    if (!resolveCompositeElementCount(itSrc->second, constU32, srcCount) ||
        !resolveCompositeElementCount(itDst->second, constU32, dstCount) ||
        srcCount != dstCount || srcCount > 4096U) {
        return false;
    }

    const size_t savedOutSize = out.size();
    const uint32_t savedBound = nextBound;
    std::vector<uint32_t> constituents;
    constituents.reserve(srcCount);

    for (uint32_t i = 0U; i < srcCount; ++i) {
        const uint32_t sElem = (itSrc->second.kind == kOpTypeStruct) ? itSrc->second.members[i] : itSrc->second.elemType;
        const uint32_t dElem = (itDst->second.kind == kOpTypeStruct) ? itDst->second.members[i] : itDst->second.elemType;
        const uint32_t extId = nextBound++;
        out.push_back((5U << 16) | kOpCompositeExtract);
        out.push_back(sElem);
        out.push_back(extId);
        out.push_back(srcId);
        out.push_back(i);

        if (sElem == dElem) {
            constituents.push_back(extId);
        } else {
            const uint32_t convId = nextBound++;
            if (!emitLoweredCopyLogical(out, dElem, convId, sElem, extId, nextBound, compTypes, constU32, depth + 1)) {
                out.resize(savedOutSize);
                nextBound = savedBound;
                return false;
            }
            constituents.push_back(convId);
        }
    }

    const uint32_t constructWc = static_cast<uint32_t>(3U + constituents.size());
    out.push_back((constructWc << 16) | kOpCompositeConstruct);
    out.push_back(dstType);
    out.push_back(dstId);
    for (uint32_t cid : constituents) out.push_back(cid);
    return true;
}

struct ParsedMemAccess {
    uint32_t mask       = 0U;
    uint32_t align      = 0U;
    uint32_t availScope = 0U;
    uint32_t visScope   = 0U;
    bool     hasAlign   = false;
    bool     hasAvail   = false;
    bool     hasVis     = false;
    bool     hadVmm     = false;
};

static inline void parseMemAccessOperand(const uint32_t* insn,
                                         uint32_t wc,
                                         uint32_t& cur,
                                         bool stripVmm,
                                         ParsedMemAccess& out) noexcept {
    out = ParsedMemAccess{};
    if (cur >= wc) return;
    const uint32_t mask = insn[cur++];
    out.hadVmm = (mask & kVmmMemAccessBits) != 0U;
    out.mask = stripVmm ? (mask & ~kVmmMemAccessBits) : mask;
    if ((mask & 0x02U) != 0U) { // Aligned -> 1 literal word
        if (cur < wc) {
            out.hasAlign = true;
            out.align = insn[cur++];
        } else {
            out.mask &= ~0x02U;
        }
    }
    if ((mask & 0x08U) != 0U) { // MakePointerAvailable -> 1 ScopeId word
        if (cur < wc) {
            uint32_t sc = insn[cur++];
            if (!stripVmm) {
                out.hasAvail = true;
                out.availScope = sc;
            }
        } else {
            out.mask &= ~0x08U;
        }
    }
    if ((mask & 0x10U) != 0U) { // MakePointerVisible -> 1 ScopeId word
        if (cur < wc) {
            uint32_t sc = insn[cur++];
            if (!stripVmm) {
                out.hasVis = true;
                out.visScope = sc;
            }
        } else {
            out.mask &= ~0x10U;
        }
    }
}

static inline bool getMemSemanticsWordIndices(uint16_t op, uint32_t wc,
                                              uint32_t& outIdx1, uint32_t& outIdx2) noexcept {
    outIdx1 = 0U;
    outIdx2 = 0U;
    switch (op) {
        case kOpControlBarrier:
            if (wc == 4U) { outIdx1 = 3U; return true; }
            return false;
        case kOpMemoryBarrier:
            if (wc == 3U) { outIdx1 = 2U; return true; }
            return false;
        case kOpAtomicStore:
            if (wc == 5U) { outIdx1 = 3U; return true; }
            return false;
        case kOpAtomicFlagClear:
            if (wc == 4U) { outIdx1 = 3U; return true; }
            return false;
        case kOpAtomicCompareExchange:
        case kOpAtomicCompareExchangeWeak:
            if (wc == 9U) { outIdx1 = 5U; outIdx2 = 6U; return true; }
            return false;
        case kOpAtomicLoad:
        case kOpAtomicIIncrement:
        case kOpAtomicIDecrement:
        case kOpAtomicFlagTestAndSet:
            if (wc == 6U) { outIdx1 = 5U; return true; }
            return false;
        case kOpAtomicExchange:
        case kOpAtomicIAdd:
        case kOpAtomicISub:
        case kOpAtomicSMin:
        case kOpAtomicUMin:
        case kOpAtomicSMax:
        case kOpAtomicUMax:
        case kOpAtomicAnd:
        case kOpAtomicOr:
        case kOpAtomicXor:
        case kOpAtomicFMinEXT:
        case kOpAtomicFMaxEXT:
        case kOpAtomicFAddEXT:
            if (wc == 7U) { outIdx1 = 5U; return true; }
            return false;
        default:
            return false;
    }
}

static inline bool copyMemoryHasSecondMask(const uint32_t* insn, uint32_t wc) noexcept {
    if (wc <= 3U) return false;
    uint32_t cur = 3U;
    const uint32_t mask1 = insn[cur++];
    if ((mask1 & 0x02U) != 0U && cur < wc) ++cur;
    if ((mask1 & 0x08U) != 0U && cur < wc) ++cur;
    if ((mask1 & 0x10U) != 0U && cur < wc) ++cur;
    return cur < wc;
}

static inline bool spvWordHasNull(uint32_t w) noexcept {
    return ((w & 0x000000FFU) == 0U) ||
           ((w & 0x0000FF00U) == 0U) ||
           ((w & 0x00FF0000U) == 0U) ||
           ((w & 0xFF000000U) == 0U);
}

static inline bool spvLiteralEquals(const uint32_t* words, size_t maxWords, const char* target) noexcept {
    if (!words || !target || maxWords == 0) return false;
    const size_t maxBytes = maxWords * 4U;
    const char* s = reinterpret_cast<const char*>(words);
    size_t tlen = std::strlen(target);
    if (tlen >= maxBytes) return false;
    return std::memcmp(s, target, tlen) == 0 && s[tlen] == '\0';
}

static inline bool spvLiteralStartsWith(const uint32_t* words, size_t maxWords, const char* prefix) noexcept {
    if (!words || !prefix || maxWords == 0) return false;
    const size_t maxBytes = maxWords * 4U;
    const char* s = reinterpret_cast<const char*>(words);
    size_t plen = std::strlen(prefix);
    if (plen > maxBytes) return false;
    return std::memcmp(s, prefix, plen) == 0;
}

static inline void appendSpvStringInsn(std::vector<uint32_t>& out, uint16_t opcode, const char* str) {
    const size_t len = std::strlen(str) + 1U;
    const size_t strWords = (len + 3U) / 4U;
    const uint32_t wc = static_cast<uint32_t>(1U + strWords);
    out.push_back((wc << 16) | static_cast<uint32_t>(opcode));
    const size_t baseIdx = out.size();
    out.resize(baseIdx + strWords, 0U);
    std::memcpy(out.data() + baseIdx, str, len);
}

static inline bool isDirectFuncExitOp(uint16_t op) noexcept {
    return op == kOpReturn || op == kOpReturnValue || op == kOpKill ||
           op == kOpUnreachable || op == kOpTerminateInvocation;
}

static inline bool isBlockTerminatorOp(uint16_t op) noexcept {
    return op == kOpBranch || op == kOpBranchConditional || op == kOpSwitch ||
           isDirectFuncExitOp(op);
}

static inline bool blockContainsLoopMerge(const uint32_t* code, size_t wordCount, size_t bodyStart) noexcept {
    size_t p = bodyStart;
    while (p < wordCount) {
        const uint32_t wc = code[p] >> 16;
        const uint16_t op = static_cast<uint16_t>(code[p] & 0xFFFFU);
        if (wc == 0U || p + wc > wordCount) break;
        if (op == kOpLoopMerge) return true;
        if (op == kOpLabel || op == kOpFunctionEnd || isBlockTerminatorOp(op)) break;
        p += wc;
    }
    return false;
}

// Rewrites OpLoad / OpStore / OpCopyMemory to strip VulkanMemoryModel operand bits (0x08, 0x10, 0x20)
// and any extra ScopeId operand words attached to MakePointerAvailable(0x08) / MakePointerVisible(0x10).
// For OpCopyMemory, also handles the SPIR-V 1.4+ second MemoryAccess operand (stripping VMM bits, and
// collapsing into a single SPIR-V 1.3-compatible MemoryAccess operand when collapseDualCopyMem is true).
static inline bool emitStrippedMemOp(std::vector<uint32_t>& out,
                                     const uint32_t* insn,
                                     uint32_t wc,
                                     uint16_t op,
                                     uint32_t maskWordIdx,
                                     bool stripVmm,
                                     bool collapseDualCopyMem) {
    if (wc <= maskWordIdx) {
        out.insert(out.end(), insn, insn + wc);
        return false;
    }

    uint32_t cur = maskWordIdx;
    ParsedMemAccess p1{};
    parseMemAccessOperand(insn, wc, cur, stripVmm, p1);

    const bool hasSecondMask = (op == kOpCopyMemory && cur < wc);
    ParsedMemAccess p2{};
    if (hasSecondMask) {
        parseMemAccessOperand(insn, wc, cur, stripVmm, p2);
    }

    const bool changed = (stripVmm && (p1.hadVmm || p2.hadVmm)) || (hasSecondMask && collapseDualCopyMem);
    if (!changed) {
        out.insert(out.end(), insn, insn + wc);
        return false;
    }

    const size_t start = out.size();
    out.push_back(0U); // placeholder header
    for (uint32_t k = 1U; k < maskWordIdx; ++k) {
        out.push_back(insn[k]);
    }

    auto emitParsedMask = [&](const ParsedMemAccess& p) {
        out.push_back(p.mask);
        if (p.hasAlign) out.push_back(p.align);
        if (p.hasAvail) out.push_back(p.availScope);
        if (p.hasVis)   out.push_back(p.visScope);
    };

    if (hasSecondMask && collapseDualCopyMem) {
        // SPIR-V <= 1.3 OpCopyMemory accepts at most ONE MemoryAccess operand.
        // Preserve operands in exact SPIR-V bit order: Aligned (0x02), MakePointerAvailable (0x08), MakePointerVisible (0x10).
        ParsedMemAccess merged{};
        merged.mask = (p1.mask | p2.mask) & ~(0x02U | 0x08U | 0x10U);
        merged.hasAlign = p1.hasAlign || p2.hasAlign;
        if (p1.hasAlign && p2.hasAlign) merged.align = (p1.align < p2.align) ? p1.align : p2.align;
        else if (p1.hasAlign) merged.align = p1.align;
        else if (p2.hasAlign) merged.align = p2.align;
        if (merged.hasAlign) merged.mask |= 0x02U;

        merged.hasAvail = p1.hasAvail || p2.hasAvail;
        if (merged.hasAvail) {
            merged.availScope = p1.hasAvail ? p1.availScope : p2.availScope;
            merged.mask |= 0x08U;
        }
        merged.hasVis = p1.hasVis || p2.hasVis;
        if (merged.hasVis) {
            merged.visScope = p2.hasVis ? p2.visScope : p1.visScope;
            merged.mask |= 0x10U;
        }
        if (merged.mask != 0U) {
            emitParsedMask(merged);
        }
    } else {
        const bool emitSecond = hasSecondMask && (p2.mask != 0U || p2.hasAlign || p2.hasAvail || p2.hasVis);
        if (p1.mask != 0U || p1.hasAlign || p1.hasAvail || p1.hasVis || emitSecond) {
            emitParsedMask(p1);
        }
        if (emitSecond) {
            emitParsedMask(p2);
        }
        while (cur < wc) {
            out.push_back(insn[cur++]);
        }
    }

    const uint32_t newWc = static_cast<uint32_t>(out.size() - start);
    out[start] = (newWc << 16) | static_cast<uint32_t>(op);
    return true;
}

} // namespace detail

// Ultra-fast, zero-allocation Pass-0 pre-filter for hookedVkCreateShaderModule.
// - O(1) immediate `true` if SPIR-V header version exceeds `opts.maxSpvVersion`.
// - Otherwise walks instruction headers only (skipping operand words) so clean SPIR-V <= 1.3
//   shaders bypass hashing, mutex locking, and cache pollution completely.
static inline bool probeSpirvMayNeedDowngrade(const uint32_t* code,
                                              size_t wordCount,
                                              const SpirvDowngradeOptions& opts,
                                              SpirvDowngradeResult* resOut = nullptr) noexcept {
    if (resOut) {
        *resOut = SpirvDowngradeResult{};
    }
    if (!code || wordCount < 5U || code[0] != kSpvMagic) {
        return false;
    }
    const uint32_t origVer = code[1];
    if (resOut) {
        resOut->origVersion  = origVer;
        resOut->finalVersion = origVer;
    }
    if (origVer > opts.maxSpvVersion) {
        return true;
    }

    const bool checkSpv16 = (origVer < kSpvVer16);
    const bool checkSpv13 = (origVer <= kSpvVer13);
    size_t pos = 5U;
    while (pos < wordCount) {
        const uint32_t hdr = code[pos];
        const uint32_t wc  = hdr >> 16;
        const uint16_t op  = static_cast<uint16_t>(hdr & 0xFFFFU);
        if (wc == 0U || pos + wc > wordCount) {
            return false; // malformed SPIR-V -> let driver handle
        }
        switch (op) {
            case detail::kOpCapability:
                if (wc >= 2U) {
                    const uint32_t cap = code[pos + 1U];
                    if (cap == detail::kCapDemoteToHelperInvocation) return true;
                    if (cap == detail::kCapVulkanMemoryModel || cap == detail::kCapVulkanMemoryModelDevScope) {
                        if (!opts.allowVulkanMemMod || origVer < kSpvVer15) return true;
                    }
                }
                break;
            case detail::kOpExtension:
                if (wc >= 2U) {
                    if (!opts.allowDemoteExt &&
                        detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_EXT_demote_to_helper_invocation")) {
                        return true;
                    }
                    if (!opts.allowVulkanMemMod &&
                        detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_KHR_vulkan_memory_model")) {
                        return true;
                    }
                    if (checkSpv16 && (
                        detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_KHR_non_semantic_info") ||
                        detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_GOOGLE_hlsl_functionality1") ||
                        detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_GOOGLE_decorate_string"))) {
                        return true;
                    }
                }
                break;
            case detail::kOpExtInstImport:
                if (checkSpv16 && wc >= 3U &&
                    detail::spvLiteralStartsWith(&code[pos + 2U], wc - 2U, "NonSemantic.")) {
                    return true;
                }
                break;
            case detail::kOpMemoryModel:
                if (wc == 3U && code[pos + 2U] == detail::kMemModelVulkan) {
                    if (!opts.allowVulkanMemMod || origVer < kSpvVer15) return true;
                }
                break;
            case detail::kOpExecutionModeId:
                if (checkSpv16 && wc >= 3U && code[pos + 2U] == detail::kExecModeLocalSizeId) return true;
                break;
            case detail::kOpDecorate:
                if (checkSpv16 && wc >= 3U) {
                    const uint32_t d = code[pos + 2U];
                    if (d == detail::kDecoUserSemantic || d == detail::kDecoCounterBuffer) return true;
                }
                break;
            case detail::kOpDecorateId:
                if (checkSpv16 && wc >= 3U && code[pos + 2U] == detail::kDecoCounterBuffer) return true;
                break;
            case detail::kOpMemberDecorate:
                if (checkSpv16 && wc >= 4U && code[pos + 3U] == detail::kDecoUserSemantic) return true;
                break;
            case detail::kOpDecorateString:
            case detail::kOpMemberDecorateString:
                if (checkSpv16) return true;
                break;
            case detail::kOpTerminateInvocation:
                if (checkSpv16 && wc == 1U) return true;
                break;
            case detail::kOpDemoteToHelperInvocation:
                if (wc == 1U) return true;
                break;
            case detail::kOpCopyLogical:
                if (checkSpv13 && wc == 4U) return true;
                break;
            case detail::kOpCopyMemory:
                if (checkSpv13 && wc >= 4U && detail::copyMemoryHasSecondMask(&code[pos], wc)) return true;
                break;
            default:
                break;
        }
        pos += wc;
    }
    return false;
}

// Downgrades a SPIR-V 1.4/1.5/1.6 binary to be valid on Vulkan 1.1 / 1.2 drivers.
// Fast-path: returns false (zero writes to `out`) if module is already compatible.
static inline bool downgradeSpirvForVulkan11(const uint32_t* code,
                                             size_t wordCount,
                                             const SpirvDowngradeOptions& opts,
                                             std::vector<uint32_t>& out,
                                             SpirvDowngradeResult* resOut = nullptr) {
    SpirvDowngradeResult res{};
    if (!code || wordCount < 5U || code[0] != kSpvMagic) {
        if (resOut) *resOut = res;
        return false;
    }

    const uint32_t origVer = code[1];
    res.origVersion = origVer;
    res.finalVersion = origVer;

    // Pass 0: Zero-allocation linear validation & feature probe.
    // Clean shaders (e.g. native SPIR-V <= 1.3 without VMM/Demote/etc.) exit with 0 heap allocations.
    size_t pos = 5U;
    bool hasEntryNonIoCandidate = false;
    bool hasTerminate           = false;
    bool hasDemoteCap           = false;
    bool hasDemoteOp            = false;
    bool hasDemoteExt           = false;
    bool hasVulkanMemMod        = false;
    bool hasVmmCap              = false;
    bool hasVmmExt              = false;
    bool hasLocalSizeId         = false;
    bool hasHlslDeco            = false;
    bool hasGoogleExt           = false;
    bool hasRwDeco              = false;
    bool hasNonSem              = false;
    bool hasCopyLogical         = false;
    bool hasCopyMemDualMask     = false;
    bool hasBarrier             = false;
    bool hasLoopMerge           = false;
    bool needDemoteSplit        = false;
    bool needKillHelperFn       = false;

    uint32_t voidTypeId         = 0U;
    uint32_t voidFnTypeId       = 0U;
    uint32_t boolTypeId         = 0U;
    uint32_t constTrueId        = 0U;
    size_t   firstFuncPos       = wordCount;
    size_t   lastCapEndPos      = 5U;

    while (pos < wordCount) {
        const uint32_t hdr = code[pos];
        const uint32_t wc  = hdr >> 16;
        const uint16_t op  = static_cast<uint16_t>(hdr & 0xFFFFU);
        if (wc == 0U || pos + wc > wordCount) {
            if (resOut) *resOut = res;
            return false; // malformed SPIR-V -> let driver handle as-is
        }

        if (op == detail::kOpCapability && wc >= 2U) {
            lastCapEndPos = pos + wc;
            const uint32_t cap = code[pos + 1U];
            if (cap == detail::kCapDemoteToHelperInvocation) hasDemoteCap = true;
            else if (cap == detail::kCapVulkanMemoryModel || cap == detail::kCapVulkanMemoryModelDevScope) hasVmmCap = true;
        } else if (op == detail::kOpExtension && wc >= 2U) {
            if (detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_EXT_demote_to_helper_invocation")) {
                hasDemoteExt = true;
            } else if (detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_KHR_vulkan_memory_model")) {
                hasVmmExt = true;
            } else if (detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_KHR_non_semantic_info")) {
                hasNonSem = true;
            } else if (detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_GOOGLE_hlsl_functionality1") ||
                       detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_GOOGLE_decorate_string")) {
                hasGoogleExt = true;
            }
        } else if (op == detail::kOpExtInstImport && wc >= 3U) {
            if (detail::spvLiteralStartsWith(&code[pos + 2U], wc - 2U, "NonSemantic.")) {
                hasNonSem = true;
            }
        } else if (op == detail::kOpMemoryModel && wc == 3U) {
            if (code[pos + 2U] == detail::kMemModelVulkan) {
                hasVulkanMemMod = true;
            }
        } else if (op == detail::kOpEntryPoint && wc >= 4U) {
            hasEntryNonIoCandidate = true;
        } else if (op == detail::kOpExecutionModeId && wc >= 3U) {
            if (code[pos + 2U] == detail::kExecModeLocalSizeId) hasLocalSizeId = true;
        } else if (op == detail::kOpTypeVoid && wc == 2U) {
            if (voidTypeId == 0U) voidTypeId = code[pos + 1U];
        } else if (op == detail::kOpTypeFunction && wc == 3U) {
            if (voidFnTypeId == 0U && voidTypeId != 0U && code[pos + 2U] == voidTypeId) {
                voidFnTypeId = code[pos + 1U];
            }
        } else if (op == detail::kOpTypeBool && wc == 2U) {
            if (boolTypeId == 0U) boolTypeId = code[pos + 1U];
        } else if (op == detail::kOpConstantTrue && wc == 3U) {
            if (constTrueId == 0U) constTrueId = code[pos + 2U];
        } else if (op == detail::kOpFunction) {
            if (firstFuncPos == wordCount) firstFuncPos = pos;
        } else if (op == detail::kOpDecorate && wc >= 3U) {
            const uint32_t d = code[pos + 2U];
            if (d == detail::kDecoUserSemantic || d == detail::kDecoCounterBuffer) {
                hasHlslDeco = true;
            } else if (d == detail::kDecoNonWritable || d == detail::kDecoNonReadable) {
                hasRwDeco = true;
            }
        } else if (op == detail::kOpDecorateId && wc >= 3U) {
            if (code[pos + 2U] == detail::kDecoCounterBuffer) {
                hasHlslDeco = true;
            }
        } else if (op == detail::kOpMemberDecorate && wc >= 4U) {
            if (code[pos + 3U] == detail::kDecoUserSemantic) {
                hasHlslDeco = true;
            }
        } else if (op == detail::kOpDecorateString || op == detail::kOpMemberDecorateString) {
            hasHlslDeco = true;
        } else if (op == detail::kOpLoopMerge && wc >= 4U) {
            hasLoopMerge = true;
        } else if (op == detail::kOpTerminateInvocation && wc == 1U) {
            hasTerminate = true;
        } else if (op == detail::kOpDemoteToHelperInvocation && wc == 1U) {
            hasDemoteOp = true;
        } else if (op == detail::kOpCopyLogical && wc == 4U) {
            hasCopyLogical = true;
        } else if (op == detail::kOpCopyMemory && wc >= 4U) {
            if (detail::copyMemoryHasSecondMask(&code[pos], wc)) {
                hasCopyMemDualMask = true;
            }
        } else if (!hasBarrier) {
            uint32_t s1 = 0U, s2 = 0U;
            if (detail::getMemSemanticsWordIndices(op, wc, s1, s2)) {
                hasBarrier = true;
            }
        }
        pos += wc;
    }

    const uint32_t targetVer        = (origVer > opts.maxSpvVersion) ? opts.maxSpvVersion : origVer;
    const bool downgradeVer         = (targetVer < origVer);
    const bool filterEntryPoint     = (origVer >= kSpvVer14) && (targetVer <= kSpvVer13) && hasEntryNonIoCandidate;
    const bool rewriteTerminate     = (targetVer < kSpvVer16) && hasTerminate;
    const bool needAddDemoteExt     = (targetVer < kSpvVer16) && opts.allowDemoteExt && (hasDemoteCap || hasDemoteOp) && !hasDemoteExt;
    const bool replaceDemoteKill    = !opts.allowDemoteExt && (hasDemoteCap || hasDemoteOp || hasDemoteExt);
    const bool downgradeMemModel    = !opts.allowVulkanMemMod && (hasVulkanMemMod || hasVmmCap || hasVmmExt);
    const bool needAddVmmExt        = (targetVer < kSpvVer15) && opts.allowVulkanMemMod && (hasVulkanMemMod || hasVmmCap) && !hasVmmExt;
    const bool rewriteLocalSizeId   = (targetVer < kSpvVer16) && hasLocalSizeId;
    const bool stripHlslDecos       = (targetVer < kSpvVer16) && (hasHlslDeco || hasGoogleExt);
    const bool checkRwDecos         = (origVer >= kSpvVer14) && (targetVer <= kSpvVer13) && hasRwDeco;
    const bool stripSpv14Decos      = stripHlslDecos || checkRwDecos;
    const bool stripNonSem          = (targetVer < kSpvVer16) && hasNonSem;
    const bool rewriteCopyLogical   = (targetVer <= kSpvVer13) && hasCopyLogical;
    const bool collapseDualCopyMem  = (targetVer <= kSpvVer13) && hasCopyMemDualMask;

    // Fast-path exit with 0 heap allocations if no downgrade rule applies at all
    const bool maybeChange = downgradeVer || filterEntryPoint || rewriteTerminate ||
                             needAddDemoteExt || replaceDemoteKill || downgradeMemModel ||
                             needAddVmmExt || rewriteLocalSizeId || stripSpv14Decos || stripNonSem ||
                             rewriteCopyLogical || collapseDualCopyMem;
    if (!maybeChange) {
        if (resOut) *resOut = res;
        return false;
    }

    // Pass 1: Lazily populate ONLY the lookup maps needed by active rewrite rules
    const bool needVarStorage      = filterEntryPoint || checkRwDecos;
    const bool needConstU32        = rewriteLocalSizeId || rewriteCopyLogical;
    const bool needBarrierSem      = downgradeMemModel && hasBarrier;
    const bool needCopyLogicalMaps = rewriteCopyLogical;
    const bool needNonSemImports   = stripNonSem;

    // OpVariable id -> StorageClass+1 (0 = absent): thread_local flat ID-indexed table (no per-shader node allocs)
    struct VarStorageTable {
        std::vector<uint32_t>* v;
        void set(uint32_t id, uint32_t sc) {
            if (id >= v->size()) { if (id >= (1U << 24)) return; v->resize(static_cast<size_t>(id) + 1U, 0U); }
            (*v)[id] = sc + 1U;
        }
        bool has(uint32_t id) const { return id < v->size() && (*v)[id] != 0U; }
        uint32_t get(uint32_t id) const { return (*v)[id] - 1U; }
    };
    static thread_local std::vector<uint32_t> tlVarStorage;
    tlVarStorage.assign(needVarStorage ? static_cast<size_t>(code[3] < (1U << 24) ? code[3] : 0U) : 0U, 0U);
    VarStorageTable varStorage{ &tlVarStorage };
    std::unordered_map<uint32_t, uint32_t> idType;       // resultId -> resultType (only if rewriteCopyLogical)
    std::unordered_map<uint32_t, uint32_t> constU32;     // OpConstant id -> literal word 0
    std::unordered_map<uint32_t, detail::ConstIntInfo> constIntInfo; // 32-bit OpConstant id -> {typeId, val}
    std::unordered_map<uint32_t, detail::CompositeTypeInfo> compTypes;
    std::unordered_set<uint32_t> barrierSemIds;          // OpMemoryBarrier / OpControlBarrier semantics const IDs
    std::unordered_set<uint32_t> nonSemImports;          // OpExtInstImport ids for NonSemantic.*

    const bool needFuncScan = needCopyLogicalMaps || needBarrierSem;
    const size_t scanLimit  = needFuncScan ? wordCount : firstFuncPos;
    if (needVarStorage || needConstU32 || needBarrierSem || needCopyLogicalMaps || needNonSemImports) {
        pos = 5U;
        while (pos < scanLimit) {
            const uint32_t hdr = code[pos];
            const uint32_t wc  = hdr >> 16;
            const uint16_t op  = static_cast<uint16_t>(hdr & 0xFFFFU);
            if (pos < firstFuncPos) {
                if (needNonSemImports && op == detail::kOpExtInstImport && wc >= 3U) {
                    if (detail::spvLiteralStartsWith(&code[pos + 2U], wc - 2U, "NonSemantic.")) {
                        nonSemImports.insert(code[pos + 1U]);
                    }
                } else if (op == detail::kOpVariable && wc >= 4U) {
                    if (needVarStorage) varStorage.set(code[pos + 2U], code[pos + 3U]);
                    if (needCopyLogicalMaps) idType[code[pos + 2U]] = code[pos + 1U];
                } else if (op == detail::kOpConstant && wc >= 4U) {
                    if (needConstU32) constU32[code[pos + 2U]] = code[pos + 3U];
                    if (needBarrierSem && wc == 4U) {
                        constIntInfo[code[pos + 2U]] = { code[pos + 1U], code[pos + 3U] };
                    }
                    if (needCopyLogicalMaps) idType[code[pos + 2U]] = code[pos + 1U];
                } else if (needCopyLogicalMaps) {
                    if ((op == detail::kOpConstantComposite && wc >= 3U) ||
                        (op == detail::kOpConstantNull && wc == 3U) ||
                        (op == detail::kOpSpecConstant && wc >= 4U) ||
                        (op == detail::kOpSpecConstantComposite && wc >= 3U) ||
                        (op == detail::kOpUndef && wc == 3U)) {
                        idType[code[pos + 2U]] = code[pos + 1U];
                    } else if (op == detail::kOpTypeVector && wc == 4U) {
                        detail::CompositeTypeInfo ti{};
                        ti.kind = detail::kOpTypeVector;
                        ti.elemType = code[pos + 2U];
                        ti.countOrId = code[pos + 3U];
                        compTypes[code[pos + 1U]] = std::move(ti);
                    } else if (op == detail::kOpTypeMatrix && wc == 4U) {
                        detail::CompositeTypeInfo ti{};
                        ti.kind = detail::kOpTypeMatrix;
                        ti.elemType = code[pos + 2U];
                        ti.countOrId = code[pos + 3U];
                        compTypes[code[pos + 1U]] = std::move(ti);
                    } else if (op == detail::kOpTypeArray && wc == 4U) {
                        detail::CompositeTypeInfo ti{};
                        ti.kind = detail::kOpTypeArray;
                        ti.elemType = code[pos + 2U];
                        ti.countOrId = code[pos + 3U];
                        compTypes[code[pos + 1U]] = std::move(ti);
                    } else if (op == detail::kOpTypeStruct && wc >= 2U) {
                        detail::CompositeTypeInfo ti{};
                        ti.kind = detail::kOpTypeStruct;
                        ti.members.assign(code + pos + 2U, code + pos + wc);
                        compTypes[code[pos + 1U]] = std::move(ti);
                    }
                }
            } else {
                if (needBarrierSem) {
                    uint32_t s1 = 0U, s2 = 0U;
                    if (detail::getMemSemanticsWordIndices(op, wc, s1, s2)) {
                        barrierSemIds.insert(code[pos + s1]);
                        if (s2 != 0U) barrierSemIds.insert(code[pos + s2]);
                    }
                }
                if (needCopyLogicalMaps && wc >= 3U) {
                    if (op == detail::kOpUndef || op == detail::kOpVariable || op == detail::kOpLoad ||
                        op == detail::kOpVectorShuffle || op == detail::kOpCopyObject ||
                        op == detail::kOpCopyLogical || op == detail::kOpPhi ||
                        op == detail::kOpFunctionParameter || op == detail::kOpFunctionCall ||
                        op == detail::kOpCompositeConstruct || op == detail::kOpCompositeExtract ||
                        op == detail::kOpCompositeInsert || op == detail::kOpSelect) {
                        idType[code[pos + 2U]] = code[pos + 1U];
                    }
                }
            }
            pos += wc;
        }
    }

    // Quick check if ANY actual transformation is required
    bool actuallyFilterEntry = false;
    if (filterEntryPoint) {
        size_t p = 5U;
        while (p < firstFuncPos) {
            const uint32_t wc = code[p] >> 16;
            const uint16_t op = static_cast<uint16_t>(code[p] & 0xFFFFU);
            if (op == detail::kOpEntryPoint && wc >= 4U) {
                uint32_t nameEnd = 3U;
                while (nameEnd < wc && !detail::spvWordHasNull(code[p + nameEnd])) ++nameEnd;
                if (nameEnd < wc) ++nameEnd;
                for (uint32_t k = nameEnd; k < wc; ++k) {
                    const uint32_t vid = code[p + k];
                    if (varStorage.has(vid) &&
                        varStorage.get(vid) != detail::kStorageInput &&
                        varStorage.get(vid) != detail::kStorageOutput) {
                        actuallyFilterEntry = true;
                        break;
                    }
                }
            }
            if (actuallyFilterEntry) break;
            p += wc;
        }
    }

    bool actuallyStripDeco = stripHlslDecos;
    if (!actuallyStripDeco && checkRwDecos) {
        size_t p = 5U;
        while (p < firstFuncPos) {
            const uint32_t wc = code[p] >> 16;
            const uint16_t op = static_cast<uint16_t>(code[p] & 0xFFFFU);
            if (op == detail::kOpDecorate && wc >= 3U) {
                const uint32_t tid = code[p + 1U];
                const uint32_t d   = code[p + 2U];
                if (d == detail::kDecoNonWritable || d == detail::kDecoNonReadable) {
                    if (varStorage.has(tid) && varStorage.get(tid) == detail::kStorageStorageBuffer) {
                        actuallyStripDeco = true;
                        break;
                    }
                }
            }
            p += wc;
        }
    }

    std::unordered_set<uint32_t> noSplitDemoteBlocks;
    if (replaceDemoteKill && hasDemoteOp) {
        if (hasLoopMerge) {
            struct LoopInfo { uint32_t hdr; uint32_t merge; uint32_t cont; };
            std::vector<LoopInfo> loops;
            std::unordered_map<uint32_t, std::vector<uint32_t>> blkSuccs;
            uint32_t scanLbl = 0U;
            size_t p = firstFuncPos;
            while (p < wordCount) {
                const uint32_t wc = code[p] >> 16;
                const uint16_t op = static_cast<uint16_t>(code[p] & 0xFFFFU);
                if (op == detail::kOpLabel && wc == 2U) {
                    scanLbl = code[p + 1U];
                } else if (op == detail::kOpLoopMerge && wc >= 4U && scanLbl != 0U) {
                    loops.push_back({ scanLbl, code[p + 1U], code[p + 2U] });
                    noSplitDemoteBlocks.insert(scanLbl); // loop header: never split with OpSelectionMerge
                } else if (scanLbl != 0U) {
                    if (op == detail::kOpBranch && wc == 2U) {
                        blkSuccs[scanLbl].push_back(code[p + 1U]);
                    } else if (op == detail::kOpBranchConditional && wc >= 4U) {
                        blkSuccs[scanLbl].push_back(code[p + 2U]);
                        blkSuccs[scanLbl].push_back(code[p + 3U]);
                    } else if (op == detail::kOpSwitch && wc >= 3U) {
                        blkSuccs[scanLbl].push_back(code[p + 2U]);
                        for (uint32_t k = 4U; k < wc; k += 2U) {
                            blkSuccs[scanLbl].push_back(code[p + k]);
                        }
                    }
                }
                p += wc;
            }
            // Also protect loop continue constructs (OpKill inside a continue block breaks structural post-dominance)
            for (const auto& lp : loops) {
                if (lp.cont == 0U || lp.cont == lp.hdr || lp.cont == lp.merge) continue;
                std::vector<uint32_t> stack;
                stack.push_back(lp.cont);
                while (!stack.empty()) {
                    uint32_t cur = stack.back();
                    stack.pop_back();
                    if (cur == lp.hdr || cur == lp.merge) continue;
                    if (!noSplitDemoteBlocks.insert(cur).second) continue;
                    auto it = blkSuccs.find(cur);
                    if (it != blkSuccs.end()) {
                        for (uint32_t nxt : it->second) {
                            if (nxt != lp.hdr && nxt != lp.merge && !noSplitDemoteBlocks.count(nxt)) {
                                stack.push_back(nxt);
                            }
                        }
                    }
                }
            }
        }

        uint32_t scanLbl = 0U;
        bool scanBlockNoSplit = false;
        size_t p = firstFuncPos;
        while (p < wordCount) {
            const uint32_t wc = code[p] >> 16;
            const uint16_t op = static_cast<uint16_t>(code[p] & 0xFFFFU);
            if (op == detail::kOpLabel && wc == 2U) {
                scanLbl = code[p + 1U];
                // noSplitDemoteBlocks already contains every loop header (inserted on OpLoopMerge above)
                scanBlockNoSplit = (noSplitDemoteBlocks.count(scanLbl) != 0U);
            } else if (op == detail::kOpDemoteToHelperInvocation && wc == 1U) {
                const size_t nextP = p + wc;
                uint16_t nextOp = 0;
                if (nextP < wordCount) nextOp = static_cast<uint16_t>(code[nextP] & 0xFFFFU);
                if (!detail::isDirectFuncExitOp(nextOp)) {
                    if (scanBlockNoSplit) {
                        needKillHelperFn = true;
                    } else {
                        needDemoteSplit = true;
                    }
                    if (needKillHelperFn && needDemoteSplit) break;
                }
            }
            p += wc;
        }
    }

    const bool anyChange = downgradeVer || actuallyFilterEntry || rewriteTerminate ||
                           needAddDemoteExt || replaceDemoteKill || downgradeMemModel ||
                           needAddVmmExt || rewriteLocalSizeId || actuallyStripDeco || stripNonSem ||
                           rewriteCopyLogical || collapseDualCopyMem;
    if (!anyChange) {
        if (resOut) *resOut = res;
        return false;
    }

    // Pass 2: Emit cleanly transformed SPIR-V module
    out.clear();
    out.reserve(wordCount + 32U);
    out.push_back(code[0]);       // magic
    out.push_back(targetVer);     // downgraded version
    out.push_back(code[2]);       // generator
    out.push_back(code[3]);       // bound (updated at end if new IDs allocated)
    out.push_back(code[4]);       // schema
    res.finalVersion = targetVer;

    uint32_t nextBound = code[3];
    uint32_t allocVoidId   = voidTypeId;
    uint32_t allocVoidFnId = voidFnTypeId;
    uint32_t allocBoolId   = boolTypeId;
    uint32_t allocTrueId   = constTrueId;
    uint32_t killHelperFnId  = 0U;
    uint32_t killHelperLblId = 0U;
    bool insertedDemoteExt = false;
    bool insertedVmmExt = false;
    bool insertedPreFuncDefs = false;
    size_t outFirstFuncPos = 0U;

    // Pre-plan sanitized OpConstant IDs for barrier MemorySemantics when downgrading VMM -> GLSL450
    std::unordered_map<uint32_t, uint32_t> barrierSemRemap; // origSemConstId -> newSanitizedConstId
    struct NewConstDef {
        uint32_t typeId;
        uint32_t id;
        uint32_t value;
    };
    std::vector<NewConstDef> newBarrierConsts;
    if (downgradeMemModel && !barrierSemIds.empty()) {
        for (uint32_t semId : barrierSemIds) {
            auto it = constIntInfo.find(semId);
            if (it != constIntInfo.end() && (it->second.value & detail::kVmmBarrierSemBits) != 0U) {
                const uint32_t newId = nextBound++;
                barrierSemRemap[semId] = newId;
                newBarrierConsts.push_back({ it->second.typeId, newId, it->second.value & ~detail::kVmmBarrierSemBits });
            }
        }
    }

    uint32_t curLabel = 0U;
    bool     curBlockNoSplit = false;
    std::unordered_map<uint32_t, uint32_t> labelRemap; // oldBlockEndLabel -> contLabel

    pos = 5U;
    while (pos < wordCount) {
        // Insert required SPV extensions right after last OpCapability (SPIR-V section 2.4)
        if (pos == lastCapEndPos) {
            if (needAddDemoteExt && !insertedDemoteExt) {
                detail::appendSpvStringInsn(out, detail::kOpExtension, "SPV_EXT_demote_to_helper_invocation");
                insertedDemoteExt = true;
                ++res.addedDemoteExt;
            }
            if (needAddVmmExt && !insertedVmmExt) {
                detail::appendSpvStringInsn(out, detail::kOpExtension, "SPV_KHR_vulkan_memory_model");
                insertedVmmExt = true;
            }
        }

        // Insert new global types/constants right before first OpFunction (demote CFG split / kill helper / barrier semantics)
        if (!insertedPreFuncDefs && pos == firstFuncPos) {
            if (needDemoteSplit) {
                if (allocBoolId == 0U) {
                    allocBoolId = nextBound++;
                    out.push_back((2U << 16) | detail::kOpTypeBool);
                    out.push_back(allocBoolId);
                }
                if (allocTrueId == 0U) {
                    allocTrueId = nextBound++;
                    out.push_back((3U << 16) | detail::kOpConstantTrue);
                    out.push_back(allocBoolId);
                    out.push_back(allocTrueId);
                }
            }
            if (needKillHelperFn) {
                if (allocVoidId == 0U) {
                    allocVoidId = nextBound++;
                    out.push_back((2U << 16) | detail::kOpTypeVoid);
                    out.push_back(allocVoidId);
                }
                if (allocVoidFnId == 0U) {
                    allocVoidFnId = nextBound++;
                    out.push_back((3U << 16) | detail::kOpTypeFunction);
                    out.push_back(allocVoidFnId);
                    out.push_back(allocVoidId);
                }
                killHelperFnId  = nextBound++;
                killHelperLblId = nextBound++;
            }
            for (const auto& nc : newBarrierConsts) {
                out.push_back((4U << 16) | detail::kOpConstant);
                out.push_back(nc.typeId);
                out.push_back(nc.id);
                out.push_back(nc.value);
            }
            insertedPreFuncDefs = true;
        }

        if (pos == firstFuncPos && outFirstFuncPos == 0U) {
            outFirstFuncPos = out.size();
        }

        const uint32_t hdr = code[pos];
        const uint32_t wc  = hdr >> 16;
        const uint16_t op  = static_cast<uint16_t>(hdr & 0xFFFFU);

        // 1. Capabilities
        if (op == detail::kOpCapability && wc >= 2U) {
            const uint32_t cap = code[pos + 1U];
            if (replaceDemoteKill && cap == detail::kCapDemoteToHelperInvocation) {
                pos += wc;
                continue;
            }
            if (downgradeMemModel &&
                (cap == detail::kCapVulkanMemoryModel || cap == detail::kCapVulkanMemoryModelDevScope)) {
                pos += wc;
                continue;
            }
        }

        // 2. Extensions
        if (op == detail::kOpExtension && wc >= 2U) {
            if (replaceDemoteKill && detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_EXT_demote_to_helper_invocation")) {
                pos += wc;
                continue;
            }
            if (downgradeMemModel && detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_KHR_vulkan_memory_model")) {
                pos += wc;
                continue;
            }
            if (stripNonSem && detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_KHR_non_semantic_info")) {
                ++res.strippedNonSem;
                pos += wc;
                continue;
            }
            if (stripHlslDecos &&
                (detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_GOOGLE_hlsl_functionality1") ||
                 detail::spvLiteralEquals(&code[pos + 1U], wc - 1U, "SPV_GOOGLE_decorate_string"))) {
                ++res.strippedGoogleExts;
                pos += wc;
                continue;
            }
        }

        // 3. NonSemantic debug ExtInstImport / ExtInst
        if (stripNonSem && op == detail::kOpExtInstImport && wc >= 3U && nonSemImports.count(code[pos + 1U])) {
            ++res.strippedNonSem;
            pos += wc;
            continue;
        }
        if (stripNonSem && op == detail::kOpExtInst && wc >= 5U && nonSemImports.count(code[pos + 3U])) {
            ++res.strippedNonSem;
            pos += wc;
            continue;
        }

        // 4. OpMemoryModel Logical Vulkan -> Logical GLSL450
        if (downgradeMemModel && op == detail::kOpMemoryModel && wc == 3U && code[pos + 2U] == detail::kMemModelVulkan) {
            out.push_back(hdr);
            out.push_back(code[pos + 1U]);
            out.push_back(detail::kMemModelGLSL450);
            ++res.downgradedMemMod;
            pos += wc;
            continue;
        }

        // 5. OpEntryPoint interface filtering for SPIR-V <= 1.3 (keep Input=1 and Output=3 only)
        if (actuallyFilterEntry && op == detail::kOpEntryPoint && wc >= 4U) {
            uint32_t nameEnd = 3U;
            while (nameEnd < wc && !detail::spvWordHasNull(code[pos + nameEnd])) ++nameEnd;
            if (nameEnd < wc) ++nameEnd;
            const size_t startIdx = out.size();
            out.push_back(0U); // placeholder header
            for (uint32_t k = 1U; k < nameEnd; ++k) {
                out.push_back(code[pos + k]);
            }
            for (uint32_t k = nameEnd; k < wc; ++k) {
                const uint32_t id = code[pos + k];
                if (varStorage.has(id) &&
                    varStorage.get(id) != detail::kStorageInput &&
                    varStorage.get(id) != detail::kStorageOutput) {
                    ++res.strippedEntryVars;
                    continue;
                }
                out.push_back(id);
            }
            const uint32_t newWc = static_cast<uint32_t>(out.size() - startIdx);
            out[startIdx] = (newWc << 16) | detail::kOpEntryPoint;
            pos += wc;
            continue;
        }

        // 6. OpExecutionModeId LocalSizeId -> OpExecutionMode LocalSize (if all 3 dims are OpConstant)
        if (rewriteLocalSizeId && op == detail::kOpExecutionModeId && wc == 6U &&
            code[pos + 2U] == detail::kExecModeLocalSizeId) {
            auto ix = constU32.find(code[pos + 3U]);
            auto iy = constU32.find(code[pos + 4U]);
            auto iz = constU32.find(code[pos + 5U]);
            if (ix != constU32.end() && iy != constU32.end() && iz != constU32.end()) {
                out.push_back((6U << 16) | detail::kOpExecutionMode);
                out.push_back(code[pos + 1U]);
                out.push_back(detail::kExecModeLocalSize);
                out.push_back(ix->second);
                out.push_back(iy->second);
                out.push_back(iz->second);
                ++res.rewrittenLocalSz;
                pos += wc;
                continue;
            }
        }

        // 7. OpDecorate / OpDecorateId / OpMemberDecorate / OpDecorateString SPIR-V 1.4+ & HLSL stripping
        if (actuallyStripDeco) {
            if (op == detail::kOpDecorate && wc >= 3U) {
                const uint32_t tid = code[pos + 1U];
                const uint32_t d   = code[pos + 2U];
                if (stripHlslDecos && (d == detail::kDecoUserSemantic || d == detail::kDecoCounterBuffer)) {
                    ++res.strippedDecos;
                    pos += wc;
                    continue;
                }
                if (checkRwDecos && (d == detail::kDecoNonWritable || d == detail::kDecoNonReadable)) {
                    if (varStorage.has(tid) && varStorage.get(tid) == detail::kStorageStorageBuffer) {
                        ++res.strippedDecos;
                        pos += wc;
                        continue;
                    }
                }
            } else if (stripHlslDecos && op == detail::kOpDecorateId && wc >= 3U) {
                if (code[pos + 2U] == detail::kDecoCounterBuffer) {
                    ++res.strippedDecos;
                    pos += wc;
                    continue;
                }
            } else if (stripHlslDecos && op == detail::kOpMemberDecorate && wc >= 4U) {
                if (code[pos + 3U] == detail::kDecoUserSemantic) {
                    ++res.strippedDecos;
                    pos += wc;
                    continue;
                }
            } else if (stripHlslDecos &&
                       (op == detail::kOpDecorateString || op == detail::kOpMemberDecorateString)) {
                ++res.strippedDecos;
                pos += wc;
                continue;
            }
        }

        // 8. Track basic block labels inside functions
        if (op == detail::kOpLabel && wc == 2U) {
            curLabel = code[pos + 1U];
            curBlockNoSplit = (replaceDemoteKill && hasDemoteOp) &&
                              (noSplitDemoteBlocks.count(curLabel) != 0U);
        }

        // 9. OpLoad / OpStore / OpCopyMemory VMM operand bit stripping & SPIR-V 1.3 dual-mask collapse,
        //    plus OpMemoryBarrier / OpControlBarrier VMM MemorySemantics sanitization
        if (downgradeMemModel || collapseDualCopyMem) {
            if (downgradeMemModel && op == detail::kOpLoad && wc >= 5U) {
                if (detail::emitStrippedMemOp(out, &code[pos], wc, op, 4U, true, false)) ++res.downgradedMemMod;
                pos += wc;
                continue;
            }
            if (downgradeMemModel && op == detail::kOpStore && wc >= 4U) {
                if (detail::emitStrippedMemOp(out, &code[pos], wc, op, 3U, true, false)) ++res.downgradedMemMod;
                pos += wc;
                continue;
            }
            if (op == detail::kOpCopyMemory && wc >= 4U) {
                if (detail::emitStrippedMemOp(out, &code[pos], wc, op, 3U, downgradeMemModel, collapseDualCopyMem)) {
                    ++res.downgradedMemMod;
                }
                pos += wc;
                continue;
            }
            if (downgradeMemModel && !barrierSemRemap.empty()) {
                uint32_t s1 = 0U, s2 = 0U;
                if (detail::getMemSemanticsWordIndices(op, wc, s1, s2)) {
                    auto it1 = barrierSemRemap.find(code[pos + s1]);
                    auto it2 = (s2 != 0U) ? barrierSemRemap.find(code[pos + s2]) : barrierSemRemap.end();
                    if (it1 != barrierSemRemap.end() || it2 != barrierSemRemap.end()) {
                        for (uint32_t k = 0U; k < wc; ++k) {
                            uint32_t w = code[pos + k];
                            if (k == s1 && it1 != barrierSemRemap.end()) w = it1->second;
                            else if (s2 != 0U && k == s2 && it2 != barrierSemRemap.end()) w = it2->second;
                            out.push_back(w);
                        }
                        ++res.downgradedMemMod;
                        pos += wc;
                        continue;
                    }
                }
            }
        }

        // 10. OpTerminateInvocation -> OpKill
        if (rewriteTerminate && op == detail::kOpTerminateInvocation && wc == 1U) {
            out.push_back((1U << 16) | detail::kOpKill);
            ++res.rewrittenTerminates;
            pos += wc;
            continue;
        }

        // 11. OpDemoteToHelperInvocation -> OpKill (direct before func exit, or CFG-preserving structured split)
        if (replaceDemoteKill && op == detail::kOpDemoteToHelperInvocation && wc == 1U) {
            const size_t nextP = pos + wc;
            uint16_t nextOp = 0;
            uint32_t nextWc = 0;
            if (nextP < wordCount) {
                nextWc = code[nextP] >> 16;
                nextOp = static_cast<uint16_t>(code[nextP] & 0xFFFFU);
            }
            if (detail::isDirectFuncExitOp(nextOp) && nextWc > 0U && nextP + nextWc <= wordCount) {
                out.push_back((1U << 16) | detail::kOpKill);
                ++res.rewrittenDemotes;
                pos = nextP + nextWc; // drop trailing redundant exit terminator in same block
                continue;
            } else if (curBlockNoSplit && killHelperFnId != 0U) {
                // Loop-header or continue-construct block: NEVER split with OpSelectionMerge
                // (splitting displaces OpLoopMerge or breaks continue structural post-dominance).
                // Call a tiny helper function containing OpKill to preserve structured CFG verbatim.
                const uint32_t callResId = nextBound++;
                out.push_back((4U << 16) | detail::kOpFunctionCall);
                out.push_back(allocVoidId);
                out.push_back(callResId);
                out.push_back(killHelperFnId);
                ++res.rewrittenDemotes;
                pos += wc;
                continue;
            } else {
                const uint32_t killLbl = nextBound++;
                const uint32_t contLbl = nextBound++;
                out.push_back((3U << 16) | detail::kOpSelectionMerge);
                out.push_back(contLbl);
                out.push_back(0U); // SelectionControl::None
                out.push_back((4U << 16) | detail::kOpBranchConditional);
                out.push_back(allocTrueId);
                out.push_back(killLbl);
                out.push_back(contLbl);
                out.push_back((2U << 16) | detail::kOpLabel);
                out.push_back(killLbl);
                out.push_back((1U << 16) | detail::kOpKill);
                out.push_back((2U << 16) | detail::kOpLabel);
                out.push_back(contLbl);
                if (curLabel != 0U) {
                    labelRemap[curLabel] = contLbl;
                }
                curLabel = contLbl;
                ++res.rewrittenDemotes;
                pos += wc;
                continue;
            }
        }

        // 12. OpCopyLogical -> OpCopyObject (same type) or recursive OpCompositeExtract + OpCompositeConstruct
        if (rewriteCopyLogical && op == detail::kOpCopyLogical && wc == 4U) {
            auto it = idType.find(code[pos + 3U]);
            if (it != idType.end() &&
                detail::emitLoweredCopyLogical(out, code[pos + 1U], code[pos + 2U], it->second, code[pos + 3U],
                                               nextBound, compTypes, constU32, 0)) {
                ++res.rewrittenCopyLog;
                pos += wc;
                continue;
            }
            // Never silently emit illegal SPIR-V 1.4+ OpCopyLogical (opcode 400) into a SPIR-V 1.3 module!
            out.clear();
            res = SpirvDowngradeResult{};
            res.origVersion = origVer;
            res.finalVersion = origVer;
            if (resOut) *resOut = res;
            return false;
        }

        // Default: copy instruction verbatim
        out.insert(out.end(), code + pos, code + pos + wc);
        pos += wc;
    }

    // Append OpKill helper function definition (Section 2.4 #11: Function Definitions) when needed
    // for loop-header or continue-construct OpDemoteToHelperInvocation lowering.
    if (needKillHelperFn && killHelperFnId != 0U) {
        out.push_back((5U << 16) | detail::kOpFunction);
        out.push_back(allocVoidId);
        out.push_back(killHelperFnId);
        out.push_back(0U); // FunctionControl::None
        out.push_back(allocVoidFnId);
        out.push_back((2U << 16) | detail::kOpLabel);
        out.push_back(killHelperLblId);
        out.push_back((1U << 16) | detail::kOpKill);
        out.push_back((1U << 16) | detail::kOpFunctionEnd);
    }

    // Update OpPhi parent labels if any block was split by demote-to-kill
    if (!labelRemap.empty() && outFirstFuncPos > 0U) {
        size_t p = outFirstFuncPos;
        while (p < out.size()) {
            const uint32_t wc = out[p] >> 16;
            const uint16_t op = static_cast<uint16_t>(out[p] & 0xFFFFU);
            if (op == detail::kOpPhi && wc >= 5U) {
                for (uint32_t k = 4U; k < wc; k += 2U) {
                    uint32_t lbl = out[p + k];
                    for (int guard = 0; guard < 16; ++guard) {
                        auto it = labelRemap.find(lbl);
                        if (it == labelRemap.end()) break;
                        lbl = it->second;
                    }
                    out[p + k] = lbl;
                }
            }
            p += wc;
        }
    }

    out[3] = nextBound;
    res.modified = true;
    if (resOut) *resOut = res;
    return true;
}

} // namespace d4vk11
