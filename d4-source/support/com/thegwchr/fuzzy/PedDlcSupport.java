package com.thegwchr.fuzzy;

import android.content.Context;
import android.util.Log;
import com.d4trainer.plus.OpenIVModSync;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.Inflater;

/**
 * Shared support for custom/addon GTA V ped DLC packs:
 * 1. Authoritative stock Rockstar DLC pack & vanilla ped model filters (shared with PedModScanner).
 * 2. Shallow-path-first sorting for loose archive imports so default textures win over optional subfolders.
 * 3. Automatic CPedModelInfo__InitDataList (peds.meta / PED_METADATA_FILE) generation in buildUniversalGtaDlcPack.
 * 4. Fast (<1ms no-op) one-shot auto-repair of legacy _AUTOGEN addon-ped dlc.rpf packs missing peds.meta.
 */
public final class PedDlcSupport {
    private static final String TAG = "PedDlcSupport";
    private static final int MAGIC_RPF7 = 0x52504637;
    private static final int DIR_MARKER = 0x7FFFFF00;
    private static final int MAX_RPF_ENTRIES = 65536;
    private static final int MAX_RPF_NAMES = 8 * 1024 * 1024;

    private static final Pattern DEVICE_NAME_PAT = Pattern.compile("<\\s*deviceName\\s*>\\s*([^<\\s]+)\\s*</\\s*deviceName\\s*>", Pattern.CASE_INSENSITIVE);

    private static final String[] PED_LEAF_PREFIXES = {
        "head_", "berd_", "hair_", "uppr_", "lowr_", "hand_", "feet_",
        "teef_", "accs_", "task_", "decl_", "jbib_",
        "p_head_", "p_eyes_", "p_ears_", "p_mouth_",
        "p_lhand_", "p_rhand_", "p_lwrist_", "p_rwrist_",
        "p_lhip_", "p_hip_", "p_lfoot_", "p_rfoot_"
    };

    private static final Set<String> STOCK_DLC_PACKS = new HashSet<String>(Arrays.asList(
        "mpairraces", "mpapartment", "mpassault", "mpbattle", "mpbeach", "mpbiker",
        "mpbusiness", "mpbusiness2", "mpchristmas", "mpchristmas2", "mpchristmas2017",
        "mpchristmas2018", "mpchristmas3", "mpcommon", "mpdoomsday", "mpexecutive",
        "mpg9ec", "mpgunrunning", "mphalloween", "mpheist", "mpheist2", "mpheist3",
        "mpheist4", "mphipster", "mpimportexport", "mpindependance", "mpindependence",
        "mpjanuary2016", "mplowrider", "mplowrider2", "mpltsc", "mpluxe", "mpluxe2",
        "mppatchesng", "mppilot", "mpreplay", "mpsecurity", "mpsmuggler", "mpspecialraces",
        "mpstunt", "mpsum", "mpsum2", "mptuner", "mpvalentines", "mpvalentines2",
        "mpvinewood", "mpxmas", "mpxmas_604490", "spcommon", "spupgrade", "titleupdate"
    ));

    private static final Set<String> STOCK_PED_EXACT = new HashSet<String>(Arrays.asList(
        "player_zero", "player_one", "player_two",
        "p_franklin_02", "p_michael_02", "p_trevor_02"
    ));

    private static final String[] STOCK_PED_PREFIXES = {
        "a_c_", "a_f_", "a_m_",
        "cs_", "csb_",
        "g_f_", "g_m_",
        "hc_",
        "ig_",
        "mp_f_", "mp_g_", "mp_m_", "mp_s_",
        "p_franklin", "p_michael", "p_trevor",
        "s_f_", "s_m_",
        "slod_",
        "u_f_", "u_m_"
    };

    private static final Set<String> IGNORED_FOLDER_NAMES = new HashSet<String>(Arrays.asList(
        "peds", "streamedpeds", "componentpeds", "pedprops", "stream",
        "x64", "android", "common", "data", "models", "cdimages", "levels", "gta5"
    ));

    private PedDlcSupport() {}

    /**
     * Returns true if the given DLC folder name belongs to official Rockstar GTA V stock content
     * (all releases from 2013 through b3889 / Gen9 / future mp20xx & patch20xx updates),
     * while avoiding false positives on custom mod packs like "mp2025cars" or "patchday_cars".
     */
    public static boolean isStockDlcPackName(String lowerName) {
        if (lowerName == null || lowerName.isEmpty()) return true;
        String s = lowerName.trim().toLowerCase(Locale.ROOT);
        if (STOCK_DLC_PACKS.contains(s)) return true;

        // Strip optional official Gen9 suffixes (_g9ec / _gen9) before checking pattern
        String base = s;
        if (base.endsWith("_g9ec") || base.endsWith("_gen9")) {
            base = base.substring(0, base.length() - 5);
            if (STOCK_DLC_PACKS.contains(base)) return true;
        }

        // Official patchday packs: patchday1ng..patchday28ng, patchday2bng, patchday27g9ecng, patchg9ec, patchgen9
        if (base.equals("patchg9ec") || base.equals("patchgen9")
                || base.equals("patchdayg9ec") || base.equals("patchdayg9ecng")
                || base.equals("patchdaygen9") || base.equals("patchdaygen9ng")
                || base.equals("g9ec") || base.equals("mp_g9ec")
                || base.equals("mpg9ec") || base.equals("mpgen9")) {
            return true;
        }
        if (base.startsWith("patchday") && base.length() > 8 && Character.isDigit(base.charAt(8))) {
            // Require digits + official Rockstar suffix (never matches e.g. patchday_cars)
            int i = 8;
            while (i < base.length() && Character.isDigit(base.charAt(i))) i++;
            String tail = base.substring(i);
            if (tail.isEmpty() || tail.equals("ng") || tail.equals("bng")
                    || tail.equals("cng") || tail.equals("dng")
                    || tail.equals("g9ec") || tail.equals("g9ecng")
                    || tail.equals("gen9") || tail.equals("gen9ng")) {
                return true;
            }
        }
        // Official seasonal packs: mp2023_01, mp2024_02, patch2023_01, patch2024_02 (never mp2025cars!)
        if (matchesYearSeasonStock(base, "mp20") || matchesYearSeasonStock(base, "patch20")) {
            return true;
        }
        return false;
    }

    private static boolean matchesYearSeasonStock(String s, String prefix) {
        int pLen = prefix.length();
        if (!s.startsWith(prefix) || s.length() < pLen + 2) return false;
        if (!Character.isDigit(s.charAt(pLen)) || !Character.isDigit(s.charAt(pLen + 1))) return false;
        if (s.length() == pLen + 2) return true;
        if (s.charAt(pLen + 2) != '_') return false;
        int i = pLen + 3;
        if (i >= s.length()) return false;
        while (i < s.length()) {
            char c = s.charAt(i);
            if (c < '0' || c > '9') return false;
            i++;
        }
        return true;
    }

    /**
     * Returns true if the given ped model name matches a built-in vanilla GTA V ped archetype.
     */
    public static boolean isStockPedModelName(String modelName) {
        if (modelName == null || modelName.isEmpty()) return true;
        String s = modelName.trim().toLowerCase(Locale.ROOT);
        if (STOCK_PED_EXACT.contains(s)) return true;
        for (int i = 0; i < STOCK_PED_PREFIXES.length; i++) {
            if (s.startsWith(STOCK_PED_PREFIXES[i])) return true;
        }
        return false;
    }

    public static boolean isPedComponentLeaf(String leafLower) {
        if (leafLower == null) return false;
        if (!leafLower.endsWith(".ydd") && !leafLower.endsWith(".ytd") && !leafLower.endsWith(".yld")) {
            return false;
        }
        for (int i = 0; i < PED_LEAF_PREFIXES.length; i++) {
            if (leafLower.startsWith(PED_LEAF_PREFIXES[i])) return true;
        }
        return false;
    }

    /**
     * Hooked from ModsRpf7.buildUniversalGtaDlcPack() in place of ModsRpf7.isStreamedPedResourceList().
     * Returns true for BOTH:
     *   - Streamed ped texture/mesh replacements (e.g. player_one/uppr_000_u.ydd), AND
     *   - Full streamed addon peds (e.g. cj.yft + cj.ymt + cj/head_000_r.ydd + cj/uppr_000_u.ydd).
     * Ensures ModsRpf7 emits <fileType>PEDSTREAM_FILE</fileType> so CPedVariationStreamFileMounter
     * runs RegisterStreamPedFile() and populates CPedModelInfo::m_streamFolder ("cj").
     * Returns false for non-streamed peds (no component folder), vehicles, weapons, and maps.
     */
    public static boolean isStreamedPedResourceList(List<String> streamPaths) {
        if (streamPaths == null || streamPaths.isEmpty()) return false;
        int componentCount = 0;
        for (int i = 0; i < streamPaths.size(); i++) {
            String raw = streamPaths.get(i);
            if (raw == null || raw.isEmpty()) return false;
            String norm = raw.replace('\\', '/').toLowerCase(Locale.ROOT);
            while (norm.startsWith("/")) norm = norm.substring(1);
            int slash = norm.lastIndexOf('/');
            if (slash > 0) {
                String leaf = norm.substring(slash + 1);
                if (!isPedComponentLeaf(leaf)) return false;
                componentCount++;
            } else {
                // Root entries allowed alongside streamed component folders:
                // <ped>.yft (never vehicle _hi.yft), <ped>.ymt, or ped prop/accessory .ydd/.ytd/.yld
                if (norm.endsWith("_hi.yft")) return false;
                boolean okRoot = norm.endsWith(".yft")
                        || norm.endsWith(".ymt")
                        || norm.endsWith(".ydd")
                        || norm.endsWith(".ytd")
                        || norm.endsWith(".yld");
                if (!okRoot) return false;
                int dot = norm.lastIndexOf('.');
                if (dot <= 1 || !isValidModelId(norm.substring(0, dot))) return false;
            }
        }
        return componentCount > 0;
    }

    private static boolean isValidModelId(String name) {
        if (name == null) return false;
        int len = name.length();
        if (len < 2 || len > 64) return false;
        for (int i = 0; i < len; i++) {
            char c = name.charAt(i);
            boolean ok = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')
                    || (c >= '0' && c <= '9') || c == '_' || c == '-';
            if (!ok) return false;
        }
        return true;
    }

    /**
     * Stable-sorts archive entries by directory depth ascending so default files
     * (e.g. "CJ (tatts by default)/hair_diff_000_a_whi.ytd") always beat optional
     * deeper variant subfolders (e.g. "CJ (tatts by default)/2 Old/hair_diff_000_a_whi.ytd").
     */
    public static void sortArchiveEntriesShallowFirst(List<ModsEngine.ArchiveEntryRef> entries) {
        if (entries == null || entries.size() <= 1) return;
        Collections.sort(entries, new Comparator<ModsEngine.ArchiveEntryRef>() {
            @Override
            public int compare(ModsEngine.ArchiveEntryRef a, ModsEngine.ArchiveEntryRef b) {
                int da = countSlashes(a != null ? a.normPath : null);
                int db = countSlashes(b != null ? b.normPath : null);
                return Integer.compare(da, db);
            }
        });
    }

    private static int countSlashes(String s) {
        if (s == null) return 0;
        int n = 0;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '/' || c == '\\') n++;
        }
        return n;
    }

    private static final class AddonPedSpec {
        final String name;
        final boolean streamed;
        final String propsName;

        AddonPedSpec(String name, boolean streamed, String propsName) {
            this.name = name;
            this.streamed = streamed;
            this.propsName = propsName;
        }
    }

    /**
     * Hooked from ModsRpf7.buildUniversalGtaDlcPack() before content.xml generation.
     * If the pack contains custom addon ped model(s) (e.g. cj.yft + cj.ymt + cj/head_000_r.ydd)
     * and no peds.meta / PED_METADATA_FILE was provided, generates a valid peds.meta file in workDir
     * and returns fresh [metaFiles, metaNames, metaTypes] lists with PED_METADATA_FILE included.
     * Returns null when no augmentation is needed.
     */
    public static List[] maybeAugmentPedMetadata(
            List<String> streamPaths,
            List<File> metaFiles,
            List<String> metaNames,
            List<String> metaTypes,
            File workDir) {
        try {
            if (streamPaths == null || streamPaths.isEmpty() || workDir == null) return null;

            // Skip if pack already supplies peds.meta or is explicitly a vehicle/weapon pack
            if (metaTypes != null) {
                for (int i = 0; i < metaTypes.size(); i++) {
                    String t = metaTypes.get(i);
                    if (t == null) continue;
                    String u = t.toUpperCase(Locale.ROOT);
                    if ("PED_METADATA_FILE".equals(u)
                            || "VEHICLE_METADATA_FILE".equals(u)
                            || "HANDLING_FILE".equals(u)
                            || "VEHICLE_VARIATION_FILE".equals(u)
                            || "CARCOLS_FILE".equals(u)
                            || "WEAPONINFO_FILE".equals(u)
                            || "WEAPONINFO_FILE_PATCH".equals(u)
                            || "WEAPON_METADATA_FILE".equals(u)
                            || "WEAPONCOMPONENTSINFO_FILE".equals(u)
                            || "WEAPON_ANIMATIONS_FILE".equals(u)
                            || "WEAPON_SHOP_INFO_METADATA_FILE".equals(u)) {
                        return null;
                    }
                }
            }
            if (metaNames != null) {
                for (int i = 0; i < metaNames.size(); i++) {
                    String n = metaNames.get(i);
                    if (n == null) continue;
                    String l = n.toLowerCase(Locale.ROOT);
                    if (l.equals("peds.meta") || l.equals("addonpeds.meta")
                            || l.startsWith("peds_") || l.endsWith("_peds.meta")
                            || l.contains("pedmodelinfo")) {
                        return null;
                    }
                }
            }

            List<AddonPedSpec> peds = detectCustomAddonPeds(streamPaths);
            if (peds.isEmpty()) return null;

            String xml = buildPedsMetaXml(peds);
            if (!workDir.exists()) workDir.mkdirs();
            File metaFile = new File(workDir, "d4_autogen_peds.meta");
            try (FileOutputStream fos = new FileOutputStream(metaFile)) {
                fos.write(xml.getBytes(StandardCharsets.UTF_8));
            }

            ArrayList<File> newFiles = new ArrayList<File>();
            ArrayList<String> newNames = new ArrayList<String>();
            ArrayList<String> newTypes = new ArrayList<String>();
            if (metaFiles != null && metaNames != null && metaTypes != null) {
                int n = Math.min(metaFiles.size(), Math.min(metaNames.size(), metaTypes.size()));
                for (int i = 0; i < n; i++) {
                    newFiles.add(metaFiles.get(i));
                    newNames.add(metaNames.get(i));
                    newTypes.add(metaTypes.get(i));
                }
            }
            newFiles.add(metaFile);
            newNames.add("peds.meta");
            newTypes.add("PED_METADATA_FILE");

            Log.i(TAG, "Auto-generated peds.meta for " + peds.size() + " addon ped(s): " + peds.get(0).name);
            return new List[]{ newFiles, newNames, newTypes };
        } catch (Throwable t) {
            Log.w(TAG, "maybeAugmentPedMetadata failed (non-fatal)", t);
            return null;
        }
    }

    private static List<AddonPedSpec> detectCustomAddonPeds(List<String> relPaths) {
        LinkedHashSet<String> yftNames = new LinkedHashSet<String>();
        LinkedHashSet<String> ymtNames = new LinkedHashSet<String>();
        LinkedHashSet<String> yddNames = new LinkedHashSet<String>();
        LinkedHashSet<String> ytdNames = new LinkedHashSet<String>();
        LinkedHashSet<String> streamedFolders = new LinkedHashSet<String>();
        LinkedHashSet<String> propBases = new LinkedHashSet<String>();

        for (int i = 0; i < relPaths.size(); i++) {
            String raw = relPaths.get(i);
            if (raw == null || raw.isEmpty()) continue;
            String norm = raw.replace('\\', '/').toLowerCase(Locale.ROOT);
            while (norm.startsWith("/")) norm = norm.substring(1);

            int slash = norm.lastIndexOf('/');
            String leaf = slash >= 0 ? norm.substring(slash + 1) : norm;
            String parent = slash > 0 ? norm.substring(0, slash) : "";
            int pSlash = parent.lastIndexOf('/');
            if (pSlash >= 0) parent = parent.substring(pSlash + 1);

            if (!parent.isEmpty() && !IGNORED_FOLDER_NAMES.contains(parent) && isPedComponentLeaf(leaf)) {
                if (parent.endsWith("_p") && parent.length() > 3) {
                    propBases.add(parent.substring(0, parent.length() - 2));
                } else if (isValidModelId(parent)) {
                    streamedFolders.add(parent);
                }
                continue;
            }

            if (leaf.endsWith(".yft") && !leaf.endsWith("_hi.yft")) {
                String base = leaf.substring(0, leaf.length() - 4);
                if (isValidModelId(base)) yftNames.add(base);
            } else if (leaf.endsWith(".ymt")) {
                String base = leaf.substring(0, leaf.length() - 4);
                if (isValidModelId(base)) ymtNames.add(base);
            } else if (leaf.endsWith(".ydd")) {
                String base = leaf.substring(0, leaf.length() - 4);
                if (base.endsWith("_p") && base.length() > 3) {
                    propBases.add(base.substring(0, base.length() - 2));
                } else if (isValidModelId(base)) {
                    yddNames.add(base);
                }
            } else if (leaf.endsWith(".ytd")) {
                String base = leaf.substring(0, leaf.length() - 4);
                if (isValidModelId(base)) ytdNames.add(base);
            }
        }

        LinkedHashMap<String, AddonPedSpec> specs = new LinkedHashMap<String, AddonPedSpec>();
        // 1. Streamed peds (<name>.yft + <name>/*), YMT peds (<name>.yft + <name>.ymt),
        //    and non-streamed AddonPeds without .ymt (<name>.yft + <name>.ydd; vehicles NEVER pair .yft + .ydd!)
        for (String name : yftNames) {
            if (isStockPedModelName(name)) continue;
            boolean hasStreamFolder = streamedFolders.contains(name);
            boolean hasYmt = ymtNames.contains(name);
            boolean hasYdd = yddNames.contains(name);
            boolean hasNonStreamedBody = hasYdd && ytdNames.contains(name);
            if (hasStreamFolder) {
                String props = propBases.contains(name) ? (name + "_p") : "null";
                specs.put(name, new AddonPedSpec(name, true, props));
            } else if (hasYmt) {
                boolean streamed = !hasNonStreamedBody && !streamedFolders.isEmpty();
                String props = propBases.contains(name) ? (name + "_p") : "null";
                specs.put(name, new AddonPedSpec(name, streamed, props));
            } else if (hasYdd) {
                String props = propBases.contains(name) ? (name + "_p") : "null";
                specs.put(name, new AddonPedSpec(name, false, props));
            }
        }
        return new ArrayList<AddonPedSpec>(specs.values());
    }

    static String buildPedsMetaXml(List<AddonPedSpec> peds) {
        StringBuilder sb = new StringBuilder(2048 * peds.size());
        sb.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\r\n");
        sb.append("<CPedModelInfo__InitDataList>\r\n");
        sb.append("  <residentTxd>peds</residentTxd>\r\n");
        sb.append("  <residentAnims />\r\n");
        sb.append("  <InitDatas>\r\n");
        for (int i = 0; i < peds.size(); i++) {
            AddonPedSpec ped = peds.get(i);
            sb.append("    <Item>\r\n");
            sb.append("      <Name>").append(ped.name).append("</Name>\r\n");
            sb.append("      <PropsName>").append(ped.propsName).append("</PropsName>\r\n");
            sb.append("      <ClipDictionaryName>move_m@generic</ClipDictionaryName>\r\n");
            sb.append("      <BlendShapeFileName>null</BlendShapeFileName>\r\n");
            sb.append("      <ExpressionSetName>expr_set_ambient_male</ExpressionSetName>\r\n");
            sb.append("      <ExpressionDictionaryName>null</ExpressionDictionaryName>\r\n");
            sb.append("      <ExpressionName>null</ExpressionName>\r\n");
            sb.append("      <Pedtype>CIVMALE</Pedtype>\r\n");
            sb.append("      <MovementClipSet>move_m@generic</MovementClipSet>\r\n");
            sb.append("      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\r\n");
            sb.append("      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\r\n");
            sb.append("      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\r\n");
            sb.append("      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\r\n");
            sb.append("      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\r\n");
            sb.append("      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_M_GENERIC</DefaultGestureClipSet>\r\n");
            sb.append("      <FacialClipsetGroupName>facial_clipset_group_gen_male</FacialClipsetGroupName>\r\n");
            sb.append("      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_M_LO</DefaultVisemeClipSet>\r\n");
            sb.append("      <SidestepClipSet>CLIP_SET_ID_INVALID</SidestepClipSet>\r\n");
            sb.append("      <PoseMatcherName>Male</PoseMatcherName>\r\n");
            sb.append("      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\r\n");
            sb.append("      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\r\n");
            sb.append("      <CreatureMetadataName>null</CreatureMetadataName>\r\n");
            sb.append("      <DecisionMakerName>DEFAULT</DecisionMakerName>\r\n");
            sb.append("      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\r\n");
            sb.append("      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\r\n");
            sb.append("      <PedCapsuleName>STANDARD_MALE</PedCapsuleName>\r\n");
            sb.append("      <PedLayoutName />\r\n");
            sb.append("      <PedComponentSetName />\r\n");
            sb.append("      <PedComponentClothName />\r\n");
            sb.append("      <PedIKSettingsName />\r\n");
            sb.append("      <TaskDataName />\r\n");
            sb.append("      <IsStreamedGfx value=\"").append(ped.streamed ? "true" : "false").append("\" />\r\n");
            sb.append("      <AmbulanceShouldRespondTo value=\"true\" />\r\n");
            sb.append("      <CanRideBikeWithNoHelmet value=\"false\" />\r\n");
            sb.append("      <CanSpawnInCar value=\"true\" />\r\n");
            sb.append("      <IsHeadBlendPed value=\"false\" />\r\n");
            sb.append("      <bOnlyBulkyItemVariations value=\"false\" />\r\n");
            sb.append("      <RelationshipGroup>CIVMALE</RelationshipGroup>\r\n");
            sb.append("      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\r\n");
            sb.append("      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\r\n");
            sb.append("      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\r\n");
            sb.append("      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\r\n");
            sb.append("      <Personality>Streamed_Male</Personality>\r\n");
            sb.append("      <CombatInfo>DEFAULT</CombatInfo>\r\n");
            sb.append("      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\r\n");
            sb.append("      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\r\n");
            sb.append("      <Radio1>RADIO_GENRE_PUNK</Radio1>\r\n");
            sb.append("      <Radio2>RADIO_GENRE_JAZZ</Radio2>\r\n");
            sb.append("      <FUpOffset value=\"0.000000\" />\r\n");
            sb.append("      <RUpOffset value=\"0.000000\" />\r\n");
            sb.append("      <FFrontOffset value=\"0.000000\" />\r\n");
            sb.append("      <RFrontOffset value=\"0.147000\" />\r\n");
            sb.append("      <MinActivationImpulse value=\"20.000000\" />\r\n");
            sb.append("      <Stubble value=\"0.000000\" />\r\n");
            sb.append("      <HDDist value=\"3.000000\" />\r\n");
            sb.append("      <TargetingThreatModifier value=\"1.000000\" />\r\n");
            sb.append("      <KilledPerceptionRangeModifer value=\"-1.000000\" />\r\n");
            sb.append("      <Sexiness />\r\n");
            sb.append("      <Age value=\"0\" />\r\n");
            sb.append("      <MaxPassengersInCar value=\"0\" />\r\n");
            sb.append("      <ExternallyDrivenDOFs />\r\n");
            sb.append("      <PedVoiceGroup>MALE_BRAVE_PVG</PedVoiceGroup>\r\n");
            sb.append("      <AnimalAudioObject />\r\n");
            sb.append("      <AbilityType>SAT_NONE</AbilityType>\r\n");
            sb.append("      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\r\n");
            sb.append("      <SuperlodType>SLOD_KEEP_LOWEST</SuperlodType>\r\n");
            sb.append("      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\r\n");
            sb.append("      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\r\n");
            sb.append("      <DefaultRemoveRangeMultiplier value=\"1.000000\" />\r\n");
            sb.append("      <AllowCloseSpawning value=\"false\" />\r\n");
            sb.append("    </Item>\r\n");
        }
        sb.append("  </InitDatas>\r\n");
        sb.append("  <txdRelationships />\r\n");
        sb.append("</CPedModelInfo__InitDataList>\r\n");
        return sb.toString();
    }

    // -------------------------------------------------------------------------
    // Fast One-Shot Auto-Repair for Legacy _AUTOGEN Addon-Ped dlc.rpf Packs
    // -------------------------------------------------------------------------

    /**
     * Scans custom (non-stock) dlcpacks folders before libgtav.so opens any .rpf.
     * If a legacy Launcher-generated _AUTOGEN addon-ped dlc.rpf lacks common/data/peds.meta,
     * atomically injects peds.meta + PED_METADATA_FILE into content.xml so already-installed
     * addon ped mods (such as Carl Johnson Beta 3.3) work immediately without reinstalling.
     * Costs <1 ms when nothing needs repair.
     */
    public static int repairLegacyAutogenPedPacks(Context ctx, String actualGameDir) {
        return repairLegacyAutogenPedPacks(ctx, actualGameDir, null);
    }

    public static int repairLegacyAutogenPedPacks(Context ctx, String actualGameDir, ArrayList<String> precollectedModsDirs) {
        int repaired = 0;
        try {
            LinkedHashMap<String, File> dlcRoots = new LinkedHashMap<String, File>();
            if (actualGameDir != null && !actualGameDir.isEmpty()) {
                collectDlcRoots(dlcRoots, new File(actualGameDir));
            }
            ArrayList<String> modsDirs = precollectedModsDirs != null
                    ? precollectedModsDirs
                    : OpenIVModSync.collectActiveModsDirs(ctx, actualGameDir);
            if (modsDirs != null) {
                for (int i = 0; i < modsDirs.size(); i++) {
                    String mp = modsDirs.get(i);
                    if (mp != null && !mp.isEmpty()) {
                        File md = new File(mp);
                        collectDlcRoots(dlcRoots, md);
                        addUniqueDir(dlcRoots, md);
                    }
                }
            }

            LinkedHashSet<String> seenRpfs = new LinkedHashSet<String>();
            File cacheFile = null;
            HashSet<String> verified = new HashSet<String>();
            boolean cacheDirty = false;
            try {
                if (ctx != null) {
                    cacheFile = new File(ctx.getFilesDir(), "d4t_ped_dlc_verified.txt");
                    if (cacheFile.isFile()) {
                        try (java.io.BufferedReader br = new java.io.BufferedReader(new java.io.FileReader(cacheFile), 8192)) {
                            String ln;
                            while ((ln = br.readLine()) != null) {
                                if (!ln.isEmpty()) verified.add(ln);
                            }
                        }
                    }
                }
            } catch (Throwable ignored) {}
            HashSet<String> liveKeys = new HashSet<String>();
            for (File root : dlcRoots.values()) {
                File[] kids = root.listFiles();
                if (kids == null) continue;
                for (int i = 0; i < kids.length; i++) {
                    File packDir = kids[i];
                    if (packDir == null || !packDir.isDirectory()) continue;
                    String lower = packDir.getName().toLowerCase(Locale.ROOT);
                    if (isStockDlcPackName(lower)) continue;
                    File dlcRpf = new File(packDir, "dlc.rpf");
                    long dlcLen = dlcRpf.length();
                    if (dlcLen < 64 || !dlcRpf.isFile() || !dlcRpf.canWrite()) continue;
                    String canon;
                    try { canon = dlcRpf.getCanonicalPath(); } catch (Throwable t) { canon = dlcRpf.getAbsolutePath(); }
                    if (!seenRpfs.add(canon)) continue;
                    String sig = canon + "|" + dlcRpf.lastModified() + "|" + dlcLen;
                    if (verified.contains(sig)) {
                        liveKeys.add(sig);
                        continue;
                    }
                    if (repairSingleAutogenPedDlc(dlcRpf)) {
                        repaired++;
                    } else {
                        liveKeys.add(sig);
                        cacheDirty = true;
                    }
                }
            }
            try {
                if (cacheFile != null && (cacheDirty || liveKeys.size() != verified.size())) {
                    StringBuilder sb = new StringBuilder();
                    for (String k : liveKeys) sb.append(k).append('\n');
                    File tmp = new File(cacheFile.getPath() + ".tmp");
                    try (java.io.FileOutputStream fos = new java.io.FileOutputStream(tmp)) {
                        fos.write(sb.toString().getBytes(StandardCharsets.UTF_8));
                    }
                    if (!tmp.renameTo(cacheFile)) { cacheFile.delete(); tmp.renameTo(cacheFile); }
                }
            } catch (Throwable ignored) {}
        } catch (Throwable t) {
            Log.w(TAG, "repairLegacyAutogenPedPacks error (non-fatal)", t);
        }
        return repaired;
    }

    private static void collectDlcRoots(Map<String, File> out, File base) {
        if (base == null || !base.isDirectory()) return;
        addUniqueDir(out, new File(base, "update/android/dlcpacks"));
        addUniqueDir(out, new File(base, "update/x64/dlcpacks"));
        addUniqueDir(out, new File(base, "android/dlcpacks"));
        addUniqueDir(out, new File(base, "x64/dlcpacks"));
        addUniqueDir(out, new File(base, "dlcpacks"));
    }

    private static void addUniqueDir(Map<String, File> out, File d) {
        if (d == null || !d.isDirectory()) return;
        String key;
        try { key = d.getCanonicalPath(); } catch (Throwable t) { key = d.getAbsolutePath(); }
        if (!out.containsKey(key)) out.put(key, d);
    }

    static boolean repairSingleAutogenPedDlc(File dlcRpf) {
        if (dlcRpf == null || !dlcRpf.isFile() || dlcRpf.length() < 64) return false;
        RpfNode root;
        String contentXml;
        String setupXml;
        boolean hasPedMetaInXml;
        boolean hasPedMetaNode;
        boolean hasRpfFileStream;
        boolean hasOldAutogenMeta;
        List<String> nestedPaths = new ArrayList<String>();

        try (RandomAccessFile raf = new RandomAccessFile(dlcRpf, "r")) {
            long fileLen = raf.length();
            // Ultra-fast 16-byte header + names pre-screen:
            // Outer _AUTOGEN dlc.rpf packs always have unencrypted headers and <= 128 outer entries.
            byte[] hdr = new byte[16];
            raf.seek(0);
            if (readFully(raf, hdr, 0, 16) < 16) return false;
            int magic = readLeInt(hdr, 0);
            int entryCount = readLeInt(hdr, 4);
            int namesLen = readLeInt(hdr, 8);
            int enc = readLeInt(hdr, 12);
            if (magic != MAGIC_RPF7 || !isOpenEnc(enc)
                    || entryCount < 2 || entryCount > 128
                    || namesLen < 16 || namesLen > 65536
                    || 16L + (long) entryCount * 16L + namesLen > fileLen) {
                return false;
            }
            byte[] namesRaw = new byte[namesLen];
            raf.seek(16L + (long) entryCount * 16L);
            if (readFully(raf, namesRaw, 0, namesLen) < namesLen) return false;
            String namesBlob = new String(namesRaw, StandardCharsets.ISO_8859_1).toLowerCase(Locale.ROOT);
            if (namesBlob.indexOf("content.xml") < 0 || namesBlob.indexOf("setup2.xml") < 0) {
                return false;
            }

            root = readOuterOpenRpfTree(raf, entryCount, namesRaw, fileLen);
            if (root == null) return false;

            RpfNode contentNode = findNodeByPath(root, "content.xml");
            RpfNode setupNode = findNodeByPath(root, "setup2.xml");
            if (contentNode == null || setupNode == null) return false;

            byte[] contentBytes = readBinaryNodeBytes(raf, contentNode, fileLen);
            if (contentBytes == null) return false;
            contentXml = new String(contentBytes, StandardCharsets.UTF_8);

            // Strict safety guard: ONLY touch Launcher _AUTOGEN packs (never vehicles/weapons)
            if (!contentXml.contains("_AUTOGEN")) return false;
            if (!contentXml.contains("PEDSTREAM_FILE") && !contentXml.contains("stream.rpf")) return false;
            if (contentXml.contains("VEHICLE_METADATA_FILE") || contentXml.contains("HANDLING_FILE")
                    || contentXml.contains("WEAPONINFO_FILE")) {
                return false;
            }

            hasPedMetaInXml = contentXml.contains("PED_METADATA_FILE");
            RpfNode existingPedsNode = findNodeByPath(root, "common/data/peds.meta");
            hasPedMetaNode = existingPedsNode != null;
            hasRpfFileStream = hasStreamRpfAsRpfFile(contentXml);
            hasOldAutogenMeta = false;
            if (hasPedMetaNode) {
                byte[] existingMetaBytes = readBinaryNodeBytes(raf, existingPedsNode, fileLen);
                if (existingMetaBytes != null) {
                    String existingMetaXml = new String(existingMetaBytes, StandardCharsets.UTF_8);
                    // Only refresh if it was generated by our earlier build (vehshare + SLOD_HUMAN)
                    if (existingMetaXml.contains("<SuperlodType>SLOD_HUMAN</SuperlodType>")
                            && existingMetaXml.contains("<residentTxd>vehshare</residentTxd>")) {
                        hasOldAutogenMeta = true;
                    }
                }
            }

            // Already fully upgraded (has PED_METADATA_FILE + peds.meta + PEDSTREAM_FILE + SLOD_KEEP_LOWEST) -> no-op
            if (hasPedMetaInXml && hasPedMetaNode && !hasRpfFileStream && !hasOldAutogenMeta) {
                return false;
            }

            // Only read setup2.xml when PED_METADATA_FILE needs to be injected (deviceName lookup)
            if (!hasPedMetaInXml) {
                byte[] setupBytes = readBinaryNodeBytes(raf, setupNode, fileLen);
                if (setupBytes == null) return false;
                setupXml = new String(setupBytes, StandardCharsets.UTF_8);
            } else {
                setupXml = null;
            }

            // Inspect all stored nested .rpf files inside dlc.rpf for custom addon ped assets
            collectNestedRpfPaths(raf, root, fileLen, nestedPaths);
        } catch (Throwable t) {
            return false;
        }

        List<AddonPedSpec> peds = detectCustomAddonPeds(nestedPaths);
        if (peds.isEmpty()) return false;

        boolean hasStreamedPed = false;
        for (int i = 0; i < peds.size(); i++) {
            if (peds.get(i).streamed) {
                hasStreamedPed = true;
                break;
            }
        }

        boolean needInjectPedMeta = !hasPedMetaInXml || !hasPedMetaNode;
        boolean needRefreshPedMeta = !needInjectPedMeta && hasOldAutogenMeta;
        boolean needUpgradeToPedStream = hasStreamedPed && hasRpfFileStream;
        if (!needInjectPedMeta && !needRefreshPedMeta && !needUpgradeToPedStream) {
            return false;
        }

        String patchedContentXml = contentXml;
        if (!hasPedMetaInXml) {
            Matcher dm = DEVICE_NAME_PAT.matcher(setupXml);
            if (!dm.find()) return false;
            String deviceName = dm.group(1).trim();
            if (deviceName.isEmpty()) return false;
            String pedsMetaPath = deviceName + ":/common/data/peds.meta";
            patchedContentXml = injectPedMetaIntoContentXml(patchedContentXml, pedsMetaPath);
            if (patchedContentXml == null) return false;
        }
        if (needUpgradeToPedStream) {
            patchedContentXml = upgradeStreamRpfFileTypeToPedStream(patchedContentXml);
            if (patchedContentXml == null) return false;
        }

        // Mutate in-memory tree: update content.xml and add/refresh common/data/peds.meta
        if (!patchedContentXml.equals(contentXml)) {
            RpfNode contentNode = findNodeByPath(root, "content.xml");
            if (contentNode == null) return false;
            byte[] patchedContentBytes = patchedContentXml.getBytes(StandardCharsets.UTF_8);
            contentNode.newBytes = patchedContentBytes;
            contentNode.compressedSize = 0;
            contentNode.uncompressedSize = patchedContentBytes.length;
            contentNode.encryptionFlag = 0;
        }

        if (needInjectPedMeta || needRefreshPedMeta) {
            byte[] pedsMetaBytes = buildPedsMetaXml(peds).getBytes(StandardCharsets.UTF_8);
            RpfNode pedsNode = findNodeByPath(root, "common/data/peds.meta");
            if (pedsNode == null) {
                RpfNode commonDir = findOrCreateDir(root, "common");
                RpfNode dataDir = findOrCreateDir(commonDir, "data");
                pedsNode = new RpfNode(false, false, "peds.meta");
                dataDir.children.add(pedsNode);
            }
            pedsNode.newBytes = pedsMetaBytes;
            pedsNode.compressedSize = 0;
            pedsNode.uncompressedSize = pedsMetaBytes.length;
            pedsNode.encryptionFlag = 0;
        }

        sortTreeRecursive(root);

        File tmp = new File(dlcRpf.getParentFile(), ".d4_pedrepair_" + System.nanoTime() + ".tmp");
        try {
            try (RandomAccessFile srcRaf = new RandomAccessFile(dlcRpf, "r");
                 RandomAccessFile dstRaf = new RandomAccessFile(tmp, "rw")) {
                writeRepackedRpf7(root, srcRaf, dstRaf);
            }
            if (!tmp.isFile() || tmp.length() < 64) {
                tmp.delete();
                return false;
            }
            File bak = new File(dlcRpf.getParentFile(), ".d4_pedrepair_bak_" + System.nanoTime() + ".tmp");
            if (dlcRpf.renameTo(bak)) {
                if (tmp.renameTo(dlcRpf)) {
                    bak.delete();
                    Log.i(TAG, "Auto-repaired ped dlc.rpf: " + dlcRpf.getAbsolutePath()
                            + " -> " + peds.get(0).name
                            + (needUpgradeToPedStream ? " [PEDSTREAM_FILE+SLOD_KEEP_LOWEST]" : " [peds.meta]"));
                    return true;
                } else {
                    bak.renameTo(dlcRpf);
                    tmp.delete();
                    return false;
                }
            } else {
                tmp.delete();
                return false;
            }
        } catch (Throwable t) {
            Log.w(TAG, "Failed repacking legacy ped dlc.rpf: " + dlcRpf.getAbsolutePath(), t);
            tmp.delete();
            return false;
        }
    }

    private static boolean hasStreamRpfAsRpfFile(String xml) {
        if (xml == null || xml.isEmpty()) return false;
        int dfStart = xml.indexOf("<dataFiles>");
        int dfEnd = dfStart >= 0 ? xml.indexOf("</dataFiles>", dfStart) : -1;
        if (dfStart < 0 || dfEnd < 0) return false;

        int scan = dfStart;
        while (scan < dfEnd) {
            int itemStart = xml.indexOf("<Item>", scan);
            if (itemStart < 0 || itemStart >= dfEnd) break;
            int itemEnd = xml.indexOf("</Item>", itemStart);
            if (itemEnd < 0 || itemEnd > dfEnd) break;
            int blockEnd = itemEnd + "</Item>".length();
            if (containsAsciiIgnoreCaseRange(xml, itemStart, blockEnd, "stream.rpf</filename>")
                    && containsExactRange(xml, itemStart, blockEnd, "<fileType>RPF_FILE</fileType>")) {
                return true;
            }
            scan = blockEnd;
        }
        return false;
    }

    /**
     * Upgrades <fileType>RPF_FILE</fileType> -> <fileType>PEDSTREAM_FILE</fileType> ONLY
     * within <dataFiles> <Item> blocks whose <filename> points to stream.rpf (case-insensitive).
     */
    private static String upgradeStreamRpfFileTypeToPedStream(String xml) {
        if (xml == null || xml.isEmpty()) return null;
        int dfStart = xml.indexOf("<dataFiles>");
        int dfEnd = dfStart >= 0 ? xml.indexOf("</dataFiles>", dfStart) : -1;
        if (dfStart < 0 || dfEnd < 0) return xml;

        int scan = dfStart;
        int copied = 0;
        StringBuilder out = null;
        while (scan < dfEnd) {
            int itemStart = xml.indexOf("<Item>", scan);
            if (itemStart < 0 || itemStart >= dfEnd) break;
            int itemEnd = xml.indexOf("</Item>", itemStart);
            if (itemEnd < 0 || itemEnd > dfEnd) break;
            int blockEnd = itemEnd + "</Item>".length();
            if (containsAsciiIgnoreCaseRange(xml, itemStart, blockEnd, "stream.rpf</filename>")
                    && containsExactRange(xml, itemStart, blockEnd, "<fileType>RPF_FILE</fileType>")) {
                if (out == null) out = new StringBuilder(xml.length() + 16);
                out.append(xml, copied, itemStart);
                String block = xml.substring(itemStart, blockEnd);
                out.append(block.replace("<fileType>RPF_FILE</fileType>", "<fileType>PEDSTREAM_FILE</fileType>"));
                copied = blockEnd;
            }
            scan = blockEnd;
        }
        if (out == null) return xml;
        out.append(xml, copied, xml.length());
        return out.toString();
    }

    private static boolean containsExactRange(String s, int start, int end, String needle) {
        int idx = s.indexOf(needle, start);
        return idx >= 0 && idx + needle.length() <= end;
    }

    private static boolean containsAsciiIgnoreCaseRange(String s, int start, int end, String lowerNeedle) {
        int nLen = lowerNeedle.length();
        int limit = end - nLen;
        for (int i = start; i <= limit; i++) {
            int j = 0;
            while (j < nLen) {
                char c = s.charAt(i + j);
                if (c >= 'A' && c <= 'Z') c = (char) (c + 32);
                if (c != lowerNeedle.charAt(j)) break;
                j++;
            }
            if (j == nLen) return true;
        }
        return false;
    }

    private static String injectPedMetaIntoContentXml(String xml, String pedsMetaPath) {
        String dfOpen = "<dataFiles>";
        String enOpen = "<filesToEnable>";
        int dfIdx = xml.indexOf(dfOpen);
        int enIdx = xml.indexOf(enOpen);
        if (dfIdx < 0 || enIdx < 0) return null;

        String dataFileItem = "\r\n    <Item>\r\n"
                + "      <filename>" + pedsMetaPath + "</filename>\r\n"
                + "      <fileType>PED_METADATA_FILE</fileType>\r\n"
                + "      <overlay value=\"false\" />\r\n"
                + "      <disabled value=\"true\" />\r\n"
                + "      <persistent value=\"false\" />\r\n"
                + "    </Item>";
        String enableItem = "\r\n        <Item>" + pedsMetaPath + "</Item>";

        StringBuilder sb = new StringBuilder(xml.length() + dataFileItem.length() + enableItem.length() + 16);
        int dfInsert = dfIdx + dfOpen.length();
        int enInsert = enIdx + enOpen.length();
        if (dfInsert < enInsert) {
            sb.append(xml, 0, dfInsert);
            sb.append(dataFileItem);
            sb.append(xml, dfInsert, enInsert);
            sb.append(enableItem);
            sb.append(xml, enInsert, xml.length());
        } else {
            sb.append(xml, 0, enInsert);
            sb.append(enableItem);
            sb.append(xml, enInsert, dfInsert);
            sb.append(dataFileItem);
            sb.append(xml, dfInsert, xml.length());
        }
        return sb.toString();
    }

    // -------------------------------------------------------------------------
    // Minimal Unencrypted RPF7 Reader & Atomic Repacker
    // -------------------------------------------------------------------------

    private static final class RpfNode {
        final boolean isDir;
        final boolean isResource;
        final String name;
        final List<RpfNode> children = new ArrayList<RpfNode>();
        // Existing source payload (when newBytes == null)
        long srcOffset;
        long srcPayloadLen;
        int compressedSize;
        int uncompressedSize;
        int encryptionFlag;
        int resW2; // systemFlags
        int resW3; // graphicsFlags
        // Replacement / new bytes
        byte[] newBytes;
        // Assigned during serialization
        int flatIndex;
        int nameOffset;
        long dstOffset;

        RpfNode(boolean isDir, boolean isResource, String name) {
            this.isDir = isDir;
            this.isResource = isResource;
            this.name = name;
        }
    }

    private static boolean isOpenEnc(int enc) {
        // Note: 0x0FFFFFF9 is ENC_AES (AES-256-ECB encrypted TOC) — never treat as plaintext!
        return enc == 0 || enc == 0x0FFFFFFF || enc == 0x4E45504F;
    }

    private static RpfNode readOuterOpenRpfTree(RandomAccessFile raf, int entryCount, byte[] names, long fileLen) throws IOException {
        if (names == null || entryCount < 1 || entryCount > MAX_RPF_ENTRIES) return null;
        long tocBytes = (long) entryCount * 16L;
        if (16L + tocBytes + names.length > fileLen) return null;
        byte[] entries = new byte[(int) tocBytes];
        raf.seek(16L);
        if (readFully(raf, entries, 0, entries.length) < entries.length) return null;
        if (readLeInt(entries, 4) != DIR_MARKER) return null;

        int nameShift = 0;
        while ((names.length >>> nameShift) > 0x10000 && nameShift < 8) nameShift++;

        boolean[] visited = new boolean[entryCount];
        return parseNodeRecursive(entries, names, entryCount, nameShift, 0, fileLen, visited);
    }

    private static RpfNode parseNodeRecursive(
            byte[] entries, byte[] names, int entryCount, int nameShift,
            int idx, long fileLen, boolean[] visited) {
        if (idx < 0 || idx >= entryCount || visited[idx]) return null;
        visited[idx] = true;
        int off = idx * 16;
        int w0 = readLeInt(entries, off);
        int w1 = readLeInt(entries, off + 4);
        int w2 = readLeInt(entries, off + 8);
        int w3 = readLeInt(entries, off + 12);

        if (w1 == DIR_MARKER) {
            String dirName = idx == 0 ? "" : readCString(names, (w0 & 0xFFFF) << nameShift);
            RpfNode dir = new RpfNode(true, false, dirName);
            int first = w2;
            int count = w3;
            if (first >= 0 && count > 0 && first + count <= entryCount) {
                for (int c = first; c < first + count; c++) {
                    RpfNode child = parseNodeRecursive(entries, names, entryCount, nameShift, c, fileLen, visited);
                    if (child != null) dir.children.add(child);
                }
            }
            return dir;
        }

        int nameOff = (w0 & 0xFFFF) << nameShift;
        String name = readCString(names, nameOff);
        boolean isRes = (w1 < 0);
        RpfNode node = new RpfNode(false, isRes, name);
        if (!isRes) {
            int compSz = ((w0 >>> 16) & 0xFFFF) | ((w1 & 0xFF) << 16);
            long dataOff = (long) ((w1 >>> 8) & 0x7FFFFF) * 512L;
            node.srcOffset = dataOff;
            node.compressedSize = compSz;
            node.uncompressedSize = w2;
            node.encryptionFlag = w3;
            long payload = (compSz > 0) ? (compSz & 0xFFFFFFFFL) : (w2 & 0xFFFFFFFFL);
            if (dataOff < 0 || dataOff + payload > fileLen) return null;
            node.srcPayloadLen = payload;
        } else {
            int sz24 = ((w0 >>> 16) & 0xFFFF) | ((w1 & 0xFF) << 16);
            long dataOff = (long) ((w1 >>> 8) & 0x7FFFFF) * 512L;
            if (sz24 == 0xFFFFFF || dataOff < 0 || dataOff + sz24 > fileLen) return null;
            node.srcOffset = dataOff;
            node.srcPayloadLen = sz24;
            node.resW2 = w2;
            node.resW3 = w3;
        }
        return node;
    }

    private static RpfNode findNodeByPath(RpfNode root, String path) {
        String[] parts = path.split("/");
        RpfNode cur = root;
        for (int i = 0; i < parts.length; i++) {
            String seg = parts[i];
            if (seg.isEmpty()) continue;
            if (!cur.isDir) return null;
            RpfNode next = null;
            for (int j = 0; j < cur.children.size(); j++) {
                RpfNode ch = cur.children.get(j);
                if (seg.equalsIgnoreCase(ch.name)) {
                    next = ch;
                    break;
                }
            }
            if (next == null) return null;
            cur = next;
        }
        return cur;
    }

    private static RpfNode findOrCreateDir(RpfNode parent, String name) {
        for (int i = 0; i < parent.children.size(); i++) {
            RpfNode ch = parent.children.get(i);
            if (ch.isDir && name.equalsIgnoreCase(ch.name)) return ch;
        }
        RpfNode d = new RpfNode(true, false, name);
        parent.children.add(d);
        return d;
    }

    private static byte[] readBinaryNodeBytes(RandomAccessFile raf, RpfNode node, long fileLen) {
        if (node == null || node.isDir || node.isResource || node.encryptionFlag != 0) return null;
        if (node.srcPayloadLen <= 0 || node.srcPayloadLen > 1024 * 1024) return null;
        if (node.srcOffset + node.srcPayloadLen > fileLen) return null;
        try {
            byte[] raw = new byte[(int) node.srcPayloadLen];
            raf.seek(node.srcOffset);
            if (readFully(raf, raw, 0, raw.length) < raw.length) return null;
            if (node.compressedSize > 0 && node.uncompressedSize > 0 && node.compressedSize != node.uncompressedSize) {
                Inflater inf = new Inflater(true);
                try {
                    inf.setInput(raw);
                    ByteArrayOutputStream baos = new ByteArrayOutputStream(Math.min(node.uncompressedSize, 512 * 1024));
                    byte[] buf = new byte[4096];
                    int total = 0;
                    while (!inf.finished() && total < 1024 * 1024) {
                        int n = inf.inflate(buf);
                        if (n <= 0) break;
                        baos.write(buf, 0, n);
                        total += n;
                    }
                    return baos.toByteArray();
                } finally {
                    inf.end();
                }
            }
            return raw;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void collectNestedRpfPaths(RandomAccessFile raf, RpfNode node, long fileLen, List<String> out) {
        if (node == null) return;
        if (node.isDir) {
            for (int i = 0; i < node.children.size(); i++) {
                collectNestedRpfPaths(raf, node.children.get(i), fileLen, out);
            }
            return;
        }
        if (!node.isResource && node.encryptionFlag == 0
                && node.name.toLowerCase(Locale.ROOT).endsWith(".rpf")
                && (node.compressedSize == 0 || node.compressedSize == node.uncompressedSize)
                && node.srcPayloadLen > 32 && node.srcOffset + node.srcPayloadLen <= fileLen) {
            scanNestedRpfTocPaths(raf, node.srcOffset, node.srcPayloadLen, out);
        }
    }

    private static void scanNestedRpfTocPaths(RandomAccessFile raf, long base, long len, List<String> out) {
        try {
            byte[] hdr = new byte[16];
            raf.seek(base);
            if (readFully(raf, hdr, 0, 16) < 16) return;
            int magic = readLeInt(hdr, 0);
            int entryCount = readLeInt(hdr, 4);
            int namesLen = readLeInt(hdr, 8);
            int enc = readLeInt(hdr, 12);
            if (magic != MAGIC_RPF7 || !isOpenEnc(enc)
                    || entryCount < 1 || entryCount > MAX_RPF_ENTRIES
                    || namesLen < 1 || namesLen > MAX_RPF_NAMES) {
                return;
            }
            long tocBytes = (long) entryCount * 16L;
            if (16L + tocBytes + namesLen > len) return;
            byte[] entries = new byte[(int) tocBytes];
            byte[] names = new byte[namesLen];
            if (readFully(raf, entries, 0, entries.length) < entries.length) return;
            if (readFully(raf, names, 0, names.length) < names.length) return;
            if (readLeInt(entries, 4) != DIR_MARKER) return;
            int nameShift = 0;
            while ((namesLen >>> nameShift) > 0x10000 && nameShift < 8) nameShift++;
            boolean[] visited = new boolean[entryCount];
            walkNestedPaths(entries, names, entryCount, nameShift, 0, "", visited, out);
        } catch (Throwable ignored) {}
    }

    private static void walkNestedPaths(
            byte[] entries, byte[] names, int entryCount, int nameShift,
            int idx, String prefix, boolean[] visited, List<String> out) {
        if (idx < 0 || idx >= entryCount || visited[idx]) return;
        visited[idx] = true;
        int off = idx * 16;
        int w0 = readLeInt(entries, off);
        int w1 = readLeInt(entries, off + 4);
        int w2 = readLeInt(entries, off + 8);
        int w3 = readLeInt(entries, off + 12);
        if (w1 != DIR_MARKER) return;

        String dirName = idx == 0 ? "" : readCString(names, (w0 & 0xFFFF) << nameShift);
        String nextPrefix = prefix.isEmpty() ? dirName : (dirName.isEmpty() ? prefix : (prefix + "/" + dirName));
        int first = w2;
        int count = w3;
        if (first < 0 || count <= 0 || first + count > entryCount) return;

        for (int c = first; c < first + count; c++) {
            int co = c * 16;
            int cw0 = readLeInt(entries, co);
            int cw1 = readLeInt(entries, co + 4);
            if (cw1 == DIR_MARKER) {
                walkNestedPaths(entries, names, entryCount, nameShift, c, nextPrefix, visited, out);
            } else {
                String leaf = readCString(names, (cw0 & 0xFFFF) << nameShift);
                if (!leaf.isEmpty()) {
                    out.add(nextPrefix.isEmpty() ? leaf : (nextPrefix + "/" + leaf));
                }
            }
        }
    }

    private static void sortTreeRecursive(RpfNode dir) {
        if (!dir.isDir) return;
        Collections.sort(dir.children, new Comparator<RpfNode>() {
            @Override
            public int compare(RpfNode a, RpfNode b) {
                return asciiCaseInsensitiveCompare(a.name, b.name);
            }
        });
        for (int i = 0; i < dir.children.size(); i++) {
            sortTreeRecursive(dir.children.get(i));
        }
    }

    private static int asciiCaseInsensitiveCompare(String a, String b) {
        int la = a.length(), lb = b.length();
        int n = Math.min(la, lb);
        for (int i = 0; i < n; i++) {
            char ca = a.charAt(i);
            char cb = b.charAt(i);
            if (ca >= 'A' && ca <= 'Z') ca = (char) (ca + 32);
            if (cb >= 'A' && cb <= 'Z') cb = (char) (cb + 32);
            if (ca != cb) return ca - cb;
        }
        return la - lb;
    }

    private static void writeRepackedRpf7(RpfNode root, RandomAccessFile srcRaf, RandomAccessFile dstRaf) throws IOException {
        // BFS flatten so every directory's children are contiguous (RPF7 requirement)
        List<RpfNode> flat = new ArrayList<RpfNode>();
        flat.add(root);
        root.flatIndex = 0;
        for (int i = 0; i < flat.size(); i++) {
            RpfNode cur = flat.get(i);
            if (cur.isDir) {
                for (int j = 0; j < cur.children.size(); j++) {
                    RpfNode ch = cur.children.get(j);
                    ch.flatIndex = flat.size();
                    flat.add(ch);
                }
            }
        }

        // Build null-terminated name table with automatic nameShift (0..8, up to 16 MB)
        byte[] names = null;
        for (int shift = 0; shift <= 8; shift++) {
            int align = 1 << shift;
            int mask = align - 1;
            ByteArrayOutputStream nameBuf = new ByteArrayOutputStream(Math.max(512, flat.size() * 20));
            boolean fits = true;
            for (int i = 0; i < flat.size(); i++) {
                RpfNode n = flat.get(i);
                while ((nameBuf.size() & mask) != 0) nameBuf.write(0);
                int shiftedOff = nameBuf.size() >>> shift;
                if (shiftedOff > 0xFFFF) {
                    fits = false;
                    break;
                }
                n.nameOffset = shiftedOff;
                if (i > 0 && n.name != null && !n.name.isEmpty()) {
                    nameBuf.write(n.name.getBytes(StandardCharsets.UTF_8));
                }
                nameBuf.write(0);
            }
            if (!fits) continue;
            while ((nameBuf.size() & 15) != 0) nameBuf.write(0);
            int totalLen = nameBuf.size();
            int readerShift = 0;
            while ((totalLen >>> readerShift) > 0x10000 && readerShift < 8) readerShift++;
            if (readerShift == shift) {
                names = nameBuf.toByteArray();
                break;
            }
        }
        if (names == null) throw new IOException("RPF7 names table exceeds 16 MB limit");

        int entryCount = flat.size();
        long headerAndTocEnd = 16L + (long) entryCount * 16L + names.length;
        long cursor = align512(headerAndTocEnd);

        // Write all payloads aligned to 512 bytes
        byte[] copyBuf = new byte[65536];
        for (int i = 0; i < entryCount; i++) {
            RpfNode n = flat.get(i);
            if (n.isDir) continue;
            cursor = align512(cursor);
            n.dstOffset = cursor;
            dstRaf.seek(cursor);
            if (n.newBytes != null) {
                dstRaf.write(n.newBytes);
                cursor += n.newBytes.length;
            } else if (n.srcPayloadLen > 0) {
                srcRaf.seek(n.srcOffset);
                long rem = n.srcPayloadLen;
                while (rem > 0) {
                    int chunk = (int) Math.min(rem, copyBuf.length);
                    int r = srcRaf.read(copyBuf, 0, chunk);
                    if (r <= 0) throw new IOException("Unexpected EOF copying RPF payload");
                    dstRaf.write(copyBuf, 0, r);
                    rem -= r;
                    cursor += r;
                }
            }
        }
        long finalLen = align512(cursor);
        if (finalLen > dstRaf.length()) {
            dstRaf.setLength(finalLen);
        }

        // Build 16-byte header + entry table (matches ModsRpf7.writeRpf7 OPEN magic 0x4E45504F)
        byte[] hdr = new byte[16];
        writeLeInt(hdr, 0, MAGIC_RPF7);
        writeLeInt(hdr, 4, entryCount);
        writeLeInt(hdr, 8, names.length);
        writeLeInt(hdr, 12, 0x4E45504F); // "OPEN" unencrypted

        byte[] toc = new byte[entryCount * 16];
        for (int i = 0; i < entryCount; i++) {
            RpfNode n = flat.get(i);
            int o = i * 16;
            if (n.isDir) {
                writeLeInt(toc, o, n.nameOffset);
                writeLeInt(toc, o + 4, DIR_MARKER);
                int first = n.children.isEmpty() ? 0 : n.children.get(0).flatIndex;
                writeLeInt(toc, o + 8, first);
                writeLeInt(toc, o + 12, n.children.size());
            } else if (!n.isResource) {
                int compSz = n.compressedSize;
                int offsetSectors = (int) (n.dstOffset / 512L);
                int w0 = (n.nameOffset & 0xFFFF) | ((compSz & 0xFFFF) << 16);
                int w1 = ((compSz >>> 16) & 0xFF) | ((offsetSectors & 0x7FFFFF) << 8);
                writeLeInt(toc, o, w0);
                writeLeInt(toc, o + 4, w1);
                writeLeInt(toc, o + 8, n.uncompressedSize);
                writeLeInt(toc, o + 12, n.encryptionFlag);
            } else {
                int sz24 = (n.srcPayloadLen >= 0xFFFFFFL) ? 0xFFFFFF : (int) n.srcPayloadLen;
                int offsetSectors = (int) (n.dstOffset / 512L);
                int w0 = (n.nameOffset & 0xFFFF) | ((sz24 & 0xFFFF) << 16);
                int w1 = 0x80000000 | ((sz24 >>> 16) & 0xFF) | ((offsetSectors & 0x7FFFFF) << 8);
                writeLeInt(toc, o, w0);
                writeLeInt(toc, o + 4, w1);
                writeLeInt(toc, o + 8, n.resW2);
                writeLeInt(toc, o + 12, n.resW3);
            }
        }

        dstRaf.seek(0);
        dstRaf.write(hdr);
        dstRaf.write(toc);
        dstRaf.write(names);
    }

    private static long align512(long v) {
        return (v + 511L) & ~511L;
    }

    private static int readFully(RandomAccessFile raf, byte[] buf, int off, int len) throws IOException {
        int tot = 0;
        while (tot < len) {
            int r = raf.read(buf, off + tot, len - tot);
            if (r < 0) break;
            tot += r;
        }
        return tot;
    }

    private static int readLeInt(byte[] b, int o) {
        return (b[o] & 0xFF)
                | ((b[o + 1] & 0xFF) << 8)
                | ((b[o + 2] & 0xFF) << 16)
                | ((b[o + 3] & 0xFF) << 24);
    }

    private static void writeLeInt(byte[] b, int o, int v) {
        b[o]     = (byte) (v & 0xFF);
        b[o + 1] = (byte) ((v >>> 8) & 0xFF);
        b[o + 2] = (byte) ((v >>> 16) & 0xFF);
        b[o + 3] = (byte) ((v >>> 24) & 0xFF);
    }

    private static String readCString(byte[] names, int off) {
        if (off < 0 || off >= names.length) return "";
        int end = off;
        while (end < names.length && names[end] != 0) end++;
        if (end <= off) return "";
        return new String(names, off, end - off, StandardCharsets.UTF_8);
    }
}
