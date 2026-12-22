package com.d4trainer.plus;

// Called only while exporting a report. Keep the original log intact, avoid
// copying the logcat buffer and never infer a binary identity from its name.
public final class CrashNotes {
    private static final String PID = "===== Game process ";
    private static final String PC = "#00 pc 0000000002826604 ";
    private static final String ID = "BuildId: 5043c77d059e3bbf5a7b16bd00b17c68a850a537)";
    private CrashNotes() {}

    public static void append(StringBuilder report) {
        int header = report.indexOf("\n" + PID);
        if (header < 0) return;
        int start = header + PID.length() + 1;
        int end = report.indexOf(" ", start);
        if (end <= start || end - start > 10) return;
        for (int i = start; i < end; i++) if (!Character.isDigit(report.charAt(i))) return;
        String pid = report.substring(start, end);
        int layout = report.indexOf("Fatal Error: vehicle layouts contains bad entry points", end);
        int missingRpf = report.indexOf("Fatal Error: RPF file '", end);
        int nameRegFull = report.indexOf("Fatal Error: Name registrar is full", end);
        int trap = layout < 0 ? -1 : report.indexOf("Fatal signal 5 (SIGTRAP)", layout);
        boolean hasTrap = trap >= 0 && onLine(report, trap, "pid " + pid + " (");
        int target = report.lastIndexOf("pid: " + pid + ",", header);
        while (target > 0 && Character.isLetter(report.charAt(target - 1)))
            target = report.lastIndexOf("pid: " + pid + ",", target - 1);
        int pc = target < 0 ? -1 : report.indexOf(PC, target);
        boolean hang = pc >= 0 && pc < header && report.lastIndexOf(" pid: ", pc) == target - 1
                && report.indexOf("#00 pc ", target) == pc && onLine(report, pc, ID)
                && (onLine(report, pc, "libgtav.so ") || onLine(report, pc, "libgt61.so "))
                && report.indexOf("Fatal signal 11 (SIGSEGV)", end) >= 0;
        int frame = target < 0 ? -1 : report.indexOf("#00 pc ", target);
        boolean skeleton = frame >= 0 && frame < header
                && report.lastIndexOf(" pid: ", frame) == target - 1
                && onLine(report, frame, "#00 pc 00000000029f08e4 ")
                && onLine(report, frame, ID)
                && (onLine(report, frame, "libgtav.so ") || onLine(report, frame, "libgt61.so "))
                && report.indexOf("Fatal signal 11 (SIGSEGV)", end) >= 0;
        boolean modern = frame>=0 && frame<header && report.lastIndexOf(" pid: ",frame)==target-1
                && onLine(report,frame,"BuildId: 46cdde8e7217738c7749f76a787b5c74c9f4ef25)")
                && onLine(report,frame,"libgtav.so ") && report.indexOf("Fatal signal 11 (SIGSEGV)",end)>=0;
        boolean stats = modern && onLine(report,frame,"#00 pc 00000000027d4a8c ")
                && report.indexOf("00000000026ae7a8 ",frame)>=0 && report.indexOf("00000000026ae7a8 ",frame)<header;
        boolean cleanup = modern && onLine(report,frame,"#00 pc 0000000002a0d934 ");
        boolean low = report.indexOf("\nReason: killed for low memory\n") >= 0;
        boolean empty = report.indexOf("=====\n(no lines)", end) >= 0 && target < 0;
        if (layout < 0 && !hang && missingRpf < 0 && nameRegFull < 0 && !low && !empty && !skeleton && !stats && !cleanup) return;
        report.append("\n===== D4 diagnostics (observations only) =====\n");
        if (low) report.append("Android recorded a low-memory kill. Compare Standard pool tier and a clean launch.\n");
        if (empty) report.append("No matching native stack or process log. RSS alone cannot identify the cause.\n");
        if (stats) report.append("1.73.0 Community Stats stream read failed. Check active DLC and update.rpf overrides, then test clean data. No exact file identified.\n");
        if (cleanup) report.append("1.73.0 crSkeletonData destructor. Compare unmodified data and individual model packs. No specific asset identified.\n");
        if (skeleton) report.append("1.61.1 crSkeletonData destructor. Compare clean launch and model packs individually. No specific asset identified.\n");
        if (layout >= 0) {
            report.append("Vehicle layout validation failed. Check layout references and mounted DLC.");
            if (hasTrap) report.append(" SIGTRAP also recorded in game process.");
            report.append(" OS exit reason recorded separately. Causality unverified.\n");
        }
        if (missingRpf >= 0) {
            if (onLine(report,missingRpf,"dismemberment.rpf"))
                report.append("Check dlcpacks/dismemberment/dlc*.rpf and the matching DLC registration. Disable incomplete packs in Mods Manager.\n");
            if (onLine(report, missingRpf, "mpHeist4_female.rpf"))
                report.append("Check mpHeist4/dlc*.rpf (including dlc2.rpf) and mods overrides for android/models/cdimages/mpHeist4_female.rpf.\n");
            report.append("Missing DLC/game RPF file reported by CFileLoader. Verify the corresponding dlc.rpf/game data files are complete and not truncated or stripped.\n");
        }
        if (nameRegFull >= 0) {
            report.append("Asset store name registrar filled during boot (e.g. outdated 1.61.1/PC gameconfig.xml inside mods/update/update.rpf on 1.73.0 data). Ensure mods/ gameconfig matches game version.\n");
        }
        if (hang) report.append("Matched 1.61.1 BuildId and PC in rage::HangDetectThread. Collect all thread stacks to identify the stall.\n");
    }

    private static boolean onLine(StringBuilder report, int start, String marker) {
        int hit = report.indexOf(marker, start);
        int end = report.indexOf("\n", start);
        return hit >= 0 && (end < 0 || hit < end);
    }
}
